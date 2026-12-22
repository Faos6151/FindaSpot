import '/components/button2_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'public_profile_widget.dart' show PublicProfileWidget;
import 'package:flutter/material.dart';

class PublicProfileModel extends FlutterFlowModel<PublicProfileWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Button.
  late Button2Model buttonModel1;
  // Model for Button.
  late Button2Model buttonModel2;

  @override
  void initState(BuildContext context) {
    buttonModel1 = createModel(context, () => Button2Model());
    buttonModel2 = createModel(context, () => Button2Model());
  }

  @override
  void dispose() {
    buttonModel1.dispose();
    buttonModel2.dispose();
  }
}
