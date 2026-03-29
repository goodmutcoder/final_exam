// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NoteModel _$NoteModelFromJson(Map<String, dynamic> json) => NoteModel(
  id: json['id'] as String,
  title: json['title'] as String,
  extractedText: json['extractedText'] as String,
  summary: json['summary'] as String,
  imagePath: json['imagePath'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  quiz: json['quiz'] as String? ?? '',
  summaryStyle: json['summaryStyle'] as String? ?? 'bullet',
);

Map<String, dynamic> _$NoteModelToJson(NoteModel instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'extractedText': instance.extractedText,
  'summary': instance.summary,
  'imagePath': instance.imagePath,
  'createdAt': instance.createdAt.toIso8601String(),
  'tags': instance.tags,
  'quiz': instance.quiz,
  'summaryStyle': instance.summaryStyle,
};
