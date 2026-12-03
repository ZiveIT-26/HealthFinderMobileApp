import 'package:flutter_test/flutter_test.dart';
import 'package:health_finder/features/clinics/data/clinic_info.dart';
import 'package:health_finder/features/clinics/data/clinic_links.dart';

void main() {
  group('parseClinicInfo', () {
    test('splits labeled parts and hour rows', () {
      final parts = parseClinicInfo(
        'Vzdialenosť: 0.8 km · Ordinačné hodiny: Po 07:00-15:00; Ut 07:00-13:00 · '
        'Poisťovne: VšZP, Dôvera',
      );
      expect(parts.map((p) => p.label), ['Vzdialenosť', 'Ordinačné hodiny', 'Poisťovne']);
      expect(parts[0].rows, ['0.8 km']);
      expect(parts[1].rows, ['Po 07:00-15:00', 'Ut 07:00-13:00']);
      expect(parts[2].rows, ['VšZP, Dôvera']);
    });

    test('keeps a part without a label', () {
      final parts = parseClinicInfo('Open on weekends');
      expect(parts.single.label, isNull);
      expect(parts.single.rows, ['Open on weekends']);
    });

    test('is empty for no text', () {
      expect(parseClinicInfo(null), isEmpty);
      expect(parseClinicInfo('  '), isEmpty);
    });
  });

  group('openingToday', () {
    final parts = parseClinicInfo(
      'Vzdialenosť: 0.9 km · Ordinačné hodiny: Po 7:30 - 15:30; Št 7:30 - 15:30; '
      'Pi 7:30 - 13:00 · Poisťovne: VšZP',
    );
    // 2026-11-30 is a Monday, 2026-12-01 a Tuesday, 2026-12-03 a Thursday.

    test('open within today\'s hours', () {
      final today = openingToday(parts, DateTime(2026, 11, 30, 10));
      expect(today?.hours, '7:30–15:30');
      expect(today?.openNow, isTrue);
    });

    test('closed after the hours', () {
      expect(openingToday(parts, DateTime(2026, 11, 30, 16))?.openNow, isFalse);
    });

    test('does not mix up St and Št', () {
      expect(openingToday(parts, DateTime(2026, 12, 3, 8))?.hours, '7:30–15:30');
    });

    test('closed on a day without hours', () {
      final today = openingToday(parts, DateTime(2026, 12, 1, 10));
      expect(today?.hours, isNull);
      expect(today?.openNow, isFalse);
    });

    test('unknown without opening hours', () {
      expect(openingToday(parseClinicInfo('Poisťovne: VšZP'), DateTime(2026, 11, 30)), isNull);
    });

    test('joins overlapping and touching hours', () {
      final row = splitHoursRow('Po 8:00 - 12:30, 12:30 - 14:00, 8:00 - 12:00, 15:00 - 17:00');
      expect(row?.day, 'Po');
      expect(row?.hours, '8:00–14:00, 15:00–17:00');
      expect(splitHoursRow('VšZP, Dôvera'), isNull);
    });

    test('distance', () {
      expect(distanceOf(parts), '0.9 km');
    });
  });

  group('clinic links', () {
    const map = 'https://www.google.com/maps/search/?api=1&query=48.72,21.25';

    test('a map link comes from the register', () {
      final source = clinicSource(map);
      expect(source?.label, 'e-VÚC registry');
      expect(source?.uri, registerUri);
    });

    test('another site is its own source', () {
      final source = clinicSource('https://www.zoznam-lekarov.sk/lekar/123');
      expect(source?.label, 'zoznam-lekarov.sk');
      expect(source?.uri.host, 'www.zoznam-lekarov.sk');
    });

    test('directions use the map link, else the address', () {
      expect(directionsUri(map, 'Hlavná 1, Košice').toString(), map);
      final search = directionsUri('https://www.zoznam-lekarov.sk/lekar/1', 'Hlavná 1\nKošice');
      expect(search.host, 'www.google.com');
      expect(search.queryParameters['query'], 'Hlavná 1, Košice');
    });

    test('no source for an empty url', () {
      expect(clinicSource(''), isNull);
    });

    test('several phones are separate links', () {
      expect(splitContacts('+421 917600777, +421 940655677'), ['+421 917600777', '+421 940655677']);
      expect(splitContacts(null), isEmpty);
    });
  });
}
