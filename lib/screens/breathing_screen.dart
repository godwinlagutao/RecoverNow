import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../widgets/soft_background.dart';

class BreathingScreen extends StatefulWidget {
  const BreathingScreen({super.key});

  @override
  State<BreathingScreen> createState() => _BreathingScreenState();
}

class _BreathingScreenState extends State<BreathingScreen>
    with SingleTickerProviderStateMixin {
  final _patterns = <String, List<_Phase>>{
    'Box': const [
      _Phase('Breathe in', 4, true),
      _Phase('Hold', 4, false),
      _Phase('Breathe out', 4, false),
      _Phase('Hold', 4, false),
    ],
    '4-7-8': const [
      _Phase('Breathe in', 4, true),
      _Phase('Hold', 7, false),
      _Phase('Breathe out', 8, false),
    ],
    'Simple': const [
      _Phase('Breathe in', 4, true),
      _Phase('Breathe out', 4, false),
    ],
  };

  String _pattern = 'Box';
  int _phaseIndex = 0;
  late final AnimationController _controller;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );
    _start();
  }

  void _start() {
    _phaseIndex = 0;
    _run();
  }

  void _run() {
    final phases = _patterns[_pattern]!;
    final phase = phases[_phaseIndex];
    _controller.duration = Duration(seconds: phase.seconds);
    if (phase.grow) {
      _controller.forward(from: 0);
    } else {
      _controller.reverse(from: 1);
    }
    _timer?.cancel();
    _timer = Timer(Duration(seconds: phase.seconds), () {
      if (!mounted) return;
      setState(() {
        _phaseIndex = (_phaseIndex + 1) % phases.length;
      });
      _run();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final phases = _patterns[_pattern]!;
    final phase = phases[_phaseIndex];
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
                      'Breathing',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const Spacer(),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SegmentedButton<String>(
                  segments: _patterns.keys
                      .map((k) => ButtonSegment(
                            value: k,
                            label: Text(k),
                          ))
                      .toList(),
                  selected: {_pattern},
                  onSelectionChanged: (s) {
                    setState(() {
                      _pattern = s.first;
                    });
                    _timer?.cancel();
                    _start();
                  },
                ),
              ),
              Expanded(
                child: Center(
                  child: ScaleTransition(
                    scale: Tween<double>(begin: 0.6, end: 1.0).animate(
                      CurvedAnimation(
                        parent: _controller,
                        curve: Curves.easeInOut,
                      ),
                    ),
                    child: Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: scheme.primary.withValues(alpha: 0.15),
                        border: Border.all(
                          color: scheme.primary.withValues(alpha: 0.4),
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 64),
                child: Text(
                  phase.label,
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Phase {
  final String label;
  final int seconds;
  final bool grow;
  const _Phase(this.label, this.seconds, this.grow);
}