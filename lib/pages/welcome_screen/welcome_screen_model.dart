import '/components/welcome_screen_google_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'welcome_screen_widget.dart' show WelcomeScreenWidget;
import 'package:flutter/material.dart';

class WelcomeScreenModel extends FlutterFlowModel<WelcomeScreenWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Signup-Email widget.
  FocusNode? signupEmailFocusNode;
  TextEditingController? signupEmailTextController;
  String? Function(BuildContext, String?)? signupEmailTextControllerValidator;
  // State field(s) for Signup-Password widget.
  late FocusNode signupPasswordPasswordVisibilityFocusNode;
  FocusNode? signupPasswordFocusNode;
  TextEditingController? signupPasswordTextController;
  late bool signupPasswordVisibility;
  String? Function(BuildContext, String?)?
      signupPasswordTextControllerValidator;
  // Model for Button.
  late WelcomeScreenGoogleButtonModel buttonModel1;
  // Model for Button.
  late WelcomeScreenGoogleButtonModel buttonModel2;
  // Model for Button.
  late WelcomeScreenGoogleButtonModel buttonModel3;

  @override
  void initState(BuildContext context) {
    signupPasswordPasswordVisibilityFocusNode = FocusNode();
    signupPasswordVisibility = false;
    buttonModel1 = createModel(context, () => WelcomeScreenGoogleButtonModel());
    buttonModel2 = createModel(context, () => WelcomeScreenGoogleButtonModel());
    buttonModel3 = createModel(context, () => WelcomeScreenGoogleButtonModel());
  }

  @override
  void dispose() {
    signupEmailFocusNode?.dispose();
    signupEmailTextController?.dispose();

    signupPasswordFocusNode?.dispose();
    signupPasswordTextController?.dispose();
    signupPasswordPasswordVisibilityFocusNode.dispose();
    buttonModel1.dispose();
    buttonModel2.dispose();
    buttonModel3.dispose();
  }
}
