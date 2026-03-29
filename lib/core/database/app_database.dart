import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

class NoteRecords extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get extractedText => text().withDefault(const Constant(''))();
  TextColumn get summary => text().withDefault(const Constant(''))();
  TextColumn get imagePath => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime()();
  TextColumn get tagsJson => text().withDefault(const Constant('[]'))();
  TextColumn get quiz => text().withDefault(const Constant(''))();
  TextColumn get summaryStyle => text().withDefault(const Constant('bullet'))();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [NoteRecords])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'smart_vision_journal_db',
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.dart.js'),
      ),
    );
  }

  Future<List<NoteRecord>> getAllNotes() {
    return (select(noteRecords)
          ..orderBy([
            (t) => OrderingTerm(
                  expression: t.createdAt,
                  mode: OrderingMode.desc,
                ),
          ]))
        .get();
  }

  Future<NoteRecord?> getNoteById(String noteId) {
    return (select(noteRecords)..where((t) => t.id.equals(noteId)))
        .getSingleOrNull();
  }

  Future<void> upsertNote(NoteRecordsCompanion note) async {
    await into(noteRecords).insertOnConflictUpdate(note);
  }

  Future<void> deleteNoteById(String noteId) async {
    await (delete(noteRecords)..where((t) => t.id.equals(noteId))).go();
  }

  List<String> decodeTags(String tagsJson) {
    final decoded = jsonDecode(tagsJson);
    if (decoded is List) {
      return decoded.map((e) => e.toString()).toList();
    }
    return const [];
  }

  String encodeTags(List<String> tags) => jsonEncode(tags);
}
