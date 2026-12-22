import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import '/flutter_flow/ff_builtin_enums.dart';
import '/auth/firebase_auth/auth_util.dart';

List<LotLocationsRecord>? sortLotsByFavorites(
  List<LotLocationsRecord>? allLots,
  List<DocumentReference>? favoriteLotRefs,
) {
  if (allLots == null || allLots.isEmpty) {
    return allLots;
  }

  if (favoriteLotRefs == null || favoriteLotRefs.isEmpty) {
    return allLots;
  }

  final sortedList = List<LotLocationsRecord>.from(allLots);

  sortedList.sort((a, b) {
    final aIsFav = favoriteLotRefs.contains(a.reference);
    final bIsFav = favoriteLotRefs.contains(b.reference);

    if (aIsFav == bIsFav) return 0;
    return aIsFav ? -1 : 1;
  });

  return sortedList;
}
