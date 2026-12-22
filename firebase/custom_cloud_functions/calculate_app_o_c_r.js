const functions = require("firebase-functions");
const admin = require("firebase-admin");

// FlutterFlow initializes Firebase Admin automatically.

exports.calculateAppOCR = functions.firestore
  .document("users/{userId}")
  .onWrite(async (change, context) => {
    // Get document data before and after the change
    const before = change.before.exists ? change.before.data() : null;
    const after = change.after.exists ? change.after.data() : null;

    // Extract onboarding completion states
    const oldFinished = before?.finished_onboarding;
    const newFinished = after?.finished_onboarding;

    // Check whether a user was created or deleted
    const userCreated = !change.before.exists && change.after.exists;
    const userDeleted = change.before.exists && !change.after.exists;

    // Ignore updates unrelated to onboarding completion
    if (!userCreated && !userDeleted && oldFinished === newFinished) {
      return null;
    }

    // Reference users collection
    const usersCollection = admin.firestore().collection("users");

    // Count ALL registered users
    const totalUsersQuery = usersCollection.count();

    // Count users who completed onboarding
    const totalCompletedQuery = usersCollection
      .where("finished_onboarding", "==", true)
      .count();

    // Execute both counting queries simultaneously
    const [usersSnapshot, completedSnapshot] = await Promise.all([
      totalUsersQuery.get(),
      totalCompletedQuery.get(),
    ]);

    // Extract counts
    const totalUsers = usersSnapshot.data().count;
    const totalCompleted = completedSnapshot.data().count;

    // Calculate onboarding completion percentage
    const onboardingCompletionRate =
      totalUsers > 0
        ? parseFloat(((totalCompleted / totalUsers) * 100).toFixed(2))
        : 0;

    // Store aggregate statistics
    await admin.firestore().collection("app_statistics").doc("onboarding").set({
      totalUsers: totalUsers,
      totalCompletedOnboarding: totalCompleted,
      onboardingCompletionRatePercentage: onboardingCompletionRate,
      lastUpdated: admin.firestore.FieldValue.serverTimestamp(),
    });

    console.log(
      `OCR updated: ${onboardingCompletionRate}% ` +
        `(Total Users: ${totalUsers}, Completed: ${totalCompleted})`,
    );

    return null;
  });
