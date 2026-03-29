import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/note.dart';
import '../providers/notes_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/note_card.dart';

class NotesListPage extends ConsumerWidget {
  const NotesListPage({super.key});

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref, String id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete note?'),
        content: const Text('This note will be removed from your journal.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Delete')),
        ],
      ),
    );
    if (confirmed != true) return;

    final error = await ref.read(notesProvider.notifier).delete(id);
    if (error != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
    }
    await ref.read(notesProvider.notifier).refreshNotes();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notesAsync = ref.watch(filteredNotesProvider);
    final rawNotes = ref.watch(notesProvider).valueOrNull ?? <Note>[];
    final query = ref.watch(noteSearchProvider);
    final selectedTag = ref.watch(selectedTagProvider);
    final tags = ref.watch(availableTagsProvider);
    final sort = ref.watch(noteSortProvider);
    final summarizedCount = rawNotes.where((n) => n.summary.trim().isNotEmpty).length;
    final quizCount = rawNotes.where((n) => n.quiz.trim().isNotEmpty).length;
    final taggedCount = rawNotes.where((n) => n.tags.isNotEmpty).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Vision Journal'),
        actions: [
          IconButton(
            tooltip: 'Toggle theme',
            onPressed: () => ref.read(themeProvider.notifier).toggle(),
            icon: const Icon(Icons.brightness_6),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.router.pushPath('/add'),
        icon: const Icon(Icons.add),
        label: const Text('Add note'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Column(
              children: [
                _DashboardRow(
                  totalNotes: rawNotes.length,
                  summarizedCount: summarizedCount,
                  taggedCount: taggedCount,
                  quizCount: quizCount,
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Search title, OCR text, summary, or quiz',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: query.isEmpty
                        ? null
                        : IconButton(
                            onPressed: () => ref.read(noteSearchProvider.notifier).state = '',
                            icon: const Icon(Icons.clear),
                          ),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  onChanged: (value) => ref.read(noteSearchProvider.notifier).state = value,
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            FilterChip(
                              label: const Text('All tags'),
                              selected: selectedTag == null,
                              onSelected: (_) => ref.read(selectedTagProvider.notifier).state = null,
                            ),
                            const SizedBox(width: 8),
                            for (final tag in tags) ...[
                              FilterChip(
                                label: Text(tag),
                                selected: selectedTag == tag,
                                onSelected: (_) => ref.read(selectedTagProvider.notifier).state = selectedTag == tag ? null : tag,
                              ),
                              const SizedBox(width: 8),
                            ],
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    DropdownButton<NoteSortOption>(
                      value: sort,
                      onChanged: (value) {
                        if (value != null) {
                          ref.read(noteSortProvider.notifier).state = value;
                        }
                      },
                      items: const [
                        DropdownMenuItem(value: NoteSortOption.newest, child: Text('Newest')),
                        DropdownMenuItem(value: NoteSortOption.oldest, child: Text('Oldest')),
                        DropdownMenuItem(value: NoteSortOption.titleAZ, child: Text('A–Z')),
                        DropdownMenuItem(value: NoteSortOption.titleZA, child: Text('Z–A')),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: notesAsync.when(
              data: (items) => items.isEmpty
                  ? Center(
                      child: Text(
                        query.isEmpty && selectedTag == null ? 'No notes yet' : 'No notes match this filter',
                      ),
                    )
                  : ListView.builder(
                      itemCount: items.length,
                      itemBuilder: (context, index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeInOut,
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        child: NoteCard(
                          note: items[index],
                          onTap: () => context.router.pushPath('/detail/${items[index].id}'),
                          onDelete: () => _confirmDelete(context, ref, items[index].id),
                        ),
                      ),
                    ),
              error: (e, _) => Center(child: Text('Error: $e')),
              loading: () => const Center(child: CircularProgressIndicator()),
            ),
          ),
        ],
      ),
    );
  }
}

class _DashboardRow extends StatelessWidget {
  final int totalNotes;
  final int summarizedCount;
  final int taggedCount;
  final int quizCount;

  const _DashboardRow({
    required this.totalNotes,
    required this.summarizedCount,
    required this.taggedCount,
    required this.quizCount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _StatCard(label: 'Notes', value: '$totalNotes', icon: Icons.notes)),
        const SizedBox(width: 8),
        Expanded(child: _StatCard(label: 'Summaries', value: '$summarizedCount', icon: Icons.auto_awesome)),
        const SizedBox(width: 8),
        Expanded(child: _StatCard(label: 'Tagged', value: '$taggedCount', icon: Icons.sell_outlined)),
        const SizedBox(width: 8),
        Expanded(child: _StatCard(label: 'Quizzes', value: '$quizCount', icon: Icons.quiz_outlined)),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _StatCard({required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        child: Column(
          children: [
            Icon(icon),
            const SizedBox(height: 8),
            Text(value, style: Theme.of(context).textTheme.titleLarge),
            Text(label, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
