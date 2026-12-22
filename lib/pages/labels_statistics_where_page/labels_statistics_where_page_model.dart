import '/backend/backend.dart';
import '/components/occupancy_display_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'labels_statistics_where_page_widget.dart'
    show LabelsStatisticsWherePageWidget;
import 'package:flutter/material.dart';

class LabelsStatisticsWherePageModel
    extends FlutterFlowModel<LabelsStatisticsWherePageWidget> {
  ///  Local state fields for this page.

  bool showOnlyLiked = false;

  DocumentReference? plainsLotRef;

  DocumentReference? southPlainsLotRef;

  DocumentReference? brooksideLotRef;

  DocumentReference? ryanparkingRef;

  DocumentReference? greenHallLotRef;

  DocumentReference? fineArtsRef;

  DocumentReference? churchLot;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in LabelsStatisticsWherePage widget.
  List<LotLocationsRecord>? lotDocsList;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // Model for OccupancyDisplay component.
  late OccupancyDisplayModel occupancyDisplayModel1;
  // Model for OccupancyDisplay component.
  late OccupancyDisplayModel occupancyDisplayModel2;
  // Model for OccupancyDisplay component.
  late OccupancyDisplayModel occupancyDisplayModel3;
  // Model for OccupancyDisplay component.
  late OccupancyDisplayModel occupancyDisplayModel4;
  // Model for OccupancyDisplay component.
  late OccupancyDisplayModel occupancyDisplayModel5;
  // Model for OccupancyDisplay component.
  late OccupancyDisplayModel occupancyDisplayModel6;
  // Model for OccupancyDisplay component.
  late OccupancyDisplayModel occupancyDisplayModel7;

  @override
  void initState(BuildContext context) {
    occupancyDisplayModel1 =
        createModel(context, () => OccupancyDisplayModel());
    occupancyDisplayModel2 =
        createModel(context, () => OccupancyDisplayModel());
    occupancyDisplayModel3 =
        createModel(context, () => OccupancyDisplayModel());
    occupancyDisplayModel4 =
        createModel(context, () => OccupancyDisplayModel());
    occupancyDisplayModel5 =
        createModel(context, () => OccupancyDisplayModel());
    occupancyDisplayModel6 =
        createModel(context, () => OccupancyDisplayModel());
    occupancyDisplayModel7 =
        createModel(context, () => OccupancyDisplayModel());
  }

  @override
  void dispose() {
    occupancyDisplayModel1.dispose();
    occupancyDisplayModel2.dispose();
    occupancyDisplayModel3.dispose();
    occupancyDisplayModel4.dispose();
    occupancyDisplayModel5.dispose();
    occupancyDisplayModel6.dispose();
    occupancyDisplayModel7.dispose();
  }
}
