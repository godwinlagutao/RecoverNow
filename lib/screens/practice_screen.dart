import 'package:material_ui/material_ui.dart';
import '../widgets/fade_slide_in.dart';
import '../widgets/soft_background.dart';
import 'breathing_screen.dart';
import 'checkin_screen.dart';
import 'grounding_screen.dart';
import 'urge_log_screen.dart';

class PracticeScreen extends StatelessWidget {
  const PracticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final cards = [
      _PracticeCard(
        title: 'Breathing',
        subtitle: 'Calm your nervous system',
        icon: Icons.air,
        color: const Color(0xFF36ABA2),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const BreathingScreen()),
        ),
      ),
      _PracticeCard(
        title: 'Grounding',
        subtitle: 'Come back to the present',
        icon: Icons.spa_outlined,
        color: const Color(0xFF5B8DB8),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const GroundingScreen()),
        ),
      ),
      _PracticeCard(
        title: 'Daily check-in',
        subtitle: 'One sentence is enough',
        icon: Icons.check_circle_outline,
        color: const Color(0xFFF07F35),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CheckInScreen()),
        ),
      ),
      _PracticeCard(
        title: 'Urge log',
        subtitle: 'Track urges without writing',
        icon: Icons.bolt_outlined,
        color: const Color(0xFF8E7AB5),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const UrgeLogScreen()),
        ),
      ),
    ];

    return Scaffold(
      body: SoftBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 40, 20, 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FadeSlideIn(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Practice',
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Small tools for hard moments.',
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(
                              color: scheme.onSurface
                                  .withValues(alpha: 0.6),
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    for (var i = 0; i < cards.length; i++)
                      FadeSlideIn(
                        delay: Duration(milliseconds: 80 * i),
                        child: cards[i],
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PracticeCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _PracticeCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surfaceContainerLowest.withValues(alpha: 0.55),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: color.withValues(alpha: 0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const Spacer(),
              Text(
                title,
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: scheme.onSurface.withValues(alpha: 0.6),
                    ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}