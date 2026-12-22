import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UserReportRecord extends FirestoreRecord {
  UserReportRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "location" field.
  String? _location;
  String get location => _location ?? '';
  bool hasLocation() => _location != null;

  // "timestamp" field.
  DateTime? _timestamp;
  DateTime? get timestamp => _timestamp;
  bool hasTimestamp() => _timestamp != null;

  // "userRef" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  // "parkingStatus" field.
  double? _parkingStatus;
  double get parkingStatus => _parkingStatus ?? 0.0;
  bool hasParkingStatus() => _parkingStatus != null;

  // "expireAt" field.
  DateTime? _expireAt;
  DateTime? get expireAt => _expireAt;
  bool hasExpireAt() => _expireAt != null;

  // "liked_by" field.
  List<DocumentReference>? _likedBy;
  List<DocumentReference> get likedBy => _likedBy ?? const [];
  bool hasLikedBy() => _likedBy != null;

  // "disliked_by" field.
  List<DocumentReference>? _dislikedBy;
  List<DocumentReference> get dislikedBy => _dislikedBy ?? const [];
  bool hasDislikedBy() => _dislikedBy != null;

  void _initializeFields() {
    _location = snapshotData['location'] as String?;
    _timestamp = snapshotData['timestamp'] as DateTime?;
    _userRef = snapshotData['userRef'] as DocumentReference?;
    _parkingStatus = castToType<double>(snapshotData['parkingStatus']);
    _expireAt = snapshotData['expireAt'] as DateTime?;
    _likedBy = getDataList(snapshotData['liked_by']);
    _dislikedBy = getDataList(snapshotData['disliked_by']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('userReport');

  static Stream<UserReportRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UserReportRecord.fromSnapshot(s));

  static Future<UserReportRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UserReportRecord.fromSnapshot(s));

  static UserReportRecord fromSnapshot(DocumentSnapshot snapshot) =>
      UserReportRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UserReportRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UserReportRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UserReportRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UserReportRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createUserReportRecordData({
  String? location,
  DateTime? timestamp,
  DocumentReference? userRef,
  double? parkingStatus,
  DateTime? expireAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'location': location,
      'timestamp': timestamp,
      'userRef': userRef,
      'parkingStatus': parkingStatus,
      'expireAt': expireAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class UserReportRecordDocumentEquality implements Equality<UserReportRecord> {
  const UserReportRecordDocumentEquality();

  @override
  bool equals(UserReportRecord? e1, UserReportRecord? e2) {
    const listEquality = ListEquality();
    return e1?.location == e2?.location &&
        e1?.timestamp == e2?.timestamp &&
        e1?.userRef == e2?.userRef &&
        e1?.parkingStatus == e2?.parkingStatus &&
        e1?.expireAt == e2?.expireAt &&
        listEquality.equals(e1?.likedBy, e2?.likedBy) &&
        listEquality.equals(e1?.dislikedBy, e2?.dislikedBy);
  }

  @override
  int hash(UserReportRecord? e) => const ListEquality().hash([
        e?.location,
        e?.timestamp,
        e?.userRef,
        e?.parkingStatus,
        e?.expireAt,
        const ListEquality().hash(e?.likedBy),
        const ListEquality().hash(e?.dislikedBy)
      ]);

  @override
  bool isValidKey(Object? o) => o is UserReportRecord;
}
