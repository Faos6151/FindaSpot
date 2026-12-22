import '/components/landing_screen_welcome_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'landing_screen_widget.dart' show LandingScreenWidget;
import 'package:flutter/material.dart';

class LandingScreenModel extends FlutterFlowModel<LandingScreenWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Button.
  late LandingScreenWelcomeButtonModel buttonModel1;
  // Model for Button.
  late LandingScreenWelcomeButtonModel buttonModel2;
  // Model for Button.
  late LandingScreenWelcomeButtonModel buttonModel3;

  @override
  void initState(BuildContext context) {
    buttonModel1 =
        createModel(context, () => LandingScreenWelcomeButtonModel());
    buttonModel2 =
        createModel(context, () => LandingScreenWelcomeButtonModel());
    buttonModel3 =
        createModel(context, () => LandingScreenWelcomeButtonModel());
  }

  @override
  void dispose() {
    buttonModel1.dispose();
    buttonModel2.dispose();
    buttonModel3.dispose();
  }
}
