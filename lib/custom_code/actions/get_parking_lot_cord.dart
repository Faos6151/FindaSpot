// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:math' as math;

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the `</>` button on the right!
Future<LotLocationsRecord?> getParkingLotCord(
  List<DocumentReference> lotsList,
  LatLng targetLocation,
) async {
  // 1. Safety check: Handle empty list immediately
  if (lotsList.isEmpty) {
    return null;
  }

  // Distance calculator function
  double calculateDistance(LatLng point1, LatLng point2) {
    const double earthRadius = 6371; // in kilometers
    double dLat = (point2.latitude - point1.latitude) * (math.pi / 180);
    double dLon = (point2.longitude - point1.longitude) * (math.pi / 180);
    double a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(point1.latitude * (math.pi / 180)) *
            math.cos(point2.latitude * (math.pi / 180)) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);
    double c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return earthRadius * c;
  }

  LotLocationsRecord? closestParkingLot;
  double closestDistance = double.infinity;

  // 2. Fetch the documents asynchronously from the references
  for (var ref in lotsList) {
    DocumentSnapshot snapshot = await ref.get();
    if (snapshot.exists) {
      LotLocationsRecord lot = LotLocationsRecord.fromSnapshot(snapshot);

      // Ensure coordinates field is not null
      LatLng currentCords = lot.cords ?? LatLng(0, 0);
      double distance = calculateDistance(currentCords, targetLocation);

      if (distance < closestDistance) {
        closestDistance = distance;
        closestParkingLot = lot;
      }
    }
  }

  return closestParkingLot;
}
