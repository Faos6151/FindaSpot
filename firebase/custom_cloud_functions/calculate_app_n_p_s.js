const functions = require("firebase-functions");
const admin = require("firebase-admin");

// FlutterFlow initializes Firebase Admin automatically.

exports.calculateAppNPS = functions.firestore
  .document("users/{userId}")
  .onWrite(async (change, context) => {
    // Get document data before and after the change
    const before = change.before.exists ? change.before.data() : null;

    const after = change.after.exists ? change.after.data() : null;

    // Get the user's NPS score
    const oldScore = before?.NPS;
    const newScore = after?.NPS;

    // Ignore changes unrelated to NPS
    if (oldScore === newScore) {
      return null;
    }

    // Reference users collection
    const users = admin.firestore().collection("users");

    // Count all valid NPS responses (0-10)
    const totalQuery = users
      .where("NPS", ">=", 0)
      .where("NPS", "<=", 10)
      .count();

    // Count promoters (9-10)
    const promoterQuery = users
      .where("NPS", ">=", 9)
      .where("NPS", "<=", 10)
      .count();

    // Count detractors (0-6)
    const detractorQuery = users
      .where("NPS", ">=", 0)
      .where("NPS", "<=", 6)
      .count();

    // Execute queries simultaneously
    const [total, promoters, detractors] = await Promise.all([
      totalQuery.get(),
      promoterQuery.get(),
      detractorQuery.get(),
    ]);

    // Extract counts
    const totalResponses = total.data().count;
    const promoterCount = promoters.data().count;
    const detractorCount = detractors.data().count;

    // Calculate passive responses (7-8)
    const passiveCount = totalResponses - promoterCount - detractorCount;

    // Calculate overall NPS (-100 to +100)
    const npsScore =
      totalResponses === 0
        ? 0
        : Math.round(((promoterCount - detractorCount) / totalResponses) * 100);

    // Store aggregate statistics in Firestore
    await admin.firestore().collection("app_statistics").doc("nps").set({
      promoters: promoterCount,
      passives: passiveCount,
      detractors: detractorCount,
      totalResponses: totalResponses,
      npsScore: npsScore,
      lastUpdated: admin.firestore.FieldValue.serverTimestamp(),
    });

    console.log("App NPS updated:", npsScore);

    return null;
  });
