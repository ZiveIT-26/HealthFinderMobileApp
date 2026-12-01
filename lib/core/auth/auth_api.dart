import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'auth_user.dart';

/// Backend auth endpoints (see HealthFinderBackend/docs/API.md).
class AuthApi {
  AuthApi(this.baseUrl);

  final String baseUrl;

  /// POST /auth/google: exchanges a Google ID token for a backend JWT.
  Future<AuthSession> signInWithGoogle(String idToken) =>
      _post('/auth/google', {'idToken': idToken});

  /// POST /auth/test-login: works only when the backend has TEST_AUTH_ENABLED=true.
  Future<AuthSession> signInForTesting() => _post('/auth/test-login', null);

  /// POST /auth/logout: revokes [accessToken] on the server.
  Future<void> logout(String accessToken) =>
      _authorized('POST', '/auth/logout', accessToken);

  /// DELETE /user: deletes the account with its chats, memories and tokens.
  Future<void> deleteAccount(String accessToken) =>
      _authorized('DELETE', '/user', accessToken);

  /// A call with the user's token. Throws [AuthException] on any failure.
  ///
  /// Not through `AuthorizedClient`: its 401 handler signs out, which would
  /// call [logout] again.
  Future<void> _authorized(String method, String path, String accessToken) async {
    final request = http.Request(method, Uri.parse('$baseUrl$path'))
      ..headers['Authorization'] = 'Bearer $accessToken';
    final http.Response res;
    try {
      res = await http.Response.fromStream(await request.send());
    } on http.ClientException catch (e) {
      debugPrint('Auth request $method $path failed: $e');
      throw const AuthException('Could not reach the server. Check your connection.');
    }

    if (res.statusCode < 200 || res.statusCode >= 300) {
      debugPrint('Auth request $method $path: ${res.statusCode} ${res.body}');
      throw const AuthException('Oops, something went wrong. Please try again later.');
    }
  }

  Future<AuthSession> _post(String path, Map<String, dynamic>? body) async {
    final http.Response res;
    try {
      res = await http.post(
        Uri.parse('$baseUrl$path'),
        headers: {'Content-Type': 'application/json'},
        body: body == null ? null : jsonEncode(body),
      );
    } on http.ClientException catch (e) {
      debugPrint('Auth request to $baseUrl$path failed: $e');
      throw const AuthException('Could not reach the server. Check your connection.');
    }

    if (res.statusCode < 200 || res.statusCode >= 300) {
      debugPrint('Auth request to $baseUrl$path: ${res.statusCode} ${res.body}');
      throw AuthException(switch (res.statusCode) {
        401 => 'Google sign-in was rejected by the server.',
        403 => 'This sign-in method is disabled on the server.',
        _ => 'Sign-in failed (${res.statusCode}).',
      });
    }

    return AuthSession.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }
}
