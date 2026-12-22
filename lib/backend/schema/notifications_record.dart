import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class NotificationsRecord extends FirestoreRecord {
  NotificationsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "lots" field.
  String? _lots;
  String get lots => _lots ?? '';
  bool hasLots() => _lots != null;

  // "customLotNotifications" field.
  bool? _customLotNotifications;
  bool get customLotNotifications => _customLotNotifications ?? false;
  bool hasCustomLotNotifications() => _customLotNotifications != null;

  // "beginTime" field.
  String? _beginTime;
  String get beginTime => _beginTime ?? '';
  bool hasBeginTime() => _beginTime != null;

  // "endTime" field.
  String? _endTime;
  String get endTime => _endTime ?? '';
  bool hasEndTime() => _endTime != null;

  void _initializeFields() {
    _uid = snapshotData['uid'] as String?;
    _lots = snapshotData['lots'] as String?;
    _customLotNotifications = snapshotData['customLotNotifications'] as bool?;
    _beginTime = snapshotData['beginTime'] as String?;
    _endTime = snapshotData['endTime'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('notifications');

  static Stream<NotificationsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => NotificationsRecord.fromSnapshot(s));

  static Future<NotificationsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => NotificationsRecord.fromSnapshot(s));

  static NotificationsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      NotificationsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static NotificationsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      NotificationsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'NotificationsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is NotificationsRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createNotificationsRecordData({
  String? uid,
  String? lots,
  bool? customLotNotifications,
  String? beginTime,
  String? endTime,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'uid': uid,
      'lots': lots,
      'customLotNotifications': customLotNotifications,
      'beginTime': beginTime,
      'endTime': endTime,
    }.withoutNulls,
  );

  return firestoreData;
}

class NotificationsRecordDocumentEquality
    implements Equality<NotificationsRecord> {
  const NotificationsRecordDocumentEquality();

  @override
  bool equals(NotificationsRecord? e1, NotificationsRecord? e2) {
    return e1?.uid == e2?.uid &&
        e1?.lots == e2?.lots &&
        e1?.customLotNotifications == e2?.customLotNotifications &&
        e1?.beginTime == e2?.beginTime &&
        e1?.endTime == e2?.endTime;
  }

  @override
  int hash(NotificationsRecord? e) => const ListEquality().hash(
      [e?.uid, e?.lots, e?.customLotNotifications, e?.beginTime, e?.endTime]);

  @override
  bool isValidKey(Object? o) => o is NotificationsRecord;
}
