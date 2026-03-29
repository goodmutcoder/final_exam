import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/di/injection.dart';
import '../../data/datasources/remote_summary_data_source.dart';
import '../../domain/entities/note.dart';
import '../../domain/usecases/add_note.dart';
import '../../domain/usecases/update_note.dart';
import '../providers/notes_provider.dart';
import '../widgets/rendered_content.dart';

class AddEditNotePage extends ConsumerStatefulWidget {
  final String? existingNoteId;
  const AddEditNotePage({super.key, this.existingNoteId});

  @override
  ConsumerState<AddEditNotePage> createState() => _AddEditNotePageState();
}

class _AddEditNotePageState extends ConsumerState<AddEditNotePage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _textController = TextEditingController();
  final _summaryController = TextEditingController();
  final _quizController = TextEditingController();
  final _tagsController = TextEditingController();

  String _imagePath = '';
  Uint8List? _imageBytes;
  String _imageMimeType = 'image/jpeg';
  bool _loading = false;
  String _summaryStyle = 'bullet';
  String? _hydratedForId;

  bool get _isEditing => widget.existingNoteId != null;

  void _hydrateFromNote(Note existing) {
    if (_hydratedForId == existing.id) return;
    _hydratedForId = existing.id;
    _titleController.text = existing.title;
    _textController.text = existing.extractedText;
    _summaryController.text = existing.summary;
    _quizController.text = existing.quiz;
    _tagsController.text = existing.tags.join(', ');
    _summaryStyle = existing.summaryStyle;
    _hydrateExistingImage(existing.imagePath);
  }

  void _hydrateExistingImage(String imagePath) {
    if (imagePath.startsWith('data:image')) {
      final commaIndex = imagePath.indexOf(',');
      if (commaIndex != -1) {
        final header = imagePath.substring(0, commaIndex);
        final mimeMatch = RegExp(r'data:(.*?);base64').firstMatch(header);
        _imageMimeType = mimeMatch?.group(1) ?? 'image/jpeg';
        _imageBytes = base64Decode(imagePath.substring(commaIndex + 1));
        _imagePath = '';
      }
    } else {
      _imagePath = imagePath;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _textController.dispose();
    _summaryController.dispose();
    _quizController.dispose();
    _tagsController.dispose();
    super.dispose();
  }

  Future<void> _pickAndExtractText() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery);
    if (file == null) return;

    final bytes = await file.readAsBytes();
    final mimeType = _mimeTypeFromName(file.name);

    setState(() {
      _loading = true;
      _imagePath = file.path;
      _imageBytes = bytes;
      _imageMimeType = mimeType;
    });

    try {
      String extractedText = '';

      final useRemoteOcr = kIsWeb || Platform.isMacOS;

      if (useRemoteOcr) {
        extractedText = await sl<RemoteSummaryDataSource>()
            .extractTextFromImageBytes(bytes, mimeType: mimeType);
      } else {
        final recognizer = TextRecognizer();
        try {
          final inputImage = InputImage.fromFilePath(file.path);
          final recognizedText = await recognizer.processImage(inputImage);
          extractedText = recognizedText.text.trim();
        } finally {
          await recognizer.close();
        }

        if (extractedText.isEmpty) {
          extractedText = await sl<RemoteSummaryDataSource>()
              .extractTextFromImageBytes(bytes, mimeType: mimeType);
        }
      }

      _textController.text = extractedText;
      if (_titleController.text.isEmpty && extractedText.isNotEmpty) {
        _titleController.text = extractedText.split('\n').first.trim();
      }

      if (mounted && extractedText.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No text was detected in the image.')),
        );
      }

      setState(() {});
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to extract text: $e')));
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  String _mimeTypeFromName(String name) {
    final lower = name.toLowerCase();
    if (lower.endsWith('.png')) return 'image/png';
    if (lower.endsWith('.webp')) return 'image/webp';
    if (lower.endsWith('.gif')) return 'image/gif';
    return 'image/jpeg';
  }

  Future<void> _summarize() async {
    if (_textController.text.trim().isEmpty) return;
    setState(() => _loading = true);
    try {
      final summary = await sl<RemoteSummaryDataSource>().summarize(
        _textController.text.trim(),
        style: _summaryStyle,
      );
      _summaryController.text = summary;
      setState(() {});
    } catch (e) {
      if (mounted)
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to summarize text: $e')));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _generateQuiz() async {
    if (_textController.text.trim().isEmpty) return;
    setState(() => _loading = true);
    try {
      final quiz = await sl<RemoteSummaryDataSource>().generateQuiz(
        _textController.text.trim(),
      );
      _quizController.text = quiz;
      setState(() {});
    } catch (e) {
      if (mounted)
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to generate quiz: $e')));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final storedImage = _imageBytes == null
        ? _imagePath
        : 'data:$_imageMimeType;base64,${base64Encode(_imageBytes!)}';
    final existing = widget.existingNoteId == null
        ? null
        : () {
            for (final item
                in ref.read(notesProvider).valueOrNull ?? const <Note>[]) {
              if (item.id == widget.existingNoteId) return item;
            }
            return null;
          }();
    final tags = _tagsController.text
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toSet()
        .toList();

    final note = Note(
      id: existing?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      extractedText: _textController.text.trim(),
      summary: _summaryController.text.trim(),
      imagePath: storedImage,
      createdAt: existing?.createdAt ?? DateTime.now(),
      tags: tags,
      quiz: _quizController.text.trim(),
      summaryStyle: _summaryStyle,
    );

    final result = _isEditing
        ? await sl<UpdateNote>()(note)
        : await sl<AddNote>()(note);
    result.fold(
      (l) => ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l.message))),
      (_) async {
        await ref.read(notesProvider.notifier).refreshNotes();
        if (mounted) context.router.back();
      },
    );
  }

  Widget _buildPreview() {
    if (_imageBytes != null) {
      return Image.memory(
        _imageBytes!,
        height: 180,
        fit: BoxFit.cover,
        width: double.infinity,
      );
    }
    if (!kIsWeb && _imagePath.isNotEmpty) {
      return Image.file(
        File(_imagePath),
        height: 180,
        fit: BoxFit.cover,
        width: double.infinity,
      );
    }
    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    final existing = widget.existingNoteId == null
        ? null
        : () {
            for (final item
                in ref.watch(notesProvider).valueOrNull ?? const <Note>[]) {
              if (item.id == widget.existingNoteId) return item;
            }
            return null;
          }();
    if (existing != null) {
      _hydrateFromNote(existing);
    }

    final styles = const {
      'concise': 'Concise',
      'detailed': 'Detailed',
      'bullet': 'Bullet points',
      'study': 'Study notes',
    };

    return Scaffold(
      appBar: AppBar(title: Text(_isEditing ? 'Edit Note' : 'Add Note')),
      body: Stack(
        children: [
          Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (_imagePath.isNotEmpty || _imageBytes != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: _buildPreview(),
                  ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: _pickAndExtractText,
                  icon: const Icon(Icons.image_search),
                  label: Text(
                    kIsWeb
                        ? 'Pick image + OCR (Gemini Vision)'
                        : 'Pick image + OCR',
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  key: const Key('titleField'),
                  controller: _titleController,
                  decoration: const InputDecoration(labelText: 'Title'),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty)
                      return 'Title is required';
                    if (value.trim().length < 3) return 'Minimum 3 characters';
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _tagsController,
                  decoration: const InputDecoration(
                    labelText: 'Tags',
                    hintText: 'Physics, Quantum, Homework',
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: _summaryStyle,
                  decoration: const InputDecoration(labelText: 'Summary style'),
                  items: [
                    for (final entry in styles.entries)
                      DropdownMenuItem(
                        value: entry.key,
                        child: Text(entry.value),
                      ),
                  ],
                  onChanged: (value) =>
                      setState(() => _summaryStyle = value ?? 'bullet'),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  key: const Key('extractedTextField'),
                  controller: _textController,
                  decoration: const InputDecoration(
                    labelText: 'Extracted text',
                  ),
                  minLines: 6,
                  maxLines: 12,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty)
                      return 'Text is required';
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _summarize,
                        icon: const Icon(Icons.auto_awesome),
                        label: const Text('Summarize with AI'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _generateQuiz,
                        icon: const Icon(Icons.quiz_outlined),
                        label: const Text('Generate quiz'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _summaryController,
                  decoration: const InputDecoration(labelText: 'AI Summary'),
                  minLines: 4,
                  maxLines: 10,
                ),
                if (_summaryController.text.trim().isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: RenderedContent(
                        content: _summaryController.text,
                        emptyText: 'No AI summary yet.',
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                TextFormField(
                  controller: _quizController,
                  decoration: const InputDecoration(labelText: 'Quiz'),
                  minLines: 4,
                  maxLines: 12,
                ),
                if (_quizController.text.trim().isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: RenderedContent(
                        content: _quizController.text,
                        emptyText: 'No quiz yet.',
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                FilledButton.icon(
                  key: const Key('saveNoteButton'),
                  onPressed: _save,
                  icon: const Icon(Icons.save),
                  label: Text(_isEditing ? 'Update note' : 'Save note'),
                ),
              ],
            ),
          ),
          if (_loading)
            ColoredBox(
              color: Colors.black12,
              child: const Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }
}
