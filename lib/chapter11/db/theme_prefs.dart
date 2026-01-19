import 'package:drift/drift.dart';
import '../themes.dart';

part 'theme_prefs.g.dart';

// Table definition
class ThemePrefs extends Table {
  IntColumn get themeId => integer()();
  TextColumn get themeName => text()();
}

@DriftDatabase(tables: [ThemePrefs])
class MyDatabase extends _$MyDatabase {
  // SOLUSI: Menggunakan super parameter untuk menghilangkan warning baris 18
  MyDatabase(super.e); 

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) {
        return m.createAll();
      }, 
      onUpgrade: (Migrator m, int from, int to) async {
        // Menggunakan properti tabel yang dihasilkan drift secara langsung
        await m.deleteTable(themePrefs.actualTableName);
        await m.createAll();
      }, 
      beforeOpen: (details) async {
        if (details.wasCreated) {
          await into(themePrefs).insert(ThemePrefsCompanion(
            themeId: const Value(0),
            themeName: Value(AppThemes.light.toString()),
          ));
        }
      }
    );
  }

  // Menggunakan Future untuk operasi penulisan agar lebih aman
  Future activateTheme(AppThemes theme) {
    final pref = ThemePref(themeId: theme.index, themeName: theme.toString());
    return into(themePrefs).insert(pref, mode: InsertMode.insertOrReplace);
  }

  Future deactivateTheme(int i) =>
      (delete(themePrefs)..where((t) => t.themeId.equals(i))).go();

  Stream<bool> themeIdExists(int id) {
    return select(themePrefs)
        .watch()
        .map((prefs) => prefs.any((pref) => pref.themeId == id));
  }

  Future<ThemePref> getActiveTheme() {
    return select(themePrefs).getSingle();
  }
}