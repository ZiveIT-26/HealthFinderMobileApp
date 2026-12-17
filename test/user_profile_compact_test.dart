import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:health_finder/core/network/chat_api.dart';
import 'package:health_finder/core/network/chat_controller.dart';
import 'package:health_finder/features/medical_card/data/models/medical_card.dart';
import 'package:health_finder/features/medical_card/data/models/medical_card_data.dart';
import 'package:health_finder/features/medical_card/data/models/medical_records.dart';
import 'package:health_finder/features/medical_card/data/user_profile_compact.dart';
import 'package:health_finder/features/profile/data/models/personal_info.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  final today = DateTime(2026, 12, 16);

  group('buildUserProfileCompact', () {
    test('returns null for an empty profile', () {
      expect(
        buildUserProfileCompact(
          info: PersonalInfo.empty,
          medical: MedicalCardData.empty,
          today: today,
        ),
        isNull,
      );
    });

    test('a full card becomes short lines without private details', () {
      final profile = buildUserProfileCompact(
        info: PersonalInfo(
          displayName: 'Mária',
          dateOfBirth: DateTime(1954, 12, 17), // birthday tomorrow
          sex: Sex.female,
          heightCm: 165,
          weightKg: 70,
          fallbackLocation: const FallbackLocation(
            label: 'Hlavná 1, Košice',
            latitude: 48.7,
            longitude: 21.2,
          ),
        ),
        medical: MedicalCardData(
          card: MedicalCard(
            bloodType: BloodType.aPositive,
            insuranceCompany: InsuranceCompany.dovera,
            gpName: 'Dr. Novák',
            gpPhone: '+421 900 000 000',
            pregnancyDueDate: DateTime(2020, 1, 1), // in the past
            needsStepFreeAccess: true,
            notes: '  Uses a walker,\n  hard of hearing ',
          ),
          conditions: const [
            ChronicCondition(name: 'Type 2 diabetes', since: 2015),
            ChronicCondition(name: 'Hypertension'),
          ],
          allergies: const [
            Allergy(
              name: 'Penicillin',
              kind: AllergyKind.allergy,
              category: AllergyCategory.medication,
              reaction: 'anaphylaxis',
            ),
            Allergy(
              name: 'Lactose',
              kind: AllergyKind.intolerance,
              category: AllergyCategory.food,
            ),
          ],
          implants: const [Implant(name: 'Pacemaker')],
          surgeries: const [Surgery(name: 'Hip replacement', year: 2019)],
          contacts: const [
            EmergencyContact(name: 'Ján', phone: '+421 911 111 111'),
          ],
        ),
        today: today,
      );

      expect(
        profile,
        '71 y, female, 165 cm, 70 kg, blood A+\n'
        'Chronic conditions: Type 2 diabetes (since 2015); Hypertension\n'
        'Allergies: Penicillin (medication allergy: anaphylaxis); '
        'Lactose (food intolerance)\n'
        'Implants: Pacemaker\n'
        'Past surgeries: Hip replacement (2019)\n'
        'Needs step-free access\n'
        'Insurer: Dôvera\n'
        'Notes: Uses a walker, hard of hearing',
      );
      for (final secret in ['Mária', 'Novák', '+421', 'Ján', 'Hlavná']) {
        expect(profile, isNot(contains(secret)));
      }
    });

    test('shows a pregnancy until the due date', () {
      final profile = buildUserProfileCompact(
        info: PersonalInfo.empty,
        medical: MedicalCardData(
          card: MedicalCard(pregnancyDueDate: DateTime(2027, 3, 10)),
        ),
        today: today,
      );
      expect(profile, 'Pregnant, due 2027-03-10');
    });

    test('stays within the backend limit', () {
      final profile = buildUserProfileCompact(
        info: PersonalInfo.empty,
        medical: MedicalCardData(
          conditions: [
            for (var i = 0; i < 500; i++) ChronicCondition(name: 'Condition $i'),
          ],
        ),
        today: today,
      )!;
      expect(profile.length, userProfileCompactMaxLength);
    });
  });

  group('sending the profile', () {
    late List<Map<String, dynamic>> bodies;
    late ChatController chat;

    setUp(() {
      bodies = [];
      final client = MockClient((request) async {
        if (request.url.path == '/chat') {
          bodies.add(jsonDecode(request.body) as Map<String, dynamic>);
          return http.Response(
            jsonEncode({'streamId': 's1', 'sessionId': 'session-1'}),
            201,
          );
        }
        return http.Response('', 200); // empty stream
      });
      chat = ChatController(ChatApi('http://test', clientFactory: () => client));
    });

    tearDown(() => chat.dispose());

    test('is sent as userProfileCompact', () async {
      chat.userProfile = () async => '34 y, female';
      await chat.send('Hello');
      expect(bodies.single['userProfileCompact'], '34 y, female');
    });

    test('is left out without a profile or when reading it fails', () async {
      await chat.send('Hello');
      chat.userProfile = () async => throw StateError('db closed');
      await chat.send('Again');
      expect(bodies, hasLength(2));
      for (final body in bodies) {
        expect(body.containsKey('userProfileCompact'), isFalse);
      }
    });
  });
}
