import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/note.dart';
import '../../domain/repositories/note_repository.dart';
import '../datasources/local_note_data_source.dart';
import '../datasources/remote_summary_data_source.dart';
import '../models/note_model.dart';

class NoteRepositoryImpl implements NoteRepository {
  final LocalNoteDataSource local;
  final RemoteSummaryDataSource remote;

  NoteRepositoryImpl({required this.local, required this.remote});

  @override
  Future<Either<Failure, Unit>> addNote(Note note) async {
    try {
      await local.addNote(NoteModel.fromEntity(note));
      return const Right(unit);
    } catch (e) {
      return Left(Failure('Failed to save note: $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateNote(Note note) async {
    try {
      await local.updateNote(NoteModel.fromEntity(note));
      return const Right(unit);
    } catch (e) {
      return Left(Failure('Failed to update note: $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteNote(String id) async {
    try {
      await local.deleteNote(id);
      return const Right(unit);
    } catch (e) {
      return Left(Failure('Failed to delete note: $e'));
    }
  }

  @override
  Future<Either<Failure, List<Note>>> getNotes() async {
    try {
      final notes = await local.getNotes();
      return Right(notes.map((e) => e.toEntity()).toList());
    } catch (e) {
      return Left(Failure('Failed to load notes: $e'));
    }
  }

  @override
  Future<Either<Failure, String>> summarize(String text) async {
    try {
      final summary = await remote.summarize(text);
      return Right(summary);
    } catch (e) {
      return Left(Failure('Failed to summarize text: $e'));
    }
  }
}
