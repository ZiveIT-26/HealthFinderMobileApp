import 'package:drift/drift.dart';

import '../../features/ai_chat/data/models/chat_cache.dart';
import '../../features/medical_card/data/models/medical_card.dart';
import '../../features/medical_card/data/models/medical_records.dart';
import '../../features/profile/data/models/personal_info.dart';
import '../storage/consent.dart';
import 'tables.dart';

part 'app_database.g.dart';

/// The encrypted local database. Open it with `openEncryptedDatabase`.
///
/// Connection pragmas (key, foreign keys, secure delete) are set in
/// `connection.dart`, before drift uses the database.
@DriftDatabase(
  tables: [
    Profiles,
    PersonalInfos,
    MedicalCards,
    ChronicConditions,
    Allergies,
    Implants,
    Surgeries,
    EmergencyContacts,
    UserSettingsTable,
    Consents,
    Chats,
    Messages,
    Clinics,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  /// Bump together with a new step in [migration].
  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await customStatement(_onePrimaryContactPerCard);
        },
        onUpgrade: (m, from, to) async {
          // 1 -> 2: personal_info.display_name (feature/profile). Version 1
          // databases created after that change already have the column.
          if (from < 2 && !await _hasColumn('personal_info', 'display_name')) {
            await m.addColumn(personalInfos, personalInfos.displayName);
          }
        },
      );

  Future<bool> _hasColumn(String table, String column) async {
    final rows = await customSelect("PRAGMA table_info('$table')").get();
    return rows.any((row) => row.read<String>('name') == column);
  }
}

/// At most one primary emergency contact per card, ignoring deleted ones.
const _onePrimaryContactPerCard = '''
CREATE UNIQUE INDEX emergency_contacts_one_primary
ON emergency_contacts (medical_card_id)
WHERE is_primary = 1 AND deleted_at IS NULL
''';
