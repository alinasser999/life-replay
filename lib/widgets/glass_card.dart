import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'press_feedback.dart';

class NileCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;
  final VoidCallback? onTap;
  final bool elevated;
  final Color? color;

  const NileCard({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius = RadiusTokens.lg,
    this.onTap,
    this.elevated = false,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      padding: padding ?? const EdgeInsets.all(SpaceTokens.xl),
      decoration: BoxDecoration(
        color: color ?? AppColors.surface,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: elevated ? AppShadows.cardElevated : AppShadows.card,
      ),
      child: child,
    );

    if (onTap != null) {
      return PressScale(onTap: onTap, child: card);
    }
    return card;
  }
}

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;
  final VoidCallback? onTap;
  final bool showGlow;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius = RadiusTokens.xl,
    this.onTap,
    this.showGlow = false,
  });

  @override
  Widget build(BuildContext context) {
    final card = ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: padding ?? const EdgeInsets.all(SpaceTokens.xl),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            color: AppColors.glassBg,
            border: Border.all(color: AppColors.glassBorder),
            boxShadow: showGlow ? AppShadows.glowGold : AppShadows.card,
          ),
          child: child,
        ),
      ),
    );

    if (onTap != null) {
      return PressScale(onTap: onTap, child: card);
    }
    return card;
  }
}

class NileButton extends StatefulWidget {
  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final bool isSecondary;
  final bool isLoading;

  const NileButton({
    super.key,
    required this.label,
    this.onTap,
    this.icon,
    this.isSecondary = false,
    this.isLoading = false,
  });

  @override
  State<NileButton> createState() => _NileButtonState();
}

class _NileButtonState extends State<NileButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        final glow = widget.isSecondary ? 0.0 : _pulseController.value * 0.3;
        return PressScale(
          onTap: widget.isLoading ? null : widget.onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
            decoration: BoxDecoration(
              gradient: widget.isSecondary
                  ? null
                  : LinearGradient(
                      colors: [AppColors.primary, AppColors.primaryHover],
                    ),
              color: widget.isSecondary ? AppColors.surface : null,
              borderRadius: BorderRadius.circular(RadiusTokens.md),
              border: widget.isSecondary
                  ? Border.all(color: AppColors.glassBorder)
                  : null,
              boxShadow: [
                if (!widget.isSecondary)
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.2 + glow),
                    blurRadius: 12 + glow * 8,
                    offset: const Offset(0, 4),
                  ),
              ],
            ),
            child: widget.isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.textOnPrimary,
                    ),
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (widget.icon != null) ...[
                        Icon(
                          widget.icon,
                          color: widget.isSecondary
                              ? AppColors.primary
                              : AppColors.textOnPrimary,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                      ],
                      Text(
                        widget.label,
                        style: AppTypography.labelLarge.copyWith(
                          color: widget.isSecondary
                              ? AppColors.textPrimary
                              : AppColors.textOnPrimary,
                        ),
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }
}
