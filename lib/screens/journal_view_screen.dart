import 'package:material_ui/material_ui.dart';
import '../models/journal_entry.dart';
import '../models/mood.dart';
import 'journal_edit_screen.dart';

class JournalViewScreen extends StatelessWidget {
  final JournalEntry entry;

  const JournalViewScreen({super.key, required this.entry});

  @override
  Widget build(BuildContext context) {
    final mood = moodByKey(entry.mood);
    return Scaffold(
      appBar: AppBar(
        title: Text(entry.title.isEmpty ? '(Untitled)' : entry.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () async {
              final result = await Navigator.push<JournalEntry>(
                context,
                MaterialPageRoute(
                  builder: (_) => JournalEditScreen(existing: entry),
                ),
              );
              if (result != null && context.mounted) {
                Navigator.pop(context, result);
              }
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Chip(
                  avatar: Icon(mood.icon, size: 18, color: mood.color),
                  label: Text(mood.label),
                  backgroundColor: mood.color.withValues(alpha: 0.12),
                ),
                const SizedBox(width: 12),
                Text(
                  _formatDate(entry.createdAt),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              entry.body.isEmpty ? '(No content)' : entry.body,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime dt) {
    final local = dt.toLocal();
    return '${local.year}-${local.month.toString().padLeft(2, '0')}-'
        '${local.day.toString().padLeft(2, '0')} '
        '${local.hour.toString().padLeft(2, '0')}:'
        '${local.minute.toString().padLeft(2, '0')}';
  }
}