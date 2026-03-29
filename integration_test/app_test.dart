import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_vision_journal/app/app.dart';
import 'package:smart_vision_journal/core/di/injection.dart';
import 'package:smart_vision_journal/core/error/failure.dart';
import 'package:smart_vision_journal/features/notes/domain/entities/note.dart';
import 'package:smart_vision_journal/features/notes/domain/repositories/note_repository.dart';
import 'package:smart_vision_journal/features/notes/domain/usecases/add_note.dart';
import 'package:smart_vision_journal/features/notes/domain/usecases/delete_note.dart';
import 'package:smart_vision_journal/features/notes/domain/usecases/get_notes.dart';
import 'package:smart_vision_journal/features/notes/domain/usecases/update_note.dart';

class FakeNoteRepository implements NoteRepository {
  final List<Note> notes = [];

  @override
  Future<Either<Failure, Unit>> addNote(Note note) async {
    notes.add(note);
    return const Right(unit);
  }

  @override
  Future<Either<Failure, Unit>> deleteNote(String id) async {
    notes.removeWhere((n) => n.id == id);
    return const Right(unit);
  }

  @override
  Future<Either<Failure, List<Note>>> getNotes() async => Right(List.of(notes));

  @override
  Future<Either<Failure, String>> summarize(String text) async =>
      const Right('');

  @override
  Future<Either<Failure, Unit>> updateNote(Note note) async {
    final index = notes.indexWhere((n) => n.id == note.id);
    if (index != -1) notes[index] = note;
    return const Right(unit);
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('user can add and save a note from the app', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await sl.reset();
    final repo = FakeNoteRepository();

    sl.registerSingleton<SharedPreferences>(prefs);
    sl.registerLazySingleton<NoteRepository>(() => repo);
    sl.registerLazySingleton(() => AddNote(sl<NoteRepository>()));
    sl.registerLazySingleton(() => UpdateNote(sl<NoteRepository>()));
    sl.registerLazySingleton(() => DeleteNote(sl<NoteRepository>()));
    sl.registerLazySingleton(() => GetNotes(sl<NoteRepository>()));

    await tester.pumpWidget(
      const ProviderScope(child: SmartVisionJournalApp()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Add note'), findsOneWidget);
    await tester.tap(find.text('Add note'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const Key('titleField')),
      'Integration Note',
    );
    await tester.enterText(
      find.byKey(const Key('extractedTextField')),
      'This is OCR text for testing.',
    );

    final saveFinder = find.text('Save note').last;
    await tester.ensureVisible(saveFinder);
    await tester.pumpAndSettle();

    await tester.tap(saveFinder);
    await tester.pumpAndSettle();

    expect(find.text('Integration Note'), findsOneWidget);
  });
}
