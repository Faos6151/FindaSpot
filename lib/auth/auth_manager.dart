import 'package:flutter/material.dart';

import 'base_auth_user_provider.dart';

// Every method that can fail takes two optional arguments:
// * onError: called with the error message when the call fails.
// * showErrorSnackbar: set to false to not show the error in a snackbar.
abstract class AuthManager {
  Future signOut();
  Future deleteUser(
    BuildContext context, {
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  });
  Future updateEmail({
    required String email,
    required BuildContext context,
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  });
  Future resetPassword({
    required String email,
    required BuildContext context,
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  });
  Future sendEmailVerification() async => currentUser?.sendEmailVerification();
  Future refreshUser() async => currentUser?.refreshUser();
}

mixin EmailSignInManager on AuthManager {
  Future<BaseAuthUser?> signInWithEmail(
    BuildContext context,
    String email,
    String password, {
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  });

  Future<BaseAuthUser?> createAccountWithEmail(
    BuildContext context,
    String email,
    String password, {
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  });
}

mixin AnonymousSignInManager on AuthManager {
  Future<BaseAuthUser?> signInAnonymously(
    BuildContext context, {
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  });
}

mixin AppleSignInManager on AuthManager {
  Future<BaseAuthUser?> signInWithApple(
    BuildContext context, {
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  });
}

mixin GoogleSignInManager on AuthManager {
  Future<BaseAuthUser?> signInWithGoogle(
    BuildContext context, {
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  });
}

mixin JwtSignInManager on AuthManager {
  Future<BaseAuthUser?> signInWithJwtToken(
    BuildContext context,
    String jwtToken, {
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  });
}

mixin PhoneSignInManager on AuthManager {
  Future beginPhoneAuth({
    required BuildContext context,
    required String phoneNumber,
    required void Function(BuildContext) onCodeSent,
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  });

  Future<BaseAuthUser?> verifySmsCode({
    required BuildContext context,
    required String smsCode,
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  });
}

mixin FacebookSignInManager on AuthManager {
  Future<BaseAuthUser?> signInWithFacebook(
    BuildContext context, {
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  });
}

mixin MicrosoftSignInManager on AuthManager {
  Future<BaseAuthUser?> signInWithMicrosoft(
    BuildContext context,
    List<String> scopes,
    String tenantId, {
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  });
}

mixin GithubSignInManager on AuthManager {
  Future<BaseAuthUser?> signInWithGithub(
    BuildContext context, {
    void Function(String)? onError,
    bool showErrorSnackbar = true,
  });
}
