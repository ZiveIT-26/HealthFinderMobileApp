import 'dart:convert';
import 'package:http/http.dart' as http;
import 'chat_errors.dart';
import 'chat_models.dart';

class ChatApi {
  /// [clientFactory] creates the HTTP client for each call; pass
  /// `authController.createClient` to send the user's token.
  ChatApi(this.baseUrl, {http.Client Function()? clientFactory})
      : _newClient = clientFactory ?? http.Client.new;

  final String baseUrl;
  final http.Client Function() _newClient;

  /// POST /chat -> returns streamId + sessionId
  ///
  /// [userProfileCompact] is the user's short profile (see
  /// `buildUserProfileCompact`); the backend keeps it only when it changed.
  Future<({String streamId, String sessionId})> startChat(
    String prompt, {
    String? sessionId,
    double? lat,
    double? lon,
    String? userProfileCompact,
  }) async {
    final client = _newClient();
    final http.Response res;
    try {
      res = await client.post(
        Uri.parse('$baseUrl/chat'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'prompt': prompt,
          'sessionId': ?sessionId,
          'userProfileCompact': ?userProfileCompact,
          if (lat != null && lon != null) 'location': {'lat': lat, 'lon': lon},
        }),
      );
    } finally {
      client.close();
    }

    // NestJS POST returns 201 by default, so accept any 2xx
    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw ChatApiException('Chat', res.statusCode, res.body);
    }

    final j = jsonDecode(res.body) as Map<String, dynamic>;
    return (
      streamId: j['streamId'] as String,
      sessionId: j['sessionId'] as String,
    );
  }

  /// POST /chat/location -> answers a [LocationRequestEvent] of a running
  /// stream. Throws [LocationRequestExpired] when the server no longer waits.
  Future<void> answerLocation(String requestId, LocationAnswer answer) async {
    final body = switch (answer) {
      LocationShared() => {
          'requestId': requestId,
          'source': answer.source.name,
          'location': {
            'lat': answer.latitude,
            'lon': answer.longitude,
            'label': ?answer.area,
          },
        },
      LocationDeclined() => {'requestId': requestId, 'source': 'declined'},
    };

    final client = _newClient();
    final http.Response res;
    try {
      res = await client.post(
        Uri.parse('$baseUrl/chat/location'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );
    } finally {
      client.close();
    }

    if (res.statusCode == 404) throw const LocationRequestExpired();
    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw ChatApiException('Location answer', res.statusCode, res.body);
    }
  }

  /// GET /chat/stream/:id -> Server-Sent Events, turned into a Dart Stream
  Stream<ChatEvent> stream(String streamId) async* {
    final client = _newClient();
    try {
      final req = http.Request('GET', Uri.parse('$baseUrl/chat/stream/$streamId'))
        ..headers['Accept'] = 'text/event-stream'
        ..headers['Cache-Control'] = 'no-cache';

      final res = await client.send(req);
      if (res.statusCode != 200) {
        throw ChatApiException('Stream', res.statusCode);
      }

      // bytes -> text -> one line at a time
      final lines = res.stream
          .transform(utf8.decoder)
          .transform(const LineSplitter());

      await for (final line in lines) {
        if (!line.startsWith('data:')) continue; // skip empty separator lines
        final json = jsonDecode(line.substring(5).trim()) as Map<String, dynamic>;

        switch (json['type']) {
          case 'heartbeat':
            yield HeartbeatEvent();
          case 'error':
            yield ErrorEvent(json['message'] ?? 'Unknown error');
          case 'location_request':
            yield LocationRequestEvent(
              json['requestId'] as String,
              json['reason'] as String?,
              change: json['change'] == true,
            );
          case 'doctors_list':
            yield DoctorsEvent(
              (json['doctors'] as List)
                  .map((d) => Doctor.fromJson(d as Map<String, dynamic>))
                  .toList(),
            );
          default: // 'token'
            if (json['text'] != null) yield TokenEvent(json['text']);
        }
      }
    } finally {
      client.close(); // closes the connection when done or cancelled
    }
  }

  /// GET /chat/sessions -> newest first.
  Future<List<ChatSession>> fetchSessions() async {
    final client = _newClient();
    final http.Response response;
    try {
      response = await client.get(Uri.parse('$baseUrl/chat/sessions'));
    } finally {
      client.close();
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ChatApiException(
        'Chat sessions',
        response.statusCode,
        response.body,
      );
    }

    final json = jsonDecode(response.body) as List;
    return json
        .map((item) => ChatSession.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// GET /chat/history/:sessionId -> chronological messages.
  Future<List<HistoryMessage>> fetchHistory(String sessionId) async {
    final client = _newClient();
    final http.Response response;
    try {
      response = await client.get(
        Uri.parse('$baseUrl/chat/history/${Uri.encodeComponent(sessionId)}'),
      );
    } finally {
      client.close();
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ChatApiException(
        'Chat history',
        response.statusCode,
        response.body,
      );
    }

    final json = jsonDecode(response.body) as List;
    return json
        .where(
          (item) =>
              item is Map<String, dynamic> &&
              (item['role'] == 'user' || item['role'] == 'assistant'),
        )
        .map((item) => HistoryMessage.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}