import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'lot_notifications_pop_up2_widget.dart'
    show LotNotificationsPopUp2Widget;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LotNotificationsPopUp2Model
    extends FlutterFlowModel<LotNotificationsPopUp2Widget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Dropdown widget.
  String? dropdownValue;
  FormFieldController<String>? dropdownValueController;
  DateTime? datePicked1;
  DateTime? datePicked2;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
