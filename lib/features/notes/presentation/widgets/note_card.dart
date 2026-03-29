import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/note.dart';

class NoteCard extends StatelessWidget {
  final Note note;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  const NoteCard({super.key, required this.note, required this.onTap, this.onDelete});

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

  @override
  Widget build(BuildContext context) {
    final imgBytes = _tryDecodeDataImage(note.imagePath);
    final previewText = note.summary.isEmpty ? note.extractedText : note.summary;

    return Hero(
      tag: note.id,
      child: Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (imgBytes != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.memory(imgBytes, width: 72, height: 72, fit: BoxFit.cover),
                  )
                else
                  CircleAvatar(
                    radius: 28,
                    child: Text(note.title.isNotEmpty ? note.title.characters.first.toUpperCase() : 'N'),
                  ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(note.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.titleMedium),
                          ),
                          PopupMenuButton<String>(
                            onSelected: (value) {
                              if (value == 'delete') onDelete?.call();
                            },
                            itemBuilder: (_) => const [
                              PopupMenuItem(value: 'delete', child: Text('Delete')),
                            ],
                          ),
                        ],
                      ),
                      Text(DateFormat.yMMMd().add_jm().format(note.createdAt), style: Theme.of(context).textTheme.bodySmall),
                      const SizedBox(height: 6),
                      if (note.tags.isNotEmpty)
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            for (final tag in note.tags.take(3)) Chip(label: Text(tag), visualDensity: VisualDensity.compact),
                            if (note.tags.length > 3) Chip(label: Text('+${note.tags.length - 3}'), visualDensity: VisualDensity.compact),
                          ],
                        ),
                      const SizedBox(height: 6),
                      Text(
                        previewText,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
