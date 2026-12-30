import 'package:material_ui/material_ui.dart';
import '../models/journal_entry.dart';
import '../models/mood.dart';
import '../services/journal_storage.dart';
import '../widgets/fade_slide_in.dart';
import '../widgets/soft_background.dart';

class CheckInScreen extends StatefulWidget {
  const CheckInScreen({super.key});

  @override
  State<CheckInScreen> createState() => _CheckInScreenState();
}

class _CheckInScreenState extends State<CheckInScreen> {
  String? _mood;
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_mood == null) return;
    final now = DateTime.now();
    final entry = JournalEntry(
      id: now.millisecondsSinceEpoch.toString(),
      title: 'Daily check-in',
      body: _controller.text.trim(),
      mood: _mood!,
      createdAt: now,
      updatedAt: now,
    );
    final storage = JournalStorage();
    final entries = await storage.loadEntries();
    entries.add(entry);
    await storage.saveEntries(entries);
    if (!mounted) return;
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Check-in saved')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SoftBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Spacer(),
                    Text(
                      'Daily check-in',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const Spacer(),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FadeSlideIn(
                        child: Text(
                          'How are you feeling?',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      const SizedBox(height: 12),
                      FadeSlideIn(
                        delay: const Duration(milliseconds: 80),
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: moods.map((m) {
                            final selected = _mood == m.key;
                            return GestureDetector(
                              onTap: () =>
                                  setState(() => _mood = m.key),
                              child: AnimatedContainer(
                                duration:
                                    const Duration(milliseconds: 180),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: selected
                                      ? m.color.withValues(alpha: 0.25)
                                      : m.color
                                          .withValues(alpha: 0.1),
                                  borderRadius:
                                      BorderRadius.circular(20),
                                  border: Border.all(
                                    color: selected
                                        ? m.color
                                        : m.color.withValues(alpha: 0.3),
                                    width: selected ? 1.5 : 1,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(m.icon,
                                        size: 16, color: m.color),
                                    const SizedBox(width: 6),
                                    Text(
                                      m.label,
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: selected
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                        color: m.color,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                      const SizedBox(height: 24),
                      FadeSlideIn(
                        delay: const Duration(milliseconds: 160),
                        child: TextField(
                          controller: _controller,
                          maxLines: 3,
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(height: 1.5),
                          decoration: InputDecoration(
                            hintText: 'One sentence is enough.',
                            hintStyle: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(
                                  color: scheme.onSurface
                                      .withValues(alpha: 0.3),
                                  fontStyle: FontStyle.italic,
                                ),
                            filled: true,
                            fillColor: scheme.surfaceContainerLowest
                                .withValues(alpha: 0.6),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide(
                                color: scheme.onSurface
                                    .withValues(alpha: 0.1),
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide(
                                color: scheme.onSurface
                                    .withValues(alpha: 0.1),
                              ),
                            ),
                          ),
                          textCapitalization:
                              TextCapitalization.sentences,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _mood == null ? null : _save,
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text('Save check-in'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}