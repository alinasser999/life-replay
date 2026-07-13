import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ShimmerLoading extends StatefulWidget {
  final double width;
  final double height;
  final double borderRadius;

  const ShimmerLoading({
    super.key,
    this.width = double.infinity,
    required this.height,
    this.borderRadius = RadiusTokens.lg,
  });

  @override
  State<ShimmerLoading> createState() => _ShimmerLoadingState();
}

class _ShimmerLoadingState extends State<ShimmerLoading>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
    _animation = Tween<double>(begin: -1, end: 2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutSine),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: const [
                AppColors.shimmerBase,
                AppColors.shimmerHigh,
                AppColors.shimmerBase,
              ],
              stops: [
                _animation.value.clamp(0.0, 1.0),
                (_animation.value + 0.3).clamp(0.0, 1.0),
                (_animation.value + 0.6).clamp(0.0, 1.0),
              ],
            ),
          ),
        );
      },
    );
  }
}

class MemoryShimmer extends StatelessWidget {
  final bool isLarge;

  const MemoryShimmer({super.key, this.isLarge = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: SpaceTokens.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(RadiusTokens.lg),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShimmerLoading(
            height: isLarge ? 240 : 180,
            borderRadius: 0,
          ),
          Padding(
            padding: const EdgeInsets.all(SpaceTokens.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const ShimmerLoading(width: 160, height: 16, borderRadius: 4),
                    ShimmerLoading(width: 48, height: 20, borderRadius: RadiusTokens.pill),
                  ],
                ),
                const SizedBox(height: SpaceTokens.sm),
                const ShimmerLoading(width: double.infinity, height: 12, borderRadius: 4),
                const SizedBox(height: 4),
                const ShimmerLoading(width: 120, height: 12, borderRadius: 4),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class GridShimmer extends StatelessWidget {
  final int count;

  const GridShimmer({super.key, this.count = 6});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: SpaceTokens.md,
        crossAxisSpacing: SpaceTokens.md,
        childAspectRatio: 0.75,
      ),
      itemCount: count,
      itemBuilder: (context, i) => Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(RadiusTokens.md),
          boxShadow: AppShadows.card,
        ),
        child: Column(
          children: [
            Expanded(
              child: ShimmerLoading(height: double.infinity, borderRadius: 0),
            ),
            Padding(
              padding: const EdgeInsets.all(SpaceTokens.md),
              child: ShimmerLoading(width: 80, height: 12, borderRadius: 4),
            ),
          ],
        ),
      ),
    );
  }
}
