import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_vision_journal/core/di/injection.dart';
import 'package:smart_vision_journal/core/error/failure.dart';
import 'package:smart_vision_journal/features/notes/domain/entities/note.dart';
import 'package:smart_vision_journal/features/notes/domain/repositories/note_repository.dart';
import 'package:smart_vision_journal/features/notes/domain/usecases/add_note.dart';
import 'package:smart_vision_journal/features/notes/domain/usecases/delete_note.dart';
import 'package:smart_vision_journal/features/notes/domain/usecases/get_notes.dart';
import 'package:smart_vision_journal/features/notes/domain/usecases/update_note.dart';
import 'package:smart_vision_journal/features/notes/presentation/pages/add_edit_note_page.dart';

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
  Future<Either<Failure, String>> generateQuiz(String text) async =>
      const Right('');

  @override
  Future<Either<Failure, Unit>> updateNote(Note note) async {
    final index = notes.indexWhere((n) => n.id == note.id);
    if (index != -1) notes[index] = note;
    return const Right(unit);
  }
}

void main() {
  late FakeNoteRepository repository;

  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await sl.reset();

    repository = FakeNoteRepository();

    sl.registerSingleton<SharedPreferences>(prefs);
    sl.registerLazySingleton<NoteRepository>(() => repository);
    sl.registerLazySingleton(() => AddNote(sl<NoteRepository>()));
    sl.registerLazySingleton(() => UpdateNote(sl<NoteRepository>()));
    sl.registerLazySingleton(() => DeleteNote(sl<NoteRepository>()));
    sl.registerLazySingleton(() => GetNotes(sl<NoteRepository>()));
  });

  testWidgets('form shows validation errors for empty title and text',
      (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: AddEditNotePage(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    final scrollable = find.byType(Scrollable).first;

    await tester.drag(scrollable, const Offset(0, -1600));
    await tester.pumpAndSettle();

    final saveButton = find.byType(FilledButton).first;
    expect(saveButton, findsOneWidget);

    await tester.tap(saveButton, warnIfMissed: false);
    await tester.pumpAndSettle();

    await tester.drag(scrollable, const Offset(0, 1600));
    await tester.pumpAndSettle();

    expect(find.text('Title is required'), findsOneWidget);
    expect(find.text('Text is required'), findsOneWidget);
  });
}
