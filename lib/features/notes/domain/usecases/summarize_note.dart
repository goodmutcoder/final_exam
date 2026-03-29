import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../repositories/note_repository.dart';

class SummarizeNote {
  final NoteRepository repository;
  SummarizeNote(this.repository);

  Future<Either<Failure, String>> call(String text) => repository.summarize(text);
}
