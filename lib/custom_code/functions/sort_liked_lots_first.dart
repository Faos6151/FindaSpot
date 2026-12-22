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

List<DocumentReference>? sortLikedLotsFirst(
  List<DocumentReference>? lots,
  List<DocumentReference>? favoriteLots,
) {
  if (lots == null) return null;

  final favPaths = (favoriteLots ?? [])
      .whereType<DocumentReference>()
      .map((ref) => ref.path)
      .toSet();

  final liked = <DocumentReference>[];
  final unliked = <DocumentReference>[];

  for (final ref in lots) {
    if (favPaths.contains(ref.path)) {
      liked.add(ref);
    } else {
      unliked.add(ref);
    }
  }

  return [...liked, ...unliked];
}
