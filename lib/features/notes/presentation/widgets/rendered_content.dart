import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';

import '../utils/content_parser.dart';

class RenderedContent extends StatelessWidget {
  final String content;
  final String emptyText;

  const RenderedContent({
    super.key,
    required this.content,
    this.emptyText = 'Nothing here yet.',
  });

  @override
  Widget build(BuildContext context) {
    final normalized = normalizeLatexDelimiters(content).trim();
    if (normalized.isEmpty) return Text(emptyText);
    final lines = normalized.split('\n');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final rawLine in lines) ...[
          if (rawLine.trim().isEmpty)
            const SizedBox(height: 10)
          else
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: _buildLine(context, rawLine.trimRight()),
            ),
        ],
      ],
    );
  }

  Widget _buildLine(BuildContext context, String line) {
    final trimmed = line.trimLeft();
    if (trimmed.startsWith(r'$$') && trimmed.endsWith(r'$$') && trimmed.length > 4) {
      return Center(
        child: Math.tex(
          trimmed.substring(2, trimmed.length - 2),
          mathStyle: MathStyle.display,
          textStyle: Theme.of(context).textTheme.bodyLarge,
          onErrorFallback: (err) => Text(trimmed),
        ),
      );
    }

    String prefix = '';
    FontWeight? lineWeight;
    String text = trimmed;

    if (trimmed.startsWith('#')) {
      text = trimmed.replaceFirst(RegExp(r'^#+\s*'), '');
      lineWeight = FontWeight.bold;
    } else if (trimmed.startsWith('* ') || trimmed.startsWith('- ') || trimmed.startsWith('• ')) {
      prefix = '• ';
      text = trimmed.substring(2);
    } else {
      final match = RegExp(r'^(\d+\.\s)(.*)$').firstMatch(trimmed);
      if (match != null) {
        prefix = match.group(1)!;
        text = match.group(2)!;
      }
    }

    return RichText(
      text: TextSpan(
        style: Theme.of(context).textTheme.bodyLarge,
        children: [
          if (prefix.isNotEmpty) TextSpan(text: prefix),
          ..._parseInline(context, text, inheritedWeight: lineWeight),
        ],
      ),
    );
  }

  List<InlineSpan> _parseInline(BuildContext context, String line, {FontWeight? inheritedWeight}) {
    final spans = <InlineSpan>[];
    final regex = RegExp(r'(\$\$.*?\$\$|\$.*?\$)', dotAll: true);
    int start = 0;
    for (final match in regex.allMatches(line)) {
      if (match.start > start) {
        spans.addAll(_parseBoldText(line.substring(start, match.start), inheritedWeight));
      }
      final token = match.group(0)!;
      final display = token.startsWith(r'$$') && token.endsWith(r'$$');
      final tex = token.substring(display ? 2 : 1, token.length - (display ? 2 : 1));
      spans.add(
        WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Math.tex(
              tex,
              mathStyle: display ? MathStyle.display : MathStyle.text,
              textStyle: Theme.of(context).textTheme.bodyLarge,
              onErrorFallback: (err) => Text(token),
            ),
          ),
        ),
      );
      start = match.end;
    }
    if (start < line.length) {
      spans.addAll(_parseBoldText(line.substring(start), inheritedWeight));
    }
    return spans;
  }

  List<InlineSpan> _parseBoldText(String text, FontWeight? inheritedWeight) {
    final spans = <InlineSpan>[];
    final regex = RegExp(r'\*\*(.*?)\*\*');
    int start = 0;
    for (final match in regex.allMatches(text)) {
      if (match.start > start) {
        spans.add(TextSpan(text: text.substring(start, match.start), style: TextStyle(fontWeight: inheritedWeight)));
      }
      spans.add(TextSpan(text: match.group(1), style: const TextStyle(fontWeight: FontWeight.bold)));
      start = match.end;
    }
    if (start < text.length) {
      spans.add(TextSpan(text: text.substring(start), style: TextStyle(fontWeight: inheritedWeight)));
    }
    return spans;
  }
}
