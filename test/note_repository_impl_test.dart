import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:smart_vision_journal/features/notes/data/datasources/local_note_data_source.dart';
import 'package:smart_vision_journal/features/notes/data/datasources/remote_summary_data_source.dart';
import 'package:smart_vision_journal/features/notes/data/models/note_model.dart';
import 'package:smart_vision_journal/features/notes/data/repositories/note_repository_impl.dart';
import 'package:smart_vision_journal/features/notes/domain/entities/note.dart';

class MockLocalNoteDataSource extends Mock implements LocalNoteDataSource {}
class MockRemoteSummaryDataSource extends Mock implements RemoteSummaryDataSource {}

void main() {
  late MockLocalNoteDataSource local;
  late MockRemoteSummaryDataSource remote;
  late NoteRepositoryImpl repository;

  final note = Note(
    id: '1',
    title: 'Physics note',
    extractedText: 'Angular momentum note',
    summary: '',
    imagePath: '',
    createdAt: DateTime(2026, 3, 6),
  );

  setUpAll(() {
    registerFallbackValue(
      NoteModel(
        id: '0',
        title: 'fallback',
        extractedText: '',
        summary: '',
        imagePath: '',
        createdAt: DateTime(2026, 1, 1),
      ),
    );
  });

  setUp(() {
    local = MockLocalNoteDataSource();
    remote = MockRemoteSummaryDataSource();
    repository = NoteRepositoryImpl(local: local, remote: remote);
  });

  test('addNote saves through local data source', () async {
    when(() => local.addNote(any())).thenAnswer((_) async {});

    final result = await repository.addNote(note);

    expect(result, const Right(unit));
    verify(() => local.addNote(any())).called(1);
  });

  test('getNotes returns domain entities', () async {
    when(() => local.getNotes()).thenAnswer((_) async => [NoteModel.fromEntity(note)]);

    final result = await repository.getNotes();

    expect(result.isRight(), isTrue);
    expect(result.getOrElse(() => []), hasLength(1));
    expect(result.getOrElse(() => []).first.title, 'Physics note');
  });

  test('summarize delegates to remote source', () async {
    when(() => remote.summarize(any(), style: any(named: 'style'))).thenAnswer((_) async => 'summary');

    final result = await repository.summarize('hello');

    expect(result.getOrElse(() => ''), 'summary');
  });
}
