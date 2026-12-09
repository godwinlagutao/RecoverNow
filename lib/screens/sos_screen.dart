import 'package:material_ui/material_ui.dart';
import 'dart:async';
import '../models/journal_entry.dart';
import '../models/mood.dart';
import '../services/journal_storage.dart';

class SosScreen extends StatefulWidget {
  const SosScreen({super.key});

  @override
  State<SosScreen> createState() => _SosScreenState();
}

class _SosScreenState extends State<SosScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _breathController;
  late final Animation<double> _breathAnimation;
  int _phaseIndex = 0;

  // 4-7-8 breathing: inhale 4s, hold 7s, exhale 8s
  static const _phases = [
    _BreathPhase(label: 'Breathe in', seconds: 4, targetScale: 1.0),
    _BreathPhase(label: 'Hold', seconds: 7, targetScale: 1.0),
    _BreathPhase(label: 'Breathe out', seconds: 8, targetScale: 0.6),
  ];

  Timer? _phaseTimer;

  @override
  void initState() {
    super.initState();
    _breathController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );
    _breathAnimation = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: _breathController, curve: Curves.easeInOut),
    );
    _startBreathing();
  }

  void _startBreathing() {
    _runPhase();
  }

  void _runPhase() {
    final phase = _phases[_phaseIndex];
    _breathController.duration = Duration(seconds: phase.seconds);
    if (phase.label == 'Breathe out') {
      _breathController.reverse();
    } else {
      _breathController.forward();
    }
    _phaseTimer?.cancel();
    _phaseTimer = Timer(Duration(seconds: phase.seconds), () {
      if (!mounted) return;
      setState(() {
        _phaseIndex = (_phaseIndex + 1) % _phases.length;
      });
      _runPhase();
    });
  }

  @override
  void dispose() {
    _phaseTimer?.cancel();
    _breathController.dispose();
    super.dispose();
  }

  Future<void> _logUrge() async {
    final now = DateTime.now();
    final entry = JournalEntry(
      id: now.millisecondsSinceEpoch.toString(),
      title: 'Urge logged',
      body: '',
      mood: 'urge',
      createdAt: now,
      updatedAt: now,
    );
    final storage = JournalStorage();
    final entries = await storage.loadEntries();
    entries.add(entry);
    await storage.saveEntries(entries);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Urge logged to your journal')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final phase = _phases[_phaseIndex];
    return Scaffold(
      appBar: AppBar(
        title: const Text('You are not alone'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Breathing animation
            SizedBox(
              height: 240,
              child: Center(
                child: ScaleTransition(
                  scale: _breathAnimation,
                  child: Container(
                    width: 160,
                    height: 160,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Theme.of(context)
                          .colorScheme
                          .primary
                          .withValues(alpha: 0.15),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              phase.label,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 32),

            // Grounding
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ground yourself',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Name 5 things you can see, 4 you can touch, '
                      '3 you can hear, 2 you can smell, and 1 you can taste.',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Quick actions
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.local_drink_outlined),
                    title: const Text('Drink a glass of water'),
                  ),
                  ListTile(
                    leading: const Icon(Icons.directions_walk),
                    title: const Text('Step outside for 2 minutes'),
                  ),
                  ListTile(
                    leading: const Icon(Icons.phone_outlined),
                    title: const Text('Call or text someone you trust'),
                  ),
                  ListTile(
                    leading: const Icon(Icons.fitness_center),
                    title: const Text('Do 10 pushups'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Log urge
            OutlinedButton.icon(
              onPressed: _logUrge,
              icon: const Icon(Icons.bolt),
              label: const Text('Log this urge'),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _BreathPhase {
  final String label;
  final int seconds;
  final double targetScale;
  const _BreathPhase({
    required this.label,
    required this.seconds,
    required this.targetScale,
  });
}