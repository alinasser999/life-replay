import 'dart:math';
import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/press_feedback.dart';

class WelcomeStep extends StatefulWidget {
  final VoidCallback onNext;
  const WelcomeStep({super.key, required this.onNext});

  @override
  State<WelcomeStep> createState() => _WelcomeStepState();
}

class _WelcomeStepState extends State<WelcomeStep>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _logoAnim;
  late Animation<double> _titleAnim;
  late Animation<double> _subtitleAnim;
  late Animation<double> _ctaAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1600),
      vsync: this,
    )..forward();
    _logoAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0, 0.3, curve: Curves.easeOutBack),
    );
    _titleAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.25, 0.55, curve: Curves.easeOutCubic),
    );
    _subtitleAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.4, 0.7, curve: Curves.easeOutCubic),
    );
    _ctaAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.6, 0.9, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FadeTransition(
            opacity: _logoAnim,
            child: ScaleTransition(
              scale: _logoAnim,
              child: const _Logo(),
            ),
          ),
          const SizedBox(height: 32),
          FadeTransition(
            opacity: _titleAnim,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.08),
                end: Offset.zero,
              ).animate(_titleAnim),
              child: Text(
                'Welcome to Your Life',
                textAlign: TextAlign.center,
                style: AppTypography.headingLarge,
              ),
            ),
          ),
          const SizedBox(height: 16),
          FadeTransition(
            opacity: _subtitleAnim,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.08),
                end: Offset.zero,
              ).animate(_subtitleAnim),
              child: Text(
                'We\'ll transform your memories into a living story — discovering patterns, people, and moments that shaped you.',
                textAlign: TextAlign.center,
                style: AppTypography.bodyLarge.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
          FadeTransition(
            opacity: _ctaAnim,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.08),
                end: Offset.zero,
              ).animate(_ctaAnim),
              child: PressScale(
                onTap: widget.onNext,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primary, AppColors.primaryHover],
                    ),
                    borderRadius: BorderRadius.circular(RadiusTokens.md),
                    boxShadow: AppShadows.button,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Get Started',
                        style: AppTypography.labelLarge.copyWith(
                          color: AppColors.textOnPrimary,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(Icons.chevron_right, color: AppColors.textOnPrimary, size: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 128,
      height: 128,
      child: CustomPaint(
        painter: _LogoPainter(),
      ),
    );
  }
}

class _LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final rng = Random(42);

    for (int i = 0; i < 16; i++) {
      final angle = rng.nextDouble() * 2 * pi;
      final dist = 20 + rng.nextDouble() * 36;
      final x = center.dx + cos(angle) * dist;
      final y = center.dy + sin(angle) * dist;
      final radius = 2 + rng.nextDouble() * 3;
      final hue = rng.nextDouble();
      final color = Color.lerp(
        const Color(0xFF2D7D7A),
        const Color(0xFFC9A96E),
        hue,
      )!;
      canvas.drawCircle(
        Offset(x, y),
        radius,
        Paint()..color = color.withValues(alpha: 0.5 + hue * 0.4),
      );
    }

    final glow = Paint()
      ..color = const Color(0xFF2D7D7A).withValues(alpha: 0.1)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 24);
    canvas.drawCircle(center, size.width / 2.5, glow);

    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = const Color(0xFF2D7D7A).withValues(alpha: 0.3);
    canvas.drawCircle(center, size.width / 3.5, ring);

    canvas.drawCircle(center, 4, Paint()..color = const Color(0xFF2D7D7A));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
