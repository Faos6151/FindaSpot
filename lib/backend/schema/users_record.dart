import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "parking_pass" field.
  String? _parkingPass;
  String get parkingPass => _parkingPass ?? '';
  bool hasParkingPass() => _parkingPass != null;

  // "display_name_last" field.
  String? _displayNameLast;
  String get displayNameLast => _displayNameLast ?? '';
  bool hasDisplayNameLast() => _displayNameLast != null;

  // "finished_onboarding" field.
  bool? _finishedOnboarding;
  bool get finishedOnboarding => _finishedOnboarding ?? false;
  bool hasFinishedOnboarding() => _finishedOnboarding != null;

  // "NPS" field.
  int? _nps;
  int get nps => _nps ?? 0;
  bool hasNps() => _nps != null;

  // "login_count" field.
  int? _loginCount;
  int get loginCount => _loginCount ?? 0;
  bool hasLoginCount() => _loginCount != null;

  // "onboardingStarted" field.
  bool? _onboardingStarted;
  bool get onboardingStarted => _onboardingStarted ?? false;
  bool hasOnboardingStarted() => _onboardingStarted != null;

  // "map_CTR" field.
  int? _mapCTR;
  int get mapCTR => _mapCTR ?? 0;
  bool hasMapCTR() => _mapCTR != null;

  // "lots" field.
  String? _lots;
  String get lots => _lots ?? '';
  bool hasLots() => _lots != null;

  // "beginTime" field.
  DateTime? _beginTime;
  DateTime? get beginTime => _beginTime;
  bool hasBeginTime() => _beginTime != null;

  // "endTime" field.
  DateTime? _endTime;
  DateTime? get endTime => _endTime;
  bool hasEndTime() => _endTime != null;

  // "likeCount" field.
  int? _likeCount;
  int get likeCount => _likeCount ?? 0;
  bool hasLikeCount() => _likeCount != null;

  // "dislikeCount" field.
  int? _dislikeCount;
  int get dislikeCount => _dislikeCount ?? 0;
  bool hasDislikeCount() => _dislikeCount != null;

  // "totalReports" field.
  int? _totalReports;
  int get totalReports => _totalReports ?? 0;
  bool hasTotalReports() => _totalReports != null;

  // "confidenceRate" field.
  double? _confidenceRate;
  double get confidenceRate => _confidenceRate ?? 0.0;
  bool hasConfidenceRate() => _confidenceRate != null;

  // "favoriteLots" field.
  List<DocumentReference>? _favoriteLots;
  List<DocumentReference> get favoriteLots => _favoriteLots ?? const [];
  bool hasFavoriteLots() => _favoriteLots != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _parkingPass = snapshotData['parking_pass'] as String?;
    _displayNameLast = snapshotData['display_name_last'] as String?;
    _finishedOnboarding = snapshotData['finished_onboarding'] as bool?;
    _nps = castToType<int>(snapshotData['NPS']);
    _loginCount = castToType<int>(snapshotData['login_count']);
    _onboardingStarted = snapshotData['onboardingStarted'] as bool?;
    _mapCTR = castToType<int>(snapshotData['map_CTR']);
    _lots = snapshotData['lots'] as String?;
    _beginTime = snapshotData['beginTime'] as DateTime?;
    _endTime = snapshotData['endTime'] as DateTime?;
    _likeCount = castToType<int>(snapshotData['likeCount']);
    _dislikeCount = castToType<int>(snapshotData['dislikeCount']);
    _totalReports = castToType<int>(snapshotData['totalReports']);
    _confidenceRate = castToType<double>(snapshotData['confidenceRate']);
    _favoriteLots = getDataList(snapshotData['favoriteLots']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  String? parkingPass,
  String? displayNameLast,
  bool? finishedOnboarding,
  int? nps,
  int? loginCount,
  bool? onboardingStarted,
  int? mapCTR,
  String? lots,
  DateTime? beginTime,
  DateTime? endTime,
  int? likeCount,
  int? dislikeCount,
  int? totalReports,
  double? confidenceRate,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'parking_pass': parkingPass,
      'display_name_last': displayNameLast,
      'finished_onboarding': finishedOnboarding,
      'NPS': nps,
      'login_count': loginCount,
      'onboardingStarted': onboardingStarted,
      'map_CTR': mapCTR,
      'lots': lots,
      'beginTime': beginTime,
      'endTime': endTime,
      'likeCount': likeCount,
      'dislikeCount': dislikeCount,
      'totalReports': totalReports,
      'confidenceRate': confidenceRate,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    const listEquality = ListEquality();
    return e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.parkingPass == e2?.parkingPass &&
        e1?.displayNameLast == e2?.displayNameLast &&
        e1?.finishedOnboarding == e2?.finishedOnboarding &&
        e1?.nps == e2?.nps &&
        e1?.loginCount == e2?.loginCount &&
        e1?.onboardingStarted == e2?.onboardingStarted &&
        e1?.mapCTR == e2?.mapCTR &&
        e1?.lots == e2?.lots &&
        e1?.beginTime == e2?.beginTime &&
        e1?.endTime == e2?.endTime &&
        e1?.likeCount == e2?.likeCount &&
        e1?.dislikeCount == e2?.dislikeCount &&
        e1?.totalReports == e2?.totalReports &&
        e1?.confidenceRate == e2?.confidenceRate &&
        listEquality.equals(e1?.favoriteLots, e2?.favoriteLots);
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.parkingPass,
        e?.displayNameLast,
        e?.finishedOnboarding,
        e?.nps,
        e?.loginCount,
        e?.onboardingStarted,
        e?.mapCTR,
        e?.lots,
        e?.beginTime,
        e?.endTime,
        e?.likeCount,
        e?.dislikeCount,
        e?.totalReports,
        e?.confidenceRate,
        const ListEquality().hash(e?.favoriteLots)
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
