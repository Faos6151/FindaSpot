import '/components/checkbox_widget.dart';
import '/components/sign_up_screen_create_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'sign_up_screen_widget.dart' show SignUpScreenWidget;
import 'package:flutter/material.dart';

class SignUpScreenModel extends FlutterFlowModel<SignUpScreenWidget> {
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
  // State field(s) for Signup-ConfirmPassword widget.
  late FocusNode signupConfirmPasswordPasswordVisibilityFocusNode;
  FocusNode? signupConfirmPasswordFocusNode;
  TextEditingController? signupConfirmPasswordTextController;
  late bool signupConfirmPasswordVisibility;
  String? Function(BuildContext, String?)?
      signupConfirmPasswordTextControllerValidator;
  // Model for Checkbox.
  late CheckboxModel checkboxModel;
  // Model for Button.
  late SignUpScreenCreateButtonModel buttonModel1;
  // Model for Button.
  late SignUpScreenCreateButtonModel buttonModel2;

  @override
  void initState(BuildContext context) {
    signupPasswordPasswordVisibilityFocusNode = FocusNode();
    signupPasswordVisibility = false;
    signupConfirmPasswordPasswordVisibilityFocusNode = FocusNode();
    signupConfirmPasswordVisibility = false;
    checkboxModel = createModel(context, () => CheckboxModel());
    buttonModel1 = createModel(context, () => SignUpScreenCreateButtonModel());
    buttonModel2 = createModel(context, () => SignUpScreenCreateButtonModel());
  }

  @override
  void dispose() {
    signupEmailFocusNode?.dispose();
    signupEmailTextController?.dispose();

    signupPasswordFocusNode?.dispose();
    signupPasswordTextController?.dispose();
    signupPasswordPasswordVisibilityFocusNode.dispose();
    signupConfirmPasswordFocusNode?.dispose();
    signupConfirmPasswordTextController?.dispose();
    signupConfirmPasswordPasswordVisibilityFocusNode.dispose();
    checkboxModel.dispose();
    buttonModel1.dispose();
    buttonModel2.dispose();
  }
}
