import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LotLocationsRecord extends FirestoreRecord {
  LotLocationsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "cords" field.
  LatLng? _cords;
  LatLng? get cords => _cords;
  bool hasCords() => _cords != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _description = snapshotData['description'] as String?;
    _cords = snapshotData['cords'] as LatLng?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('lotLocations');

  static Stream<LotLocationsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => LotLocationsRecord.fromSnapshot(s));

  static Future<LotLocationsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => LotLocationsRecord.fromSnapshot(s));

  static LotLocationsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      LotLocationsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static LotLocationsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      LotLocationsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'LotLocationsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is LotLocationsRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createLotLocationsRecordData({
  String? name,
  String? description,
  LatLng? cords,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'description': description,
      'cords': cords,
    }.withoutNulls,
  );

  return firestoreData;
}

class LotLocationsRecordDocumentEquality
    implements Equality<LotLocationsRecord> {
  const LotLocationsRecordDocumentEquality();

  @override
  bool equals(LotLocationsRecord? e1, LotLocationsRecord? e2) {
    return e1?.name == e2?.name &&
        e1?.description == e2?.description &&
        e1?.cords == e2?.cords;
  }

  @override
  int hash(LotLocationsRecord? e) =>
      const ListEquality().hash([e?.name, e?.description, e?.cords]);

  @override
  bool isValidKey(Object? o) => o is LotLocationsRecord;
}
