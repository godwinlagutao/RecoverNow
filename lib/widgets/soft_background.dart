import 'package:material_ui/material_ui.dart';

class SoftBackground extends StatelessWidget {
  final Widget child;
  const SoftBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryAlpha = isDark ? 0.10 : 0.18;
    final tertiaryAlpha = isDark ? 0.08 : 0.15;

    return Stack(
      children: [
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(-1, -1.2),
                radius: 1.6,
                colors: [
                  const Color(0xFF36ABA2).withValues(alpha: primaryAlpha),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(1.2, -0.8),
                radius: 1.4,
                colors: [
                  const Color(0xFFF2D332).withValues(alpha: tertiaryAlpha),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        child,
      ],
    );
  }
}