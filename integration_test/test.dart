import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:integration_test/integration_test.dart';
import 'package:find_a_spot/flutter_flow/flutter_flow_drop_down.dart';
import 'package:find_a_spot/flutter_flow/flutter_flow_icon_button.dart';
import 'package:find_a_spot/flutter_flow/flutter_flow_widgets.dart';
import 'package:find_a_spot/flutter_flow/flutter_flow_theme.dart';
import 'package:find_a_spot/index.dart';
import 'package:find_a_spot/main.dart';
import 'package:find_a_spot/flutter_flow/flutter_flow_util.dart';

import 'package:provider/provider.dart';
import 'package:find_a_spot/backend/firebase/firebase_config.dart';
import 'package:find_a_spot/auth/firebase_auth/auth_util.dart';
import 'package:firebase_auth/firebase_auth.dart';

void main() async {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await initFirebase();

    await FlutterFlowTheme.initialize();
  });

  setUp(() async {
    await authManager.signOut();
    FFAppState.reset();
    final appState = FFAppState();
    await appState.initializePersistedState();
  });

  group('Unit Test', () {
    testWidgets('US1 Account Creation', (WidgetTester tester) async {
      _overrideOnError();

      await tester.pumpWidget(ChangeNotifierProvider(
        create: (context) => FFAppState(),
        child: MyApp(
          entryPage: LandingScreenWidget(),
        ),
      ));
      await GoogleFonts.pendingFonts();

      await tester.tap(find.byKey(const ValueKey('Button_v18e')));
      await tester.pumpAndSettle(const Duration(milliseconds: 10));
      await tester.tap(find.byKey(const ValueKey('Signup-Email_5gda')));
      await tester.enterText(find.byKey(const ValueKey('Signup-Email_5gda')),
          'unittest1@gmail.com');
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.tap(find.byKey(const ValueKey('Signup-Password_1hm4')));
      await tester.enterText(
          find.byKey(const ValueKey('Signup-Password_1hm4')), 'unittest1');
      FocusManager.instance.primaryFocus?.unfocus();
      await tester
          .tap(find.byKey(const ValueKey('Signup-ConfirmPassword_47c3')));
      await tester.enterText(
          find.byKey(const ValueKey('Signup-ConfirmPassword_47c3')),
          'unittest1');
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.tap(find.byKey(const ValueKey('Button_cze0')));
      await tester.pumpAndSettle(const Duration(milliseconds: 10));
      expect(find.text('Complete Resgistration'), findsOneWidget);
    });

    testWidgets('US4 Golden Path', (WidgetTester tester) async {
      _overrideOnError();
      await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: 'blah@gmail.com', password: 'Notmine3535');
      await tester.pumpWidget(ChangeNotifierProvider(
        create: (context) => FFAppState(),
        child: const MyApp(),
      ));
      await GoogleFonts.pendingFonts();

      await tester.tap(find.byKey(const ValueKey('UNDEFINED')));
      await tester.pumpAndSettle(const Duration(milliseconds: 1000));

      await tester.pumpAndSettle(const Duration(milliseconds: 1000));
      await tester.pumpAndSettle(const Duration(milliseconds: 1000));
      expect(find.bySemanticsLabel(RegExp('Report')), findsNothing);
    });
  });
}

// There are certain types of errors that can happen during tests but
// should not break the test.
void _overrideOnError() {
  final originalOnError = FlutterError.onError!;
  FlutterError.onError = (errorDetails) {
    if (_shouldIgnoreError(errorDetails.toString())) {
      return;
    }
    originalOnError(errorDetails);
  };
}

bool _shouldIgnoreError(String error) {
  // It can fail to decode some SVGs - this should not break the test.
  if (error.contains('ImageCodecException')) {
    return true;
  }
  // Overflows happen all over the place,
  // but they should not break tests.
  if (error.contains('overflowed by')) {
    return true;
  }
  // Sometimes some images fail to load, it generally does not break the test.
  if (error.contains('No host specified in URI') ||
      error.contains('EXCEPTION CAUGHT BY IMAGE RESOURCE SERVICE')) {
    return true;
  }
  // These errors should be avoided, but they should not break the test.
  if (error.contains('setState() called after dispose()')) {
    return true;
  }
  // Web-specific error when interacting with TextInputType.emailAddress
  if (error.contains('setSelectionRange') &&
      error.contains('HTMLInputElement')) {
    return true;
  }

  return false;
}
