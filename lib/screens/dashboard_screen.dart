import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../data/prompts.dart';
import '../models/journal_entry.dart';
import '../models/user_profile.dart';
import '../services/profile_storage.dart';
import '../widgets/fade_slide_in.dart';
import '../widgets/soft_background.dart';
import 'journal_edit_screen.dart';
import 'mood_picker_screen.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  final ValueChanged<ThemeMode> onThemeModeChanged;
  final ThemeMode themeMode;

  const DashboardScreen({
    super.key,
    required this.onThemeModeChanged,
    required this.themeMode,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  UserProfile? _profile;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final p = await ProfileStorage().load();
    if (!mounted) return;
    setState(() {
      _profile = p;
      _loaded = true;
    });
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    final base = hour < 12
        ? 'Good morning'
        : hour < 17
            ? 'Good afternoon'
            : 'Good evening';
    final name = _profile?.name;
    if (name == null || name.isEmpty) return base;
    return '$base, $name';
  }

  String _formatToday() {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    const weekdays = [
      'Monday', 'Tuesday', 'Wednesday', 'Thursday',
      'Friday', 'Saturday', 'Sunday',
    ];
    final now = DateTime.now();
    return '${weekdays[now.weekday - 1]}, '
        '${months[now.month - 1]} ${now.day}';
  }

  Future<void> _openProfile() async {
    final result = await Navigator.push<UserProfile>(
      context,
      MaterialPageRoute(
        builder: (_) => ProfileScreen(
          existing: _profile,
          themeMode: widget.themeMode,
          onThemeModeChanged: widget.onThemeModeChanged,
        ),
      ),
    );
    if (result != null) {
      setState(() => _profile = result);
    }
  }

  Future<void> _beginJournal() async {
    final result = await Navigator.push<JournalEntry>(
      context,
      MaterialPageRoute(builder: (_) => const MoodPickerScreen()),
    );
    if (result != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Entry saved')),
      );
    }
  }

  Future<void> _openPrompt(Prompt prompt) async {
    final result = await Navigator.push<JournalEntry>(
      context,
      MaterialPageRoute(
        builder: (_) => JournalEditScreen(
          mood: 'calm',
          initialTitle: prompt.text,
        ),
      ),
    );
    if (result != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Entry saved')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final prompts = dailyPrompts(count: 12);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SoftBackground(
        child: SafeArea(
          child: _loaded
              ? SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                    // Top row: date on the left, avatar on the right
                    FadeSlideIn(
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              _formatToday(),
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: scheme.onSurface.withValues(alpha: 0.55),
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ),
                          GestureDetector(
                            onTap: _openProfile,
                            child: Container(
                              width: 52,
                              height: 52,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: scheme.primary.withValues(alpha: 0.15),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: scheme.primary.withValues(alpha: 0.3),
                                ),
                              ),
                              child: Text(
                                _profile?.animalEmoji ?? '🦊',
                                style: const TextStyle(fontSize: 26),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Greeting card (illustration + greeting + subtitle, no avatar now)
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 60),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color:Theme.of(context).colorScheme.surfaceContainerLowest.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: scheme.primary.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _greeting(),
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _profile == null || _profile!.name.isEmpty
                                  ? 'Tap your companion on the top right to personalize'
                                  : 'Take a moment for yourself',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: scheme.onSurface.withValues(alpha: 0.55),
                                  ),
                            ),
                            const SizedBox(height: 16),
                            Center(
                              child: SvgPicture.asset(
                                'assets/illustrations/greeting.svg',
                                height: 120,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Check-in card
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 120),
                      child: _CheckInCard(
                        onBegin: _beginJournal,
                      ),
                    ),
                    
                      
                      const SizedBox(height: 28),
                      FadeSlideIn(
                        delay: const Duration(milliseconds: 160),
                        child: Text(
                          'Today\'s prompts',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 150,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: prompts.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(width: 12),
                          itemBuilder: (context, i) {
                            final p = prompts[i];
                            return FadeSlideIn(
                              delay: Duration(
                                milliseconds: 180 + 40 * i,
                              ),
                              child: _PromptCard(
                                prompt: p,
                                onTap: () => _openPrompt(p),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 28),
                      FadeSlideIn(
                        delay: const Duration(milliseconds: 280),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color:
                                scheme.primary.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.shield_outlined,
                                color: scheme.primary,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'If an urge hits, the SOS button below is always one tap away.',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        color: scheme.onSurface
                                            .withValues(alpha: 0.7),
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              : const Center(child: CircularProgressIndicator()),
        ),
      ),
    );
  }
}

class _CheckInCard extends StatelessWidget {
  final VoidCallback onBegin;
  const _CheckInCard({required this.onBegin});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: scheme.primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: scheme.primary.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: scheme.primary.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.spa, color: scheme.primary, size: 28),
          ),
          const SizedBox(height: 20),
          Text(
            'check in with yourself',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'How are you feeling today?',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurface.withValues(alpha: 0.7),
                ),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: onBegin,
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                horizontal: 32,
                vertical: 14,
              ),
            ),
            child: const Text('Begin'),
          ),
        ],
      ),
    );
  }
}

class _PromptCard extends StatelessWidget {
  final Prompt prompt;
  final VoidCallback onTap;
  const _PromptCard({required this.prompt, required this.onTap});

  (String, Color) get _meta {
    switch (prompt.type) {
      case PromptType.reflection:
        return ('Reflect', const Color(0xFF36ABA2));
      case PromptType.affirmation:
        return ('Reminder', const Color(0xFFF07F35));
      case PromptType.question:
        return ('Question', const Color(0xFF8E7AB5));
    }
  }

  @override
  Widget build(BuildContext context) {
    final (label, color) = _meta;
    return SizedBox(
      width: 220,
      child: Material(
        color: Theme.of(context).colorScheme.surfaceContainerLowest.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: color.withValues(alpha: 0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    label,
                    style:
                        Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: color,
                              fontWeight: FontWeight.w600,
                            ),
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: Text(
                    prompt.text,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(
                          fontWeight: FontWeight.w500,
                          height: 1.35,
                        ),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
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