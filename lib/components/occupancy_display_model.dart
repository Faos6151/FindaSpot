import '/backend/custom_cloud_functions/custom_cloud_function_response_manager.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'occupancy_display_widget.dart' show OccupancyDisplayWidget;
import 'package:flutter/material.dart';

class OccupancyDisplayModel extends FlutterFlowModel<OccupancyDisplayWidget> {
  ///  Local state fields for this component.

  double? fetchedPercent = 0.0;

  bool isFavorite = false;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Cloud Function - getAverageParkingStatus] action in OccupancyDisplay widget.
  GetAverageParkingStatusCloudFunctionCallResponse? avgOutput;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
