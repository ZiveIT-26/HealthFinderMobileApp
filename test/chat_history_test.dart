import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:health_finder/core/network/chat_api.dart';
import 'package:health_finder/core/network/chat_controller.dart';
import 'package:health_finder/features/ai_chat/data/models/chat_cache.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('fetches server sessions for the history list', () async {
    final api = ChatApi(
      'http://test',
      clientFactory: () => MockClient((request) async {
        expect(request.method, 'GET');
        expect(request.url.path, '/chat/sessions');
        return http.Response(
          jsonEncode([
            {
              'id': 'session-1',
              'title': 'Find a dentist',
              'createdAt': '2026-12-03T10:00:00.000Z',
            },
          ]),
          200,
        );
      }),
    );

    final sessions = await api.fetchSessions();

    expect(sessions, hasLength(1));
    expect(sessions.single.id, 'session-1');
    expect(sessions.single.title, 'Find a dentist');
    expect(sessions.single.createdAt.toUtc(), DateTime.utc(2026, 12, 3, 10));
  });

  test(
    'opening a chat loads messages and continues the same session',
    () async {
      final requests = <http.Request>[];
      final api = ChatApi(
        'http://test',
        clientFactory: () => MockClient((request) async {
          requests.add(request);
          if (request.url.path == '/chat/history/session-1') {
            return http.Response(
              jsonEncode([
                {'role': 'system', 'content': 'hidden'},
                {'role': 'user', 'content': 'Find a dentist', 'payload': null},
                {
                  'role': 'assistant',
                  'content': 'Here is one.',
                  'payload': {
                    'type': 'doctors_list',
                    'doctors': [
                      {
                        'name': 'Dental clinic',
                        'speciality': 'Dentistry',
                        'address': 'Main Street',
                        'url': 'https://example.test',
                      },
                    ],
                  },
                },
              ]),
              200,
            );
          }
          if (request.url.path == '/chat') {
            return http.Response(
              jsonEncode({'streamId': 'stream-1', 'sessionId': 'session-1'}),
              201,
            );
          }
          if (request.url.path == '/chat/stream/stream-1') {
            return http.Response('', 200);
          }
          return http.Response('', 404);
        }),
      );
      final chat = ChatController(api);
      addTearDown(chat.dispose);

      await chat.openSession(
        Chat(
          id: 'local-1',
          sessionId: 'session-1',
          createdAt: DateTime.utc(2026, 12, 3),
        ),
      );

      expect(chat.messages, hasLength(2));
      expect(chat.messages.first.isUser, isTrue);
      expect(chat.messages.first.text, 'Find a dentist');
      expect(chat.messages.last.doctors.single.name, 'Dental clinic');

      await chat.send('Another question');

      final startRequest = requests.singleWhere(
        (request) => request.url.path == '/chat',
      );
      expect(jsonDecode(startRequest.body), {
        'prompt': 'Another question',
        'sessionId': 'session-1',
      });
    },
  );
}
