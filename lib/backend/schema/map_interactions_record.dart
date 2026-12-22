import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MapInteractionsRecord extends FirestoreRecord {
  MapInteractionsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "timestamp" field.
  DateTime? _timestamp;
  DateTime? get timestamp => _timestamp;
  bool hasTimestamp() => _timestamp != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  void _initializeFields() {
    _timestamp = snapshotData['timestamp'] as DateTime?;
    _type = snapshotData['type'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('mapInteractions');

  static Stream<MapInteractionsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MapInteractionsRecord.fromSnapshot(s));

  static Future<MapInteractionsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MapInteractionsRecord.fromSnapshot(s));

  static MapInteractionsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MapInteractionsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MapInteractionsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MapInteractionsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MapInteractionsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MapInteractionsRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createMapInteractionsRecordData({
  DateTime? timestamp,
  String? type,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'timestamp': timestamp,
      'type': type,
    }.withoutNulls,
  );

  return firestoreData;
}

class MapInteractionsRecordDocumentEquality
    implements Equality<MapInteractionsRecord> {
  const MapInteractionsRecordDocumentEquality();

  @override
  bool equals(MapInteractionsRecord? e1, MapInteractionsRecord? e2) {
    return e1?.timestamp == e2?.timestamp && e1?.type == e2?.type;
  }

  @override
  int hash(MapInteractionsRecord? e) =>
      const ListEquality().hash([e?.timestamp, e?.type]);

  @override
  bool isValidKey(Object? o) => o is MapInteractionsRecord;
}
