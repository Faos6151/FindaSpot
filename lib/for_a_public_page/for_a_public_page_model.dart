import '/components/reliability_stat_widget.dart';
import '/components/report_row_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'for_a_public_page_widget.dart' show ForAPublicPageWidget;
import 'package:flutter/material.dart';

class ForAPublicPageModel extends FlutterFlowModel<ForAPublicPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for ReliabilityStat.
  late ReliabilityStatModel reliabilityStatModel1;
  // Model for ReliabilityStat.
  late ReliabilityStatModel reliabilityStatModel2;
  // Model for ReliabilityStat.
  late ReliabilityStatModel reliabilityStatModel3;
  // Model for ReliabilityStat.
  late ReliabilityStatModel reliabilityStatModel4;
  // Model for ReportRow.
  late ReportRowModel reportRowModel1;
  // Model for ReportRow.
  late ReportRowModel reportRowModel2;
  // Model for ReportRow.
  late ReportRowModel reportRowModel3;
  // Model for ReportRow.
  late ReportRowModel reportRowModel4;

  @override
  void initState(BuildContext context) {
    reliabilityStatModel1 = createModel(context, () => ReliabilityStatModel());
    reliabilityStatModel2 = createModel(context, () => ReliabilityStatModel());
    reliabilityStatModel3 = createModel(context, () => ReliabilityStatModel());
    reliabilityStatModel4 = createModel(context, () => ReliabilityStatModel());
    reportRowModel1 = createModel(context, () => ReportRowModel());
    reportRowModel2 = createModel(context, () => ReportRowModel());
    reportRowModel3 = createModel(context, () => ReportRowModel());
    reportRowModel4 = createModel(context, () => ReportRowModel());
  }

  @override
  void dispose() {
    reliabilityStatModel1.dispose();
    reliabilityStatModel2.dispose();
    reliabilityStatModel3.dispose();
    reliabilityStatModel4.dispose();
    reportRowModel1.dispose();
    reportRowModel2.dispose();
    reportRowModel3.dispose();
    reportRowModel4.dispose();
  }
}
