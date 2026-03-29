import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/database/app_database.dart';
import '../models/note_model.dart';

class LocalNoteDataSource {
  LocalNoteDataSource(this._db) : _prefs = null;
  LocalNoteDataSource.prefs(this._prefs) : _db = null;

  final AppDatabase? _db;
  final SharedPreferences? _prefs;

  static const _notesKey = 'notes_cache';

  bool get _usePrefs => _prefs != null;

  Future<List<NoteModel>> getNotes() async {
    if (_usePrefs) {
      final raw = _prefs!.getString(_notesKey);
      if (raw == null || raw.isEmpty) return [];
      final decoded = jsonDecode(raw);
      if (decoded is! List) return [];
      return decoded
          .map((e) => NoteModel.fromJson(Map<String, dynamic>.from(e)))
          .toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    }

    final rows = await _db!.getAllNotes();
    return rows.map((e) => NoteModel.fromDrift(e, _db!)).toList();
  }

  Future<NoteModel?> getNoteById(String id) async {
    if (_usePrefs) {
      final notes = await getNotes();
      for (final note in notes) {
        if (note.id == id) return note;
      }
      return null;
    }

    final row = await _db!.getNoteById(id);
    if (row == null) return null;
    return NoteModel.fromDrift(row, _db!);
  }

  Future<void> addNote(NoteModel note) async {
    if (_usePrefs) {
      final notes = await getNotes();
      notes.removeWhere((n) => n.id == note.id);
      notes.add(note);
      notes.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      await _savePrefsNotes(notes);
      return;
    }

    await _db!.upsertNote(note.toCompanion(_db!));
  }

  Future<void> updateNote(NoteModel note) async {
    if (_usePrefs) {
      final notes = await getNotes();
      notes.removeWhere((n) => n.id == note.id);
      notes.add(note);
      notes.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      await _savePrefsNotes(notes);
      return;
    }

    await _db!.upsertNote(note.toCompanion(_db!));
  }

  Future<void> deleteNote(String id) async {
    if (_usePrefs) {
      final notes = await getNotes();
      notes.removeWhere((n) => n.id == id);
      await _savePrefsNotes(notes);
      return;
    }

    await _db!.deleteNoteById(id);
  }

  Future<void> _savePrefsNotes(List<NoteModel> notes) async {
    final raw = jsonEncode(notes.map((e) => e.toJson()).toList());
    await _prefs!.setString(_notesKey, raw);
  }
}
