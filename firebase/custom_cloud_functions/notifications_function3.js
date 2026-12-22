const { onDocumentWritten } = require("firebase-functions/v2/firestore");
const { getFirestore, FieldValue } = require("firebase-admin/firestore");

exports.notificationsFunction3 = onDocumentWritten(
  {
    document: "userReport/{reportId}",
    region: "us-central1",
  },
  async (event) => {
    // Get the document data
    const beforeData = event.data.before.exists
      ? event.data.before.data()
      : null;

    const afterData = event.data.after.exists ? event.data.after.data() : null;

    // Ignore deleted reports
    if (!afterData) {
      return null;
    }

    // Only notify when a report is first created
    // or when parkingStatus increases
    const isNewReport = !beforeData;

    const parkingStatusIncreased =
      beforeData && afterData.parkingStatus > beforeData.parkingStatus;

    if (!isNewReport && !parkingStatusIncreased) {
      return null;
    }

    // Get the parking location
    const location = afterData.location || "Unknown Location";

    // Get the parking status
    const parkingStatus = afterData.parkingStatus;

    // Send notification through FlutterFlow
    return getFirestore()
      .collection("ff_push_notifications")
      .add({
        initial_page_name: "LandingScreen",
        notification_title: "New Parking Report!",
        notification_text: `Parking availability at ${location} is now ${parkingStatus}%.`,
        notification_sound: "default",
        timestamp: FieldValue.serverTimestamp(),
      });
  },
);
