import '../../features/profile/data/models/profile.dart';
import '../../l10n/app_localizations.dart';

/// Response of `POST /auth/google` and `POST /auth/test-login`:
/// the backend JWT and the account it belongs to.
class AuthSession {
  const AuthSession({required this.accessToken, required this.profile});

  final String accessToken;
  final Profile profile;

  factory AuthSession.fromJson(Map<String, dynamic> json) {
    final user = json['user'] as Map<String, dynamic>;
    return AuthSession(
      accessToken: json['accessToken'] as String,
      profile: Profile(
        userId: user['id'] as String,
        email: user['email'] as String,
        displayName: user['displayName'] as String?,
        avatarUrl: user['avatarUrl'] as String?,
      ),
    );
  }
}

/// What went wrong; the UI turns it into text with [AuthException.text].
enum AuthError { network, server, googleFailed, noIdToken, notSignedIn, rejected, disabled, failed }

class AuthException implements Exception {
  const AuthException(this.error, [this.statusCode]);

  final AuthError error;

  /// Only set for [AuthError.failed].
  final int? statusCode;

  String text(AppLocalizations l10n) => switch (error) {
        AuthError.network => l10n.errorNetwork,
        AuthError.server => l10n.errorGeneric,
        AuthError.googleFailed => l10n.authGoogleFailed,
        AuthError.noIdToken => l10n.authNoIdToken,
        AuthError.notSignedIn => l10n.authNotSignedIn,
        AuthError.rejected => l10n.authRejected,
        AuthError.disabled => l10n.authDisabled,
        AuthError.failed => l10n.authFailed(statusCode ?? 0),
      };

  @override
  String toString() => 'AuthException(${error.name}${statusCode == null ? '' : ', $statusCode'})';
}
