import 'package:material_ui/material_ui.dart';
import '../data/header_messages.dart';
import '../models/journal_entry.dart';
import '../models/mood.dart';
import '../services/journal_storage.dart';
import '../widgets/fade_slide_in.dart';
import '../widgets/mood_donut_chart.dart';
import '../widgets/soft_background.dart';
import 'journal_edit_screen.dart';
import 'journal_view_screen.dart';
import 'mood_picker_screen.dart';

class JournalListScreen extends StatefulWidget {
  const JournalListScreen({super.key});

  @override
  State<JournalListScreen> createState() => _JournalListScreenState();
}

class _JournalListScreenState extends State<JournalListScreen> {
  final _storage = JournalStorage();
  List<JournalEntry> _entries = [];
  bool _loading = true;
  HeaderMessage _header = randomHeaderMessage();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final entries = await _storage.loadEntries();
    entries.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    setState(() {
      _entries = entries;
      _loading = false;
    });
  }

  void _shuffleHeader() {
    setState(() {
      _header = randomHeaderMessage();
    });
  }

  Future<void> _openEditor([JournalEntry? entry]) async {
    final result = await Navigator.push<JournalEntry>(
      context,
      MaterialPageRoute(
        builder: (_) => entry != null
            ? JournalEditScreen(existing: entry)
            : const MoodPickerScreen(),
      ),
    );
    if (result == null) return;

    final updated = List<JournalEntry>.from(_entries);
    final index = updated.indexWhere((e) => e.id == result.id);
    if (index >= 0) {
      updated[index] = result;
    } else {
      updated.add(result);
    }
    await _storage.saveEntries(updated);
    _load();
  }

  Future<void> _openViewer(JournalEntry entry) async {
    final result = await Navigator.push<JournalEntry>(
      context,
      MaterialPageRoute(
        builder: (_) => JournalViewScreen(entry: entry),
      ),
    );
    if (result == null) return;

    final updated = List<JournalEntry>.from(_entries);
    final index = updated.indexWhere((e) => e.id == result.id);
    if (index >= 0) {
      updated[index] = result;
      await _storage.saveEntries(updated);
      _load();
    }
  }

  Future<void> _delete(JournalEntry entry) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete entry?'),
        content: const Text('This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    final updated = _entries.where((e) => e.id != entry.id).toList();
    await _storage.saveEntries(updated);
    _load();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SoftBackground(
        child: SafeArea(
          child: _loading
              ? const Center(child: CircularProgressIndicator())
              : CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FadeSlideIn(
                              child: InkWell(
                                onTap: _shuffleHeader,
                                borderRadius: BorderRadius.circular(12),
                                child: Row(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            _header.title,
                                            style: Theme.of(context)
                                                .textTheme
                                                .headlineSmall
                                                ?.copyWith(
                                                  fontWeight:
                                                      FontWeight.w700,
                                                ),
                                          ),
                                          const SizedBox(height: 6),
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  _header.subtitle,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium
                                                      ?.copyWith(
                                                        color: scheme
                                                            .onSurface
                                                            .withValues(
                                                              alpha: 0.65,
                                                            ),
                                                      ),
                                                ),
                                              ),
                                              Icon(
                                                Icons.refresh,
                                                size: 14,
                                                color: scheme.onSurface
                                                    .withValues(alpha: 0.4),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    IconButton.filledTonal(
                                      onPressed: () => _openEditor(),
                                      icon: const Icon(Icons.add),
                                      tooltip: 'New entry',
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            FadeSlideIn(
                              delay: const Duration(milliseconds: 100),
                              child: _StreakCard(entries: _entries),
                            ),
                            const SizedBox(height: 16),
                            FadeSlideIn(
                              delay: const Duration(milliseconds: 150),
                              child: MoodDonutChart(entries: _entries),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (_entries.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: FadeSlideIn(
                          delay: const Duration(milliseconds: 250),
                          child: _EmptyState(onAdd: () => _openEditor()),
                        ),
                      )
                    else
                      SliverList.builder(
                        itemCount: _entries.length,
                        itemBuilder: (context, i) {
                          final e = _entries[i];
                          final mood = moodByKey(e.mood);
                          final delay = Duration(
                            milliseconds: 200 + 60 * i.clamp(0, 6),
                          );
                          return FadeSlideIn(
                            delay: delay,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 4,
                              ),
                              child: Card(
                                child: ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor:
                                        mood.color.withValues(alpha: 0.15),
                                    child: Icon(
                                      mood.icon,
                                      color: mood.color,
                                      size: 20,
                                    ),
                                  ),
                                  title: Text(
                                    e.title.isEmpty
                                        ? '(Untitled)'
                                        : e.title,
                                  ),
                                  subtitle: Text(
                                    e.body.length > 60
                                        ? '${e.body.substring(0, 60)}…'
                                        : e.body,
                                  ),
                                  trailing: IconButton(
                                    icon: const Icon(Icons.delete_outline),
                                    onPressed: () => _delete(e),
                                  ),
                                  onTap: () => _openViewer(e),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    const SliverToBoxAdapter(child: SizedBox(height: 96)),
                  ],
                ),
        ),
      ),
    );
  }
}

class _StreakCard extends StatelessWidget {
  final List<JournalEntry> entries;
  const _StreakCard({required this.entries});

  int _streak() {
    if (entries.isEmpty) return 0;
    final days = entries
        .map((e) =>
            DateTime(e.createdAt.year, e.createdAt.month, e.createdAt.day))
        .toSet()
        .toList()
      ..sort((a, b) => b.compareTo(a));

    int streak = 0;
    var cursor = DateTime.now();
    cursor = DateTime(cursor.year, cursor.month, cursor.day);

    for (final d in days) {
      if (d == cursor) {
        streak++;
        cursor = cursor.subtract(const Duration(days: 1));
      } else if (d == cursor.subtract(const Duration(days: 1))) {
        streak++;
        cursor = d.subtract(const Duration(days: 1));
      } else {
        break;
      }
    }
    return streak;
  }

  @override
  Widget build(BuildContext context) {
    final s = _streak();
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.local_fire_department,
            color: Color(0xFFF2D332),
            size: 28,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s == 0
                      ? 'Start your streak'
                      : '$s day${s == 1 ? '' : 's'} in a row',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                Text(
                  s == 0
                      ? 'Write an entry today to begin'
                      : 'Keep showing up for yourself',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onAdd;
  const _EmptyState({required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.auto_stories_outlined,
            size: 64,
            color: Theme.of(context)
                .colorScheme
                .primary
                .withValues(alpha: 0.5),
          ),
          const SizedBox(height: 16),
          Text(
            'No entries yet',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Tap below to write your first entry.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: onAdd,
            icon: const Icon(Icons.add),
            label: const Text('New entry'),
          ),
        ],
      ),
    );
  }
}