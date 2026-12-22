import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'auth_checker_model.dart';
export 'auth_checker_model.dart';

class AuthCheckerWidget extends StatefulWidget {
  const AuthCheckerWidget({super.key});

  static String routeName = 'AuthChecker';
  static String routePath = '/authChecker';

  @override
  State<AuthCheckerWidget> createState() => _AuthCheckerWidgetState();
}

class _AuthCheckerWidgetState extends State<AuthCheckerWidget> {
  late AuthCheckerModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AuthCheckerModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'AuthChecker'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('AUTH_CHECKER_AuthChecker_ON_INIT_STATE');
      if (valueOrDefault<bool>(
          currentUserDocument?.finishedOnboarding, false)) {
        logFirebaseEvent('AuthChecker_navigate_to');

        context.pushNamed(MapWidget.routeName);
      } else {
        logFirebaseEvent('AuthChecker_navigate_to');

        context.pushNamed(ProfileSetupWidget.routeName);
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
      ),
    );
  }
}
