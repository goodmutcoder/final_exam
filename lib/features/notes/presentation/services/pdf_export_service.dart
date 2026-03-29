import 'dart:convert';
import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../domain/entities/note.dart';

class PdfExportService {
  static Uint8List? decodeImage(String imagePath) {
    if (!imagePath.startsWith('data:image')) return null;
    final commaIndex = imagePath.indexOf(',');
    if (commaIndex == -1) return null;
    try {
      return base64Decode(imagePath.substring(commaIndex + 1));
    } catch (_) {
      return null;
    }
  }

  static Future<void> exportNote(Note note) async {
    final doc = pw.Document();
    final imageBytes = decodeImage(note.imagePath);
    final image = imageBytes != null ? pw.MemoryImage(imageBytes) : null;

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (context) => [
          pw.Text(note.title, style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 8),
          pw.Text('Created: ${note.createdAt}'),
          if (note.tags.isNotEmpty) ...[
            pw.SizedBox(height: 8),
            pw.Text('Tags: ${note.tags.join(', ')}'),
          ],
          pw.SizedBox(height: 12),
          if (image != null) pw.Image(image, height: 180, fit: pw.BoxFit.cover),
          pw.SizedBox(height: 16),
          pw.Text('Summary (${note.summaryStyle})', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 6),
          pw.Text(note.summary.isEmpty ? 'No summary available.' : note.summary),
          pw.SizedBox(height: 16),
          pw.Text('Extracted text', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 6),
          pw.Text(note.extractedText),
          if (note.quiz.trim().isNotEmpty) ...[
            pw.SizedBox(height: 16),
            pw.Text('Quiz', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 6),
            pw.Text(note.quiz),
          ]
        ],
      ),
    );

    await Printing.sharePdf(bytes: await doc.save(), filename: '${note.title.replaceAll(' ', '_')}.pdf');
  }
}
