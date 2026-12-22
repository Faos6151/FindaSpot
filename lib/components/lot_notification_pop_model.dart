import '/components/button4_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'lot_notification_pop_widget.dart' show LotNotificationPopWidget;
import 'package:flutter/material.dart';

class LotNotificationPopModel
    extends FlutterFlowModel<LotNotificationPopWidget> {
  ///  Local state fields for this component.

  DateTime? begin;

  DateTime? end;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Dropdown widget.
  String? dropdownValue;
  FormFieldController<String>? dropdownValueController;
  DateTime? datePicked1;
  DateTime? datePicked2;
  // Model for Button.
  late Button4Model buttonModel;

  @override
  void initState(BuildContext context) {
    buttonModel = createModel(context, () => Button4Model());
  }

  @override
  void dispose() {
    buttonModel.dispose();
  }
}
