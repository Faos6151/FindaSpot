import '/components/review_item_widget.dart';
import '/components/stat_pill_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'out_a_page_widget.dart' show OutAPageWidget;
import 'package:flutter/material.dart';

class OutAPageModel extends FlutterFlowModel<OutAPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for StatPill.
  late StatPillModel statPillModel1;
  // Model for StatPill.
  late StatPillModel statPillModel2;
  // Model for StatPill.
  late StatPillModel statPillModel3;
  // Model for StatPill.
  late StatPillModel statPillModel4;
  // Model for ReviewItem.
  late ReviewItemModel reviewItemModel1;
  // Model for ReviewItem.
  late ReviewItemModel reviewItemModel2;
  // Model for ReviewItem.
  late ReviewItemModel reviewItemModel3;

  @override
  void initState(BuildContext context) {
    statPillModel1 = createModel(context, () => StatPillModel());
    statPillModel2 = createModel(context, () => StatPillModel());
    statPillModel3 = createModel(context, () => StatPillModel());
    statPillModel4 = createModel(context, () => StatPillModel());
    reviewItemModel1 = createModel(context, () => ReviewItemModel());
    reviewItemModel2 = createModel(context, () => ReviewItemModel());
    reviewItemModel3 = createModel(context, () => ReviewItemModel());
  }

  @override
  void dispose() {
    statPillModel1.dispose();
    statPillModel2.dispose();
    statPillModel3.dispose();
    statPillModel4.dispose();
    reviewItemModel1.dispose();
    reviewItemModel2.dispose();
    reviewItemModel3.dispose();
  }
}
