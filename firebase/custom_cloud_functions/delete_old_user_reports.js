const functions = require("firebase-functions");
const admin = require("firebase-admin");

// admin.initializeApp() is omitted because FlutterFlow handles it automatically

const db = admin.firestore();

exports.deleteOldUserReports = functions.pubsub
  .schedule("every 1 hours")
  .onRun(async (context) => {
    try {
      // Calculate the cutoff time (2 hours ago)
      const twoHoursAgo = new Date(Date.now() - 2 * 60 * 60 * 1000);

      // Query for documents older than 2 hours using your 'timestamp' field
      const snapshot = await db
        .collection("userReport")
        .where("timestamp", "<", twoHoursAgo)
        .get();

      if (snapshot.empty) {
        console.log("No expired reports found.");
        return null;
      }

      // Delete documents in a batch for efficiency
      const batch = db.batch();
      snapshot.docs.forEach((doc) => {
        batch.delete(doc.ref);
      });

      await batch.commit();
      console.log(`Successfully deleted ${snapshot.size} expired reports.`);
      return null;
    } catch (error) {
      console.error("Error deleting old user reports:", error);
      return null;
    }
  });
