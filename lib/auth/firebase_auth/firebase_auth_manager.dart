import 'dart:async';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../auth_manager.dart';
import '../../flutter_flow/flutter_flow_util.dart';

import '/backend/backend.dart';
import 'anonymous_auth.dart';
import 'apple_auth.dart';
import 'email_auth.dart';
import 'firebase_user_provider.dart';
import 'google_auth.dart';
import 'jwt_token_auth.dart';
import 'github_auth.dart';

export '../base_auth_user_provider.dart';

class FirebasePhoneAuthManager extends ChangeNotifier {
  bool? _triggerOnCodeSent;
  FirebaseAuthException? phoneAuthError;
  // Set when using phone verification (after phone number is provided).
  String? phoneAuthVerificationCode;
  // Set when using phone sign in in web mode (ignored otherwise).
  ConfirmationResult? webPhoneAuthConfirmationResult;
  // Used for handling verification codes for phone sign in.
  void Function(BuildContext)? _onCodeSent;
  // Set by beginPhoneAuth: how a failed phone verification is reported.
  void Function(String)? onError;
  bool showErrorSnackbar = true;

  bool get triggerOnCodeSent => _triggerOnCodeSent ?? false;
  set triggerOnCodeSent(bool val) => _triggerOnCodeSent = val;

  void Function(BuildContext) get onCodeSent =>
      _onCodeSent == null ? (_) {} : _onCodeSent!;
  set onCodeSent(void Function(BuildContext) func) => _onCodeSent = func;

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }
}

class FirebaseAuthManager extends AuthManager
    with
        EmailSignInManager,
        GoogleSignInManager,
        AppleSignInManager,
        AnonymousSignInManager,
        JwtSignInManager,
        GithubSignInManager,
        PhoneSignInManager {
  // Set when using phone verification (after phone number is provided).
  String? _phoneAuthVerificationCode;
  // Set when using phone sign in in web mode (ignored otherwise).
  ConfirmationResult? _webPhoneAuthConfirmationResult;
  FirebasePhoneAuthManager phoneAuthManager = FirebasePhoneAuthManager();

  @override
  Future signOut() {
    logFirebaseEvent("SIGN_OUT");
    return FirebaseAuth.instance.signOut();
  }

  @override
  Future deleteUser(
    BuildContext context, {
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  }) async {
    try {
      if (!loggedIn) {
        print('Error: delete user attempted with no logged in user!');
        return;
      }
      logFirebaseEvent("DELETE_USER");
      await currentUser?.delete();
    } on FirebaseAuthException catch (e) {
      final errorMsg = e.code == 'requires-recent-login'
          ? 'Too long since most recent sign in. Sign in again before deleting your account.'
          : 'Error: ${e.message!}';
      if (showErrorSnackbar) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorMsg)),
        );
      }
      onError?.call(errorMsg);
    }
  }

  @override
  Future updateEmail({
    required String email,
    required BuildContext context,
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  }) async {
    try {
      if (!loggedIn) {
        print('Error: update email attempted with no logged in user!');
        return;
      }
      await currentUser?.updateEmail(email);
    } on FirebaseAuthException catch (e) {
      final errorMsg = e.code == 'requires-recent-login'
          ? 'Too long since most recent sign in. Sign in again before updating your email.'
          : 'Error: ${e.message!}';
      if (showErrorSnackbar) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorMsg)),
        );
      }
      onError?.call(errorMsg);
    }
  }

  @override
  Future updatePassword({
    required String newPassword,
    required BuildContext context,
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  }) async {
    try {
      if (!loggedIn) {
        print('Error: update password attempted with no logged in user!');
        return;
      }
      await currentUser?.updatePassword(newPassword);
    } on FirebaseAuthException catch (e) {
      final errorMsg = 'Error: ${e.message!}';
      if (showErrorSnackbar) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorMsg)),
        );
      }
      onError?.call(errorMsg);
    }
  }

  @override
  Future resetPassword({
    required String email,
    required BuildContext context,
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  }) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      final errorMsg = 'Error: ${e.message!}';
      if (showErrorSnackbar) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorMsg)),
        );
      }
      onError?.call(errorMsg);
      return null;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Password reset email sent')),
    );
  }

  @override
  Future<BaseAuthUser?> signInWithEmail(
    BuildContext context,
    String email,
    String password, {
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  }) =>
      _signInOrCreateAccount(
        context,
        () => emailSignInFunc(email, password),
        'EMAIL',
        onError: onError,
        showErrorSnackbar: showErrorSnackbar,
      );

  @override
  Future<BaseAuthUser?> createAccountWithEmail(
    BuildContext context,
    String email,
    String password, {
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  }) =>
      _signInOrCreateAccount(
        context,
        () => emailCreateAccountFunc(email, password),
        'EMAIL',
        onError: onError,
        showErrorSnackbar: showErrorSnackbar,
      );

  @override
  Future<BaseAuthUser?> signInAnonymously(
    BuildContext context, {
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  }) =>
      _signInOrCreateAccount(
        context,
        anonymousSignInFunc,
        'ANONYMOUS',
        onError: onError,
        showErrorSnackbar: showErrorSnackbar,
      );

  @override
  Future<BaseAuthUser?> signInWithApple(
    BuildContext context, {
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  }) =>
      _signInOrCreateAccount(
        context,
        appleSignIn,
        'APPLE',
        onError: onError,
        showErrorSnackbar: showErrorSnackbar,
      );

  @override
  Future<BaseAuthUser?> signInWithGoogle(
    BuildContext context, {
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  }) =>
      _signInOrCreateAccount(
        context,
        googleSignInFunc,
        'GOOGLE',
        onError: onError,
        showErrorSnackbar: showErrorSnackbar,
      );

  @override
  Future<BaseAuthUser?> signInWithGithub(
    BuildContext context, {
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  }) =>
      _signInOrCreateAccount(
        context,
        githubSignInFunc,
        'GITHUB',
        onError: onError,
        showErrorSnackbar: showErrorSnackbar,
      );

  @override
  Future<BaseAuthUser?> signInWithJwtToken(
    BuildContext context,
    String jwtToken, {
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  }) =>
      _signInOrCreateAccount(
        context,
        () => jwtTokenSignIn(jwtToken),
        'JWT',
        onError: onError,
        showErrorSnackbar: showErrorSnackbar,
      );

  void handlePhoneAuthStateChanges(BuildContext context) {
    phoneAuthManager.addListener(() {
      if (!context.mounted) {
        return;
      }

      if (phoneAuthManager.triggerOnCodeSent) {
        phoneAuthManager.onCodeSent(context);
        phoneAuthManager
            .update(() => phoneAuthManager.triggerOnCodeSent = false);
      } else if (phoneAuthManager.phoneAuthError != null) {
        final e = phoneAuthManager.phoneAuthError!;
        final errorMsg = 'Error: ${e.message!}';
        if (phoneAuthManager.showErrorSnackbar) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(errorMsg),
          ));
        }
        phoneAuthManager.onError?.call(errorMsg);
        phoneAuthManager.update(() => phoneAuthManager.phoneAuthError = null);
      }
    });
  }

  @override
  Future beginPhoneAuth({
    required BuildContext context,
    required String phoneNumber,
    required void Function(BuildContext) onCodeSent,
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  }) async {
    phoneAuthManager.update(() {
      phoneAuthManager.onCodeSent = onCodeSent;
      phoneAuthManager.onError = onError;
      phoneAuthManager.showErrorSnackbar = showErrorSnackbar;
    });
    if (kIsWeb) {
      phoneAuthManager.webPhoneAuthConfirmationResult =
          await FirebaseAuth.instance.signInWithPhoneNumber(phoneNumber);
      phoneAuthManager.update(() => phoneAuthManager.triggerOnCodeSent = true);
      return;
    }
    final completer = Completer<bool>();
    // If you'd like auto-verification, without the user having to enter the SMS
    // code manually. Follow these instructions:
    // * For Android: https://firebase.google.com/docs/auth/android/phone-auth?authuser=0#enable-app-verification (SafetyNet set up)
    // * For iOS: https://firebase.google.com/docs/auth/ios/phone-auth?authuser=0#start-receiving-silent-notifications
    // * Finally modify verificationCompleted below as instructed.
    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      timeout:
          Duration(seconds: 0), // Skips Android's default auto-verification
      verificationCompleted: (phoneAuthCredential) async {
        await FirebaseAuth.instance.signInWithCredential(phoneAuthCredential);
        phoneAuthManager.update(() {
          phoneAuthManager.triggerOnCodeSent = false;
          phoneAuthManager.phoneAuthError = null;
        });
        // If you've implemented auto-verification, navigate to home page or
        // onboarding page here manually. Uncomment the lines below and replace
        // DestinationPage() with the desired widget.
        // await Navigator.push(
        //   context,
        //   MaterialPageRoute(builder: (_) => DestinationPage()),
        // );
      },
      verificationFailed: (e) {
        phoneAuthManager.update(() {
          phoneAuthManager.triggerOnCodeSent = false;
          phoneAuthManager.phoneAuthError = e;
        });
        completer.complete(false);
      },
      codeSent: (verificationId, _) {
        phoneAuthManager.update(() {
          phoneAuthManager.phoneAuthVerificationCode = verificationId;
          phoneAuthManager.triggerOnCodeSent = true;
          phoneAuthManager.phoneAuthError = null;
        });
        completer.complete(true);
      },
      codeAutoRetrievalTimeout: (_) {},
    );

    return completer.future;
  }

  @override
  Future<BaseAuthUser?> verifySmsCode({
    required BuildContext context,
    required String smsCode,
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  }) {
    if (kIsWeb) {
      final confirmationResult =
          phoneAuthManager.webPhoneAuthConfirmationResult;
      if (confirmationResult == null) {
        return _handleMissingPhoneVerification(
          context,
          onError: onError,
          showErrorSnackbar: showErrorSnackbar,
        );
      }
      return _signInOrCreateAccount(
        context,
        () => confirmationResult.confirm(smsCode),
        'PHONE',
        onError: onError,
        showErrorSnackbar: showErrorSnackbar,
      );
    } else {
      final verificationId = phoneAuthManager.phoneAuthVerificationCode;
      if (verificationId == null) {
        return _handleMissingPhoneVerification(
          context,
          onError: onError,
          showErrorSnackbar: showErrorSnackbar,
        );
      }
      final authCredential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: smsCode,
      );
      return _signInOrCreateAccount(
        context,
        () => FirebaseAuth.instance.signInWithCredential(authCredential),
        'PHONE',
        onError: onError,
        showErrorSnackbar: showErrorSnackbar,
      );
    }
  }

  // Called when verifySmsCode runs without a verification code having been sent
  // (e.g. the code request failed). Surfaces a preset message instead of
  // crashing on a null verification id / confirmation result.
  Future<BaseAuthUser?> _handleMissingPhoneVerification(
    BuildContext context, {
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  }) {
    final errorMsg = 'Please request a verification code before verifying.';
    if (showErrorSnackbar) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMsg)),
      );
    }
    onError?.call(errorMsg);
    return Future.value(null);
  }

  /// Tries to sign in or create an account using Firebase Auth.
  /// Returns the User object if sign in was successful.
  Future<BaseAuthUser?> _signInOrCreateAccount(
    BuildContext context,
    Future<UserCredential?> Function() signInFunc,
    String authProvider, {
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  }) async {
    try {
      final userCredential = await signInFunc();
      logFirebaseAuthEvent(userCredential?.user, authProvider);
      if (userCredential?.user != null) {
        await maybeCreateUser(userCredential!.user!);
      }
      return userCredential == null
          ? null
          : FindASpotFirebaseUser.fromUserCredential(userCredential);
    } on FirebaseAuthException catch (e) {
      final errorMsg = switch (e.code) {
        'email-already-in-use' =>
          'Error: The email is already in use by a different account',
        'INVALID_LOGIN_CREDENTIALS' ||
        'invalid-login-credentials' ||
        'invalid-credential' =>
          'Error: The supplied auth credential is incorrect, malformed or has expired',
        _ => 'Error: ${e.message!}',
      };
      if (showErrorSnackbar) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorMsg)),
        );
      }
      onError?.call(errorMsg);
      return null;
    }
  }
}
