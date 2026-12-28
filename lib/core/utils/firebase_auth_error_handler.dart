
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';

import '../../l10n/app_localizations.dart';

class FirebaseAuthErrorHandler {
  static String handle(
      FirebaseAuthException exception,
      AppLocalizations localizations,
      ) {
    switch (exception.code) {
      case 'email-already-in-use':
        return localizations.emailAlreadyInUse;

      case 'invalid-email':
        return localizations.invalidEmail;

      case 'weak-password':
        return localizations.weakPassword;

      case 'operation-not-allowed':
        return localizations.emailPasswordNotEnabled;

      case 'network-request-failed':
        return localizations.networkRequestFailed;

      case 'too-many-requests':
        return localizations.tooManyRequests;

      case 'user-disabled':
        return localizations.userDisabled;

      case 'user-not-found':
        return localizations.userNotFound;

      case 'wrong-password':
        return localizations.wrongPassword;

      case 'invalid-credential':
        return localizations.invalidCredential;

      case 'account-exists-with-different-credential':
        return localizations.accountExistsWithDifferentCredential;

      case 'credential-already-in-use':
        return localizations.credentialAlreadyInUse;

      case 'requires-recent-login':
        return localizations.requiresRecentLogin;

      case 'provider-already-linked':
        return localizations.providerAlreadyLinked;

      case 'no-such-provider':
        return localizations.noSuchProvider;

      case 'user-token-expired':
        return localizations.userTokenExpired;

      case 'invalid-verification-code':
        return localizations.invalidVerificationCode;

      case 'invalid-verification-id':
        return localizations.invalidVerificationId;

      case 'app-not-authorized':
        return localizations.appNotAuthorized;

      case 'internal-error':
        return localizations.firebaseInternalError;

      default:
        debugPrint(
          'Firebase Auth Error: ${exception.code} - ${exception.message}',
        );

        return localizations.unexpectedError;
    }
  }
}

