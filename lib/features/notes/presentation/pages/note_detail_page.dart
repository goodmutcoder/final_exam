import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/note.dart';
import '../providers/notes_provider.dart';
import '../services/pdf_export_service.dart';
import '../widgets/rendered_content.dart';

class NoteDetailPage extends ConsumerWidget {
  final String noteId;
  const NoteDetailPage({super.key, required this.noteId});

  Uint8List? _tryDecodeDataImage(String imagePath) {
    if (!imagePath.startsWith('data:image')) return null;
    final commaIndex = imagePath.indexOf(',');
    if (commaIndex == -1) return null;
    try {
      return base64Decode(imagePath.substring(commaIndex + 1));
    } catch (_) {
      return null;
    }
  }

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete note?'),
        content: const Text('This action cannot be undone.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Delete')),
        ],
      ),
    );
    if (confirmed != true) return;

    final error = await ref.read(notesProvider.notifier).delete(noteId);
    if (context.mounted && error != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
      return;
    }
    await ref.read(notesProvider.notifier).refreshNotes();
    if (context.mounted) context.router.back();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notes = ref.watch(notesProvider).valueOrNull ?? [];
    Note? note;
    for (final item in notes) {
      if (item.id == noteId) {
        note = item;
        break;
      }
    }
    if (note == null) {
      return const Scaffold(body: Center(child: Text('Note not found')));
    }
    final currentNote = note;
    final imageBytes = _tryDecodeDataImage(currentNote.imagePath);

    return Scaffold(
      appBar: AppBar(
        title: Text(currentNote.title),
        actions: [
          IconButton(
            tooltip: 'Copy OCR text',
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: currentNote.extractedText));
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Extracted text copied')));
              }
            },
            icon: const Icon(Icons.copy),
          ),
          IconButton(
            tooltip: 'Export PDF',
            onPressed: () async => PdfExportService.exportNote(currentNote),
            icon: const Icon(Icons.picture_as_pdf_outlined),
          ),
          IconButton(
            tooltip: 'Edit note',
            onPressed: () => context.router.pushPath('/add?editId=${currentNote.id}'),
            icon: const Icon(Icons.edit),
          ),
          IconButton(
            tooltip: 'Delete note',
            onPressed: () => _delete(context, ref),
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: Hero(
        tag: currentNote.id,
        child: Material(
          color: Colors.transparent,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (imageBytes != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.memory(imageBytes, height: 240, fit: BoxFit.cover),
                )
              else if (!kIsWeb && currentNote.imagePath.isNotEmpty)
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.file(File(currentNote.imagePath), height: 240, fit: BoxFit.cover),
                ),
              const SizedBox(height: 16),
              Text(DateFormat.yMMMMd().add_jm().format(currentNote.createdAt), style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 12),
              if (currentNote.tags.isNotEmpty)
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [for (final tag in currentNote.tags) Chip(label: Text(tag))],
                ),
              const SizedBox(height: 16),
              Text('Summary (${currentNote.summaryStyle})', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Theme.of(context).colorScheme.surfaceContainerHighest.withOpacity(0.35),
                ),
                child: RenderedContent(content: currentNote.summary, emptyText: 'No AI summary yet.'),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: Text('Extracted text', style: Theme.of(context).textTheme.titleLarge)),
                  TextButton.icon(
                    onPressed: () async {
                      await Clipboard.setData(ClipboardData(text: currentNote.extractedText));
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Extracted text copied')));
                      }
                    },
                    icon: const Icon(Icons.copy_all),
                    label: const Text('Copy'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: RenderedContent(content: currentNote.extractedText, emptyText: 'No OCR text yet.'),
                ),
              ),
              const SizedBox(height: 16),
              Text('Quiz', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: RenderedContent(content: currentNote.quiz, emptyText: 'No quiz generated yet.'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
