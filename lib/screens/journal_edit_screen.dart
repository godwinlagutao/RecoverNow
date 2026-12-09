import 'package:material_ui/material_ui.dart';
import '../models/journal_entry.dart';
import '../models/mood.dart';

class JournalEditScreen extends StatefulWidget {
  final JournalEntry? existing;
  final String? mood;

  const JournalEditScreen({super.key, this.existing, this.mood})
      : assert(existing != null || mood != null,
            'Provide either an existing entry or a mood');

  @override
  State<JournalEditScreen> createState() => _JournalEditScreenState();
}

class _JournalEditScreenState extends State<JournalEditScreen> {
  late final TextEditingController _titleController;
  late final TextEditingController _bodyController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.existing?.title ?? '');
    _bodyController = TextEditingController(text: widget.existing?.body ?? '');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _save() {
    final now = DateTime.now();
    final entry = JournalEntry(
      id: widget.existing?.id ?? now.millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      body: _bodyController.text.trim(),
      mood: widget.existing?.mood ?? widget.mood!,
      createdAt: widget.existing?.createdAt ?? now,
      updatedAt: now,
    );
    print('SAVING: ${entry.toJson()}');   // add this
    Navigator.pop(context, entry);
  }

  @override
  Widget build(BuildContext context) {
    final moodKey = widget.existing?.mood ?? widget.mood!;
    final mood = moodByKey(moodKey);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.existing == null ? 'New Entry' : 'Edit Entry'),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: _save,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Chip(
              avatar: Icon(mood.icon, size: 18, color: mood.color),
              label: Text(mood.label),
              backgroundColor: mood.color.withValues(alpha:0.12),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: TextField(
                controller: _bodyController,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                decoration: const InputDecoration(
                  labelText: 'Write your thoughts...',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}