const functions = require("firebase-functions");
const admin = require("firebase-admin");
// To avoid deployment errors, do not call admin.initializeApp() in your code

exports.getAverageParkingStatus = functions.https.onCall(
  async (data, context) => {
    // Extract the location parameter passed from FlutterFlow
    const targetLocation = data.location;

    if (!targetLocation) {
      return 0.0;
    }

    try {
      // Query Firestore for documents matching the location
      const snapshot = await admin
        .firestore()
        .collection("userReport")
        .where("location", "==", targetLocation)
        .get();

      if (snapshot.empty) {
        return 0.0;
      }

      let sum = 0;
      let count = 0;

      snapshot.forEach((doc) => {
        const reportData = doc.data();
        // Ensure parkingStatus exists and is a number
        if (
          reportData.parkingStatus !== undefined &&
          reportData.parkingStatus !== null
        ) {
          sum += Number(reportData.parkingStatus);
          count++;
        }
      });

      if (count === 0) {
        return 0.0;
      }

      // Calculate the raw average (e.g., 85 or 50)
      const average = sum / count;

      // Normalize percentage to a decimal between 0.0 and 1.0 for the progress indicator
      const normalizedAverage = average > 1.0 ? average / 100.0 : average;

      // Return the normalized decimal average
      return normalizedAverage;
    } catch (error) {
      console.error("Error calculating average parking status: ", error);
      return 0.0;
    }
  },
);
