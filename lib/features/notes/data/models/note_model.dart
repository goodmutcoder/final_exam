import 'package:drift/drift.dart' as drift;
import 'package:json_annotation/json_annotation.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/note.dart';

part 'note_model.g.dart';

@JsonSerializable()
class NoteModel {
  NoteModel({
    required this.id,
    required this.title,
    required this.extractedText,
    required this.summary,
    required this.imagePath,
    required this.createdAt,
    this.tags = const [],
    this.quiz = '',
    this.summaryStyle = 'bullet',
  });

  final String id;
  final String title;
  final String extractedText;
  final String summary;
  final String imagePath;
  final DateTime createdAt;
  final List<String> tags;
  final String quiz;
  final String summaryStyle;

  factory NoteModel.fromJson(Map<String, dynamic> json) =>
      _$NoteModelFromJson(json);

  Map<String, dynamic> toJson() => _$NoteModelToJson(this);

  factory NoteModel.fromEntity(Note note) => NoteModel(
    id: note.id,
    title: note.title,
    extractedText: note.extractedText,
    summary: note.summary,
    imagePath: note.imagePath,
    createdAt: note.createdAt,
    tags: note.tags,
    quiz: note.quiz,
    summaryStyle: note.summaryStyle,
  );

  factory NoteModel.fromDrift(NoteRecord row, AppDatabase db) => NoteModel(
    id: row.id,
    title: row.title,
    extractedText: row.extractedText,
    summary: row.summary,
    imagePath: row.imagePath,
    createdAt: row.createdAt,
    tags: db.decodeTags(row.tagsJson),
    quiz: row.quiz,
    summaryStyle: row.summaryStyle,
  );

  NoteRecordsCompanion toCompanion(AppDatabase db) {
    return NoteRecordsCompanion(
      id: drift.Value(id),
      title: drift.Value(title),
      extractedText: drift.Value(extractedText),
      summary: drift.Value(summary),
      imagePath: drift.Value(imagePath),
      createdAt: drift.Value(createdAt),
      tagsJson: drift.Value(db.encodeTags(tags)),
      quiz: drift.Value(quiz),
      summaryStyle: drift.Value(summaryStyle),
    );
  }

  Note toEntity() => Note(
    id: id,
    title: title,
    extractedText: extractedText,
    summary: summary,
    imagePath: imagePath,
    createdAt: createdAt,
    tags: tags,
    quiz: quiz,
    summaryStyle: summaryStyle,
  );
}
