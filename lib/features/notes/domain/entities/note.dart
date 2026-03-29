class Note {
  final String id;
  final String title;
  final String extractedText;
  final String summary;
  final String imagePath;
  final DateTime createdAt;
  final List<String> tags;
  final String quiz;
  final String summaryStyle;

  const Note({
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
}
