import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:hive/hive.dart';

import '../../../../core/network/dio_client.dart';

class RemoteSummaryDataSource {
  final Box<String> cache;
  RemoteSummaryDataSource(this.cache);

  Future<String> summarize(String text, {String style = 'bullet'}) async {
    final key = '${style}_${text.hashCode}';
    final cached = cache.get(key);
    if (cached != null) return cached;

    final dio = DioClient.create();
    final response = await dio.post(
      '/v1beta/models/gemini-2.5-flash:generateContent',
      data: {
        'contents': [
          {
            'parts': [
              {
                'text': _summaryPrompt(style, text),
              }
            ]
          }
        ]
      },
    );

    final summary = (((response.data['candidates'] as List).first['content']['parts'] as List)
        .first['text']) as String;
    await cache.put(key, summary);
    return summary.trim();
  }

  Future<String> generateQuiz(String text) async {
    final key = 'quiz_${text.hashCode}';
    final cached = cache.get(key);
    if (cached != null) return cached;

    final dio = DioClient.create();
    final response = await dio.post(
      '/v1beta/models/gemini-2.5-flash:generateContent',
      data: {
        'contents': [
          {
            'parts': [
              {
                'text': 'Create a short study quiz from the following text. Return exactly 5 items: 3 short-answer questions and 2 multiple-choice questions with the correct answer shown under each. Use markdown headings and bullets. If equations appear, format them with standard LaTeX delimiters like \$...\$ or \$\$...\$\$.\n\n$text'
              }
            ]
          }
        ]
      },
    );

    final quiz = (((response.data['candidates'] as List).first['content']['parts'] as List)
        .first['text']) as String;
    await cache.put(key, quiz);
    return quiz.trim();
  }

  Future<String> extractTextFromImageBytes(Uint8List bytes, {required String mimeType}) async {
    final dio = DioClient.create();
    final response = await dio.post(
      '/v1beta/models/gemini-2.5-flash:generateContent',
      data: {
        'contents': [
          {
            'parts': [
              {
                'text': 'Extract all visible text from this image exactly as written. Preserve line breaks when possible. Return only the extracted text with no explanation.'
              },
              {
                'inlineData': {
                  'mimeType': mimeType,
                  'data': base64Encode(bytes),
                }
              }
            ]
          }
        ]
      },
    );

    return ((((response.data['candidates'] as List).first['content']['parts'] as List)
        .first['text']) as String)
        .trim();
  }

  String _summaryPrompt(String style, String text) {
    switch (style) {
      case 'concise':
        return 'Summarize this OCR text in 2-3 very concise sentences. Preserve equations using LaTeX delimiters \$...\$ or \$\$...\$\$ when needed.\n\n$text';
      case 'detailed':
        return 'Give a detailed summary of this OCR text with clear paragraphs, important concepts, and definitions. Preserve equations using LaTeX delimiters \$...\$ or \$\$...\$\$ when needed.\n\n$text';
      case 'study':
        return 'Rewrite this OCR text as study notes with headings, key points, and memorable takeaways. Use markdown bullets and preserve equations using LaTeX delimiters \$...\$ or \$\$...\$\$ when needed.\n\n$text';
      case 'bullet':
      default:
        return 'Summarize this OCR text in 3 concise bullet points. If the text is very short, say that clearly and keep the summary brief. Preserve equations using LaTeX delimiters \$...\$ or \$\$...\$\$ when needed.\n\n$text';
    }
  }
}
