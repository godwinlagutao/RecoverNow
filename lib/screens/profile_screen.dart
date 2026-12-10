import 'package:material_ui/material_ui.dart';
import '../models/user_profile.dart';
import '../services/profile_storage.dart';
import '../widgets/fade_slide_in.dart';
import '../widgets/soft_background.dart';

class ProfileScreen extends StatefulWidget {
  final UserProfile? existing;
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  const ProfileScreen({
    super.key,
    this.existing,
    required this.themeMode,
    required this.onThemeModeChanged,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _intentionController;
  late String _selectedEmoji;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.existing?.name ?? '');
    _intentionController =
        TextEditingController(text: widget.existing?.intention ?? '');
    _selectedEmoji = widget.existing?.animalEmoji ?? '🦊';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _intentionController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final profile = UserProfile(
      name: _nameController.text.trim(),
      animalEmoji: _selectedEmoji,
      intention: _intentionController.text.trim(),
      memberSince: widget.existing?.memberSince ?? DateTime.now(),
    );
    await ProfileStorage().save(profile);
    if (!mounted) return;
    Navigator.pop(context, profile);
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
                    FilledButton(
                      onPressed: _save,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                      ),
                      child: const Text('Save'),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      FadeSlideIn(
                        child: Container(
                          width: 96,
                          height: 96,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: scheme.primary.withValues(alpha: 0.15),
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            _selectedEmoji,
                            style: const TextStyle(fontSize: 44),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      FadeSlideIn(
                        delay: const Duration(milliseconds: 60),
                        child: Text(
                          'Pick your companion',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      const SizedBox(height: 12),
                      FadeSlideIn(
                        delay: const Duration(milliseconds: 80),
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          alignment: WrapAlignment.center,
                          children: [
                            for (final animal in UserProfile.animals)
                              GestureDetector(
                                onTap: () =>
                                    setState(() => _selectedEmoji = animal),
                                child: AnimatedContainer(
                                  duration:
                                      const Duration(milliseconds: 180),
                                  width: 48,
                                  height: 48,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: _selectedEmoji == animal
                                        ? scheme.primary
                                            .withValues(alpha: 0.18)
                                        : Colors.transparent,
                                    borderRadius:
                                        BorderRadius.circular(12),
                                    border: Border.all(
                                      color: _selectedEmoji == animal
                                          ? scheme.primary
                                          : scheme.onSurface
                                              .withValues(alpha: 0.12),
                                    ),
                                  ),
                                  child: Text(
                                    animal,
                                    style: const TextStyle(fontSize: 24),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                      FadeSlideIn(
                        delay: const Duration(milliseconds: 120),
                        child: TextField(
                          controller: _nameController,
                          textAlign: TextAlign.center,
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(fontWeight: FontWeight.w700),
                          decoration: InputDecoration(
                            hintText: 'Your name',
                            hintStyle: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: scheme.onSurface
                                      .withValues(alpha: 0.3),
                                ),
                            border: InputBorder.none,
                          ),
                          textCapitalization: TextCapitalization.words,
                        ),
                      ),
                      const SizedBox(height: 24),
                      FadeSlideIn(
                        delay: const Duration(milliseconds: 160),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Your intention',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontSize: 14),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: _intentionController,
                              maxLines: 3,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(height: 1.5),
                              decoration: InputDecoration(
                                hintText: 'Why are you here? Optional.',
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
                                  borderRadius:
                                      BorderRadius.circular(14),
                                  borderSide: BorderSide(
                                    color: scheme.onSurface
                                        .withValues(alpha: 0.1),
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.circular(14),
                                  borderSide: BorderSide(
                                    color: scheme.onSurface
                                        .withValues(alpha: 0.1),
                                  ),
                                ),
                              ),
                              textCapitalization:
                                  TextCapitalization.sentences,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                      FadeSlideIn(
                        delay: const Duration(milliseconds: 180),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Appearance',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontSize: 14),
                            ),
                            const SizedBox(height: 8),
                            SegmentedButton<ThemeMode>(
                              segments: const [
                                ButtonSegment(
                                  value: ThemeMode.light,
                                  icon: Icon(Icons.light_mode_outlined),
                                  label: Text('Light'),
                                ),
                                ButtonSegment(
                                  value: ThemeMode.dark,
                                  icon: Icon(Icons.dark_mode_outlined),
                                  label: Text('Dark'),
                                ),
                                ButtonSegment(
                                  value: ThemeMode.system,
                                  icon: Icon(
                                    Icons.brightness_auto_outlined,
                                  ),
                                  label: Text('Auto'),
                                ),
                              ],
                              selected: {widget.themeMode},
                              onSelectionChanged: (set) {
                                widget.onThemeModeChanged(set.first);
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                      FadeSlideIn(
                        delay: const Duration(milliseconds: 200),
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: scheme.primary.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.lock_outline,
                                size: 18,
                                color: scheme.primary,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  'Everything stays on your device.',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        color: scheme.onSurface
                                            .withValues(alpha: 0.65),
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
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