import '/components/button9_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'update_profile_widget.dart' show UpdateProfileWidget;
import 'package:flutter/material.dart';

class UpdateProfileModel extends FlutterFlowModel<UpdateProfileWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey3 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  bool isDataUploading_profilePhoto = false;
  FFUploadedFile uploadedLocalFile_profilePhoto =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_profilePhoto = '';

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
  late Button9Model buttonModel1;
  // Model for Button.
  late Button9Model buttonModel2;

  @override
  void initState(BuildContext context) {
    textController1Validator = _textController1Validator;
    textFieldLastnameTextControllerValidator =
        _textFieldLastnameTextControllerValidator;
    buttonModel1 = createModel(context, () => Button9Model());
    buttonModel2 = createModel(context, () => Button9Model());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController1?.dispose();

    textFieldLastnameFocusNode?.dispose();
    textFieldLastnameTextController?.dispose();

    buttonModel1.dispose();
    buttonModel2.dispose();
  }
}
