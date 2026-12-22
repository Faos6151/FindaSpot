const { onDocumentCreated } = require("firebase-functions/v2/firestore");
const { getFirestore } = require("firebase-admin/firestore");
const { getMessaging } = require("firebase-admin/messaging");

const TIME_ZONE = "America/New_York";

// ---------- Helpers ----------

function normalize(value) {
  return String(value ?? "")
    .trim()
    .toLowerCase();
}

// Accepts an array of lot names, a single lot name string, or nothing.
function toLotList(lots) {
  if (Array.isArray(lots)) {
    return lots.map(normalize).filter((l) => l.length > 0);
  }
  if (typeof lots === "string" && lots.trim() !== "") {
    return [normalize(lots)];
  }
  return [];
}

// Converts a Firestore Timestamp or JS Date to minutes since midnight
// in America/New_York. Only the time of day is used; the date is ignored.
// Returns null if the value is missing or not a date.
function toMinutesOfDay(value) {
  if (!value) return null;

  let date;
  if (typeof value.toDate === "function") {
    date = value.toDate();
  } else if (value instanceof Date) {
    date = value;
  } else {
    return null;
  }

  if (isNaN(date.getTime())) return null;
  return currentMinutes(date);
}

// Minutes since midnight in the parking lot's time zone (defaults to now).
function currentMinutes(date = new Date()) {
  const parts = new Intl.DateTimeFormat("en-US", {
    timeZone: TIME_ZONE,
    hour: "numeric",
    minute: "numeric",
    hourCycle: "h23",
  }).formatToParts(date);

  const hours = parseInt(parts.find((p) => p.type === "hour").value, 10) % 24;
  const minutes = parseInt(parts.find((p) => p.type === "minute").value, 10);
  return hours * 60 + minutes;
}

// Handles windows that cross midnight, such as 10 PM to 6 AM.
function isWithinWindow(now, begin, end) {
  if (begin === end) return true; // Same start and end: treat as all day
  if (begin < end) return now >= begin && now <= end;
  return now >= begin || now <= end; // Overnight window
}

// Decides whether a single user should receive this report.
function shouldNotify(prefs, reportLot, now) {
  const lots = toLotList(prefs.lots);
  if (lots.length > 0 && !lots.includes(reportLot)) return false;

  const begin = toMinutesOfDay(prefs.beginTime);
  const end = toMinutesOfDay(prefs.endTime);
  if (begin === null || end === null) return true; // No window set: all times

  return isWithinWindow(now, begin, end);
}

// ---------- Cloud Function ----------

exports.notif = onDocumentCreated(
  {
    document: "userReport/{reportId}",
    region: "us-central1",
  },
  async (event) => {
    const snapshot = event.data;
    if (!snapshot) return null;

    const postData = snapshot.data();
    const db = getFirestore();
    const reportLot = normalize(postData.location);
    const authorPath = postData.userRef ? postData.userRef.path : null;
    const now = currentMinutes();

    // 1. Group FCM tokens by their owning user, skipping the author
    const tokensSnapshot = await db.collectionGroup("fcm_tokens").get();
    const tokensByUser = new Map();

    tokensSnapshot.forEach((doc) => {
      const userRef = doc.ref.parent.parent;
      if (!userRef) return;
      if (authorPath && userRef.path === authorPath) return;

      const fcmToken = doc.data()?.fcm_token;
      if (!fcmToken) return;

      if (!tokensByUser.has(userRef.path)) {
        tokensByUser.set(userRef.path, { ref: userRef, tokens: [] });
      }
      tokensByUser.get(userRef.path).tokens.push(fcmToken);
    });

    if (tokensByUser.size === 0) {
      console.log("No users with FCM tokens found.");
      return null;
    }

    // 2. Load each user's preferences (lots, beginTime, endTime)
    const userRefs = [...tokensByUser.values()].map((u) => u.ref);
    const userSnaps = await db.getAll(...userRefs);
    const prefsByPath = new Map(
      userSnaps.map((s) => [s.ref.path, s.exists ? s.data() : {}]),
    );

    // 3. Keep only tokens belonging to users whose preferences match
    const tokens = new Set();
    for (const [path, entry] of tokensByUser) {
      const prefs = prefsByPath.get(path) || {};
      if (shouldNotify(prefs, reportLot, now)) {
        entry.tokens.forEach((t) => tokens.add(t));
      }
    }

    const tokenList = [...tokens];
    console.log(
      `Matched ${tokenList.length} token(s) out of ${tokensByUser.size} user(s).`,
    );

    if (tokenList.length === 0) return null;

    // 4. Build the notification
    const location = postData.location || "Unknown Location";
    const parkingStatus = postData.parkingStatus;
    const notificationBody =
      parkingStatus !== undefined && parkingStatus !== null
        ? `New update at ${location}: ${parkingStatus}% availability.`
        : `Someone just posted a new update at ${location}!`;

    // 5. Send in batches of 500 (FCM's per-call limit)
    const messaging = getMessaging();
    for (let i = 0; i < tokenList.length; i += 500) {
      const batch = tokenList.slice(i, i + 500);
      try {
        const response = await messaging.sendEachForMulticast({
          tokens: batch,
          notification: {
            title: "New Feed Post!",
            body: notificationBody,
          },
          data: {
            initialPageName: "LandingScreen",
          },
          android: {
            priority: "high",
            notification: { sound: "default" },
          },
        });

        console.log(
          `FCM Result -> Success: ${response.successCount}, Failed: ${response.failureCount}`,
        );
        response.responses.forEach((resp, idx) => {
          if (!resp.success) {
            console.error(`Token[${idx}] failed:`, resp.error);
          }
        });
      } catch (error) {
        console.error("Error sending multicast message:", error);
      }
    }

    return null;
  },
);
