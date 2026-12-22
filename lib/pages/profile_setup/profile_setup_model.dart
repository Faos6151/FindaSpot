import '/backend/custom_cloud_functions/custom_cloud_function_response_manager.dart';
import '/components/button9_widget.dart';
import '/components/top_bar3_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'profile_setup_widget.dart' show ProfileSetupWidget;
import 'package:flutter/material.dart';

class ProfileSetupModel extends FlutterFlowModel<ProfileSetupWidget> {
  ///  Local state fields for this page.

  bool showNotification = true;

  ///  State fields for stateful widgets in this page.

  final formKey2 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  final formKey3 = GlobalKey<FormState>();
  // Stores action output result for [Cloud Function - calculateAppOCR] action in ProfileSetup widget.
  CalculateAppOCRCloudFunctionCallResponse? cloudFunction0ar;
  // Model for TopBar.
  late TopBar3Model topBarModel;
  bool isDataUploading_profilePhoto2 = false;
  FFUploadedFile uploadedLocalFile_profilePhoto2 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_profilePhoto2 = '';

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  String? _textController1Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Name is required';
    }

    if (val.length < 3) {
      return 'Name must be 3 characters or more';
    }
    if (val.length > 50) {
      return 'Name must be 50 characters or fewer';
    }

    return null;
  }

  // State field(s) for TextField_lastname widget.
  FocusNode? textFieldLastnameFocusNode;
  TextEditingController? textFieldLastnameTextController;
  String? Function(BuildContext, String?)?
      textFieldLastnameTextControllerValidator;
  String? _textFieldLastnameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Name is required';
    }

    if (val.length < 3) {
      return 'Name must be 3 characters or more';
    }
    if (val.length > 50) {
      return 'Name must be 50 characters or fewer';
    }

    return null;
  }

  // State field(s) for Dropdown widget.
  String? dropdownValue;
  FormFieldController<String>? dropdownValueController;
  // Model for Button.
  late Button9Model buttonModel;

  @override
  void initState(BuildContext context) {
    topBarModel = createModel(context, () => TopBar3Model());
    textController1Validator = _textController1Validator;
    textFieldLastnameTextControllerValidator =
        _textFieldLastnameTextControllerValidator;
    buttonModel = createModel(context, () => Button9Model());
  }

  @override
  void dispose() {
    topBarModel.dispose();
    textFieldFocusNode?.dispose();
    textController1?.dispose();

    textFieldLastnameFocusNode?.dispose();
    textFieldLastnameTextController?.dispose();

    buttonModel.dispose();
  }
}
