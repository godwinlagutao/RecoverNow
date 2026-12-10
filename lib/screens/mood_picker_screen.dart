import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../models/journal_entry.dart';
import '../models/mood.dart';
import '../widgets/soft_background.dart';
import 'journal_edit_screen.dart';

class MoodPickerScreen extends StatefulWidget {
  const MoodPickerScreen({super.key});

  @override
  State<MoodPickerScreen> createState() => _MoodPickerScreenState();
}

class _MoodPickerScreenState extends State<MoodPickerScreen> {
  // Which mood is currently at the selector position
  int _selectedIndex = 0;
  // Current rotation of the wheel in radians
  double _rotation = 0;
  // Rotation at the start of a drag
  double _startRotation = 0;
  // Angle of the finger at the start of a drag
  double _startFingerAngle = 0;

  static const _selectorAngle = -math.pi / 2; // top of the circle

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SoftBackground(
        child: SafeArea(
          child: Column(
            children: [
              // Top bar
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
                      'How are you feeling?',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const Spacer(),
                    const SizedBox(width: 48),
                  ],
                ),
              ),

              const Spacer(flex: 2),

              // Wheel + selector indicator
              Expanded(
                flex: 6,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final size = math.min(
                      constraints.maxWidth,
                      constraints.maxHeight,
                    );
                    final radius = size / 2 - 40;

                    return Center(
                      child: SizedBox(
                        width: size,
                        height: size,
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onPanStart: (details) {
                            _startRotation = _rotation;
                            _startFingerAngle = _angleOf(
                              details.localPosition,
                              size,
                            );
                          },
                          onPanUpdate: (details) {
                            final currentAngle = _angleOf(
                              details.localPosition,
                              size,
                            );
                            setState(() {
                              _rotation = _startRotation +
                                  (currentAngle - _startFingerAngle);
                            });
                          },
                          onPanEnd: (_) => _updateSelection(),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Circular track
                              CustomPaint(
                                size: Size(size, size),
                                painter: _WheelTrackPainter(
                                  color: scheme.primary
                                      .withValues(alpha: 0.12),
                                ),
                              ),
                              // Mood items around the circle
                              for (var i = 0; i < moods.length; i++)
                                _buildMoodItem(
                                  context,
                                  i,
                                  size,
                                  radius,
                                ),
                              // Selector indicator (a small triangle at top)
                              Positioned(
                                top: 0,
                                child: Icon(
                                  Icons.arrow_drop_down,
                                  size: 32,
                                  color: scheme.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Selected mood display
              Expanded(
                flex: 3,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _SelectedMoodDisplay(mood: moods[_selectedIndex]),
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: _openEditor,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 48,
                          vertical: 16,
                        ),
                      ),
                      child: const Text('Begin'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMoodItem(
    BuildContext context,
    int index,
    double size,
    double radius,
  ) {
    // Base angle for this mood, plus the current rotation
    final baseAngle =
        (2 * math.pi * index) / moods.length + _rotation;
    final x = size / 2 + math.cos(baseAngle) * radius;
    final y = size / 2 + math.sin(baseAngle) * radius;

    final mood = moods[index];
    // Highlight the mood nearest the selector
    final isSelected = _closestToSelector(index);

    return Positioned(
      left: x - 28,
      top: y - 28,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 56,
        height: 56,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected
              ? mood.color.withValues(alpha: 0.25)
              : mood.color.withValues(alpha: 0.08),
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected
                ? mood.color
                : mood.color.withValues(alpha: 0.2),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Icon(
          mood.icon,
          size: isSelected ? 28 : 22,
          color: mood.color,
        ),
      ),
    );
  }

  /// Returns true if the mood at [index] is the one currently at the
  /// selector position (top of the wheel).
  bool _closestToSelector(int index) {
    return index == _selectedIndex;
  }

  /// Computes the angle of a point relative to the center of the wheel.
  double _angleOf(Offset localPosition, double size) {
    final center = Offset(size / 2, size / 2);
    final delta = localPosition - center;
    return math.atan2(delta.dy, delta.dx);
  }

  /// Updates `_selectedIndex` when the wheel settles after a drag.
  /// Called from the GestureDetector's onPanEnd.
  void _updateSelection() {
    // Find the mood whose current angle is closest to the selector angle
    double bestDiff = double.infinity;
    int bestIndex = 0;

    for (var i = 0; i < moods.length; i++) {
      final baseAngle =
          (2 * math.pi * i) / moods.length + _rotation;
      // Normalize the difference to [-pi, pi]
      var diff = (baseAngle - _selectorAngle) % (2 * math.pi);
      if (diff > math.pi) diff -= 2 * math.pi;
      if (diff < -math.pi) diff += 2 * math.pi;
      final absDiff = diff.abs();
      if (absDiff < bestDiff) {
        bestDiff = absDiff;
        bestIndex = i;
      }
    }

    setState(() {
      _selectedIndex = bestIndex;
      // Snap the wheel so the selected mood is exactly at the selector
      final targetAngle =
          (2 * math.pi * bestIndex) / moods.length;
      _rotation = _selectorAngle - targetAngle;
    });
  }

  Future<void> _openEditor() async {
    final navigator = Navigator.of(context);
    final result = await navigator.push<JournalEntry>(
      MaterialPageRoute(
        builder: (_) => JournalEditScreen(mood: moods[_selectedIndex].key),
      ),
    );
    if (!mounted) return;
    navigator.pop(result);
  }
}

class _WheelTrackPainter extends CustomPainter {
  final Color color;
  _WheelTrackPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 40;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(covariant _WheelTrackPainter old) =>
      old.color != color;
}

class _SelectedMoodDisplay extends StatelessWidget {
  final Mood mood;
  const _SelectedMoodDisplay({required this.mood});

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      child: Column(
        key: ValueKey(mood.key),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(mood.icon, size: 32, color: mood.color),
              const SizedBox(width: 12),
              Text(
                mood.label,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ],
      ),
    );
  }
}