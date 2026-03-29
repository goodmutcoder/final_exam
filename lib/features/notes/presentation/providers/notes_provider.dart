import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection.dart';
import '../../domain/entities/note.dart';
import '../../domain/usecases/delete_note.dart';
import '../../domain/usecases/get_notes.dart';

class NotesNotifier extends AsyncNotifier<List<Note>> {
  @override
  Future<List<Note>> build() async {
    final result = await sl<GetNotes>()();
    return result.fold((l) => throw Exception(l.message), (r) => r);
  }

  Future<void> refreshNotes() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final result = await sl<GetNotes>()();
      return result.fold((l) => throw Exception(l.message), (r) => r);
    });
  }

  Future<String?> delete(String id) async {
    final result = await sl<DeleteNote>()(id);
    return result.fold((l) => l.message, (_) => null);
  }
}

enum NoteSortOption { newest, oldest, titleAZ, titleZA }

final notesProvider = AsyncNotifierProvider<NotesNotifier, List<Note>>(NotesNotifier.new);
final noteSearchProvider = StateProvider<String>((ref) => '');
final selectedTagProvider = StateProvider<String?>((ref) => null);
final noteSortProvider = StateProvider<NoteSortOption>((ref) => NoteSortOption.newest);

final availableTagsProvider = Provider<List<String>>((ref) {
  final notes = ref.watch(notesProvider).valueOrNull ?? [];
  final tags = <String>{};
  for (final note in notes) {
    tags.addAll(note.tags);
  }
  final result = tags.toList()..sort();
  return result;
});

final filteredNotesProvider = Provider<AsyncValue<List<Note>>>((ref) {
  final notesAsync = ref.watch(notesProvider);
  final query = ref.watch(noteSearchProvider).trim().toLowerCase();
  final selectedTag = ref.watch(selectedTagProvider);
  final sort = ref.watch(noteSortProvider);

  return notesAsync.whenData((notes) {
    var filtered = notes.where((note) {
      final haystack = [note.title, note.extractedText, note.summary, note.quiz, ...note.tags].join(' ').toLowerCase();
      final matchesQuery = query.isEmpty || haystack.contains(query);
      final matchesTag = selectedTag == null || note.tags.contains(selectedTag);
      return matchesQuery && matchesTag;
    }).toList();

    switch (sort) {
      case NoteSortOption.newest:
        filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
      case NoteSortOption.oldest:
        filtered.sort((a, b) => a.createdAt.compareTo(b.createdAt));
        break;
      case NoteSortOption.titleAZ:
        filtered.sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));
        break;
      case NoteSortOption.titleZA:
        filtered.sort((a, b) => b.title.toLowerCase().compareTo(a.title.toLowerCase()));
        break;
    }
    return filtered;
  });
});
