import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/press_feedback.dart';
import '../../../models/memory.dart';

class NotificationStep extends StatefulWidget {
  final void Function(NotificationPref pref) onNext;
  const NotificationStep({super.key, required this.onNext});

  @override
  State<NotificationStep> createState() => _NotificationStepState();
}

class _NotificationStepState extends State<NotificationStep>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeIn;
  NotificationPref _selected = NotificationPref.daily;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..forward();
    _fadeIn = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeIn,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.05),
          end: Offset.zero,
        ).animate(_fadeIn),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(RadiusTokens.xxl),
                ),
                child: Icon(Icons.notifications_none, color: AppColors.primary, size: 36),
              ),
              const SizedBox(height: 24),
              Text(
                'Stay Connected to Your Life',
                textAlign: TextAlign.center,
                style: AppTypography.headingMedium,
              ),
              const SizedBox(height: 12),
              Text(
                'Get daily moments that matter, delivered gently.',
                textAlign: TextAlign.center,
                style: AppTypography.bodyLarge.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 32),
              _OptionTile(
                title: 'Daily',
                subtitle: 'A memory every day',
                icon: Icons.wb_sunny_outlined,
                selected: _selected == NotificationPref.daily,
                onTap: () => setState(() => _selected = NotificationPref.daily),
              ),
              const SizedBox(height: 8),
              _OptionTile(
                title: 'Weekly',
                subtitle: 'A weekly highlight reel',
                icon: Icons.calendar_view_week_outlined,
                selected: _selected == NotificationPref.weekly,
                onTap: () => setState(() => _selected = NotificationPref.weekly),
              ),
              const SizedBox(height: 8),
              _OptionTile(
                title: 'Surprise Me',
                subtitle: 'Unexpected moments of nostalgia',
                icon: Icons.auto_awesome_outlined,
                selected: _selected == NotificationPref.none,
                onTap: () => setState(() => _selected = NotificationPref.none),
              ),
              const SizedBox(height: 24),
              _buildContinue(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContinue() {
    return PressScale(
      onTap: () => widget.onNext(_selected),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.primary, AppColors.primaryHover],
          ),
          borderRadius: BorderRadius.circular(RadiusTokens.md),
          boxShadow: AppShadows.button,
        ),
        child: Text(
          'Continue',
          style: AppTypography.labelLarge.copyWith(
            color: AppColors.textOnPrimary,
          ),
        ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _OptionTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(SpaceTokens.lg),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(RadiusTokens.md),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.glassBorder,
            width: selected ? 1.5 : 1,
          ),
          boxShadow: AppShadows.card,
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: selected ? AppColors.primaryLight : AppColors.bg,
                borderRadius: BorderRadius.circular(RadiusTokens.md),
              ),
              child: Icon(
                icon,
                color: selected ? AppColors.primary : AppColors.textTertiary,
                size: 22,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTypography.titleMedium),
                  Text(
                    subtitle,
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.textTertiary,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? AppColors.primary : Colors.transparent,
                border: Border.all(
                  color: selected ? AppColors.primary : AppColors.textTertiary,
                ),
              ),
              child: selected
                  ? const Icon(Icons.check, color: AppColors.textOnPrimary, size: 12)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
