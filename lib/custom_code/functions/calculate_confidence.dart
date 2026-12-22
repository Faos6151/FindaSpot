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

int? calculateConfidence(
  int? likes,
  int? dislikes,
) {
  int l = likes ?? 0;
  int d = dislikes ?? 0;
  int total = l + d;

  // Return 0 if there are no votes to prevent division by zero
  if (total == 0) return 0;

  // Explicitly cast to double for division, then round to the nearest whole number
  double percentage = (l.toDouble() / total.toDouble()) * 100.0;
  return percentage.round();
}
