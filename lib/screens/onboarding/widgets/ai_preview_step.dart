import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/press_feedback.dart';

class _PreviewCard {
  final IconData icon;
  final String title;
  final String desc;
  final Color startColor;
  final Color endColor;

  const _PreviewCard({
    required this.icon,
    required this.title,
    required this.desc,
    required this.startColor,
    required this.endColor,
  });
}

class AIPreviewStep extends StatefulWidget {
  final VoidCallback onNext;
  const AIPreviewStep({super.key, required this.onNext});

  @override
  State<AIPreviewStep> createState() => _AIPreviewStepState();
}

class _AIPreviewStepState extends State<AIPreviewStep>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<double>> _cardAnims;

  final _cards = const [
    _PreviewCard(
      icon: Icons.flight_takeoff,
      title: 'Your Best Trips',
      desc: 'See every journey mapped across time and place.',
      startColor: AppColors.primary,
      endColor: AppColors.primaryHover,
    ),
    _PreviewCard(
      icon: Icons.people,
      title: 'Your Favorite People',
      desc: 'Discover faces that appear most in your life.',
      startColor: AppColors.secondary,
      endColor: Color(0xFFB86540),
    ),
    _PreviewCard(
      icon: Icons.auto_stories,
      title: 'Your Life Story',
      desc: 'A living timeline of your most meaningful moments.',
      startColor: AppColors.accentGold,
      endColor: Color(0xFFB8944E),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    )..forward();
    _cardAnims = List.generate(3, (i) {
      return CurvedAnimation(
        parent: _controller,
        curve: Interval(0.1 + i * 0.2, 0.5 + i * 0.2, curve: Curves.easeOutCubic),
      );
    });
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
          Text(
            'What We\'ll Discover',
            textAlign: TextAlign.center,
            style: AppTypography.headingMedium,
          ),
          const SizedBox(height: 12),
          Text(
            'Our AI finds the patterns that tell your story.',
            textAlign: TextAlign.center,
            style: AppTypography.bodyLarge.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 32),
          ...List.generate(3, (i) => _buildCard(i)),
          const SizedBox(height: 24),
          _buildContinue(),
        ],
      ),
    );
  }

  Widget _buildCard(int i) {
    final card = _cards[i];
    return FadeTransition(
      opacity: _cardAnims[i],
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.05),
          end: Offset.zero,
        ).animate(_cardAnims[i]),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Container(
            padding: const EdgeInsets.all(SpaceTokens.lg),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(RadiusTokens.md),
              boxShadow: AppShadows.card,
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [card.startColor, card.endColor],
                    ),
                    borderRadius: BorderRadius.circular(RadiusTokens.md),
                  ),
                  child: Icon(card.icon, color: Colors.white, size: 22),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(card.title, style: AppTypography.titleMedium),
                      Text(
                        card.desc,
                        style: AppTypography.bodySmall.copyWith(
                          color: AppColors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContinue() {
    return PressScale(
      onTap: widget.onNext,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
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
              'Start My Journey',
              style: AppTypography.labelLarge.copyWith(
                color: AppColors.textOnPrimary,
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.chevron_right, color: AppColors.textOnPrimary, size: 20),
          ],
        ),
      ),
    );
  }
}
