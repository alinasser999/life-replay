import 'package:flutter/material.dart';
import '../models/memory.dart';
import '../theme/app_theme.dart';
import 'press_feedback.dart';

enum MemoryCardStyle { feed, grid, hero }

class MemoryCard extends StatelessWidget {
  final Memory memory;
  final VoidCallback? onTap;
  final MemoryCardStyle style;

  const MemoryCard({
    super.key,
    required this.memory,
    this.onTap,
    this.style = MemoryCardStyle.feed,
  });

  @override
  Widget build(BuildContext context) {
    final isGrid = style == MemoryCardStyle.grid;

    return PressScale(
      onTap: onTap,
      child: Hero(
        tag: 'memory_${memory.id}',
        child: Container(
          margin: isGrid ? null : const EdgeInsets.only(bottom: SpaceTokens.md),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(isGrid ? RadiusTokens.md : RadiusTokens.lg),
            boxShadow: AppShadows.card,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (memory.imageUrl != null)
                AspectRatio(
                  aspectRatio: isGrid ? 1.0 : 4 / 3,
                  child: ClipRRect(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(isGrid ? RadiusTokens.md : RadiusTokens.lg),
                      topRight: Radius.circular(isGrid ? RadiusTokens.md : RadiusTokens.lg),
                    ),
                    child: Image.network(
                      memory.imageUrl!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      errorBuilder: (_, _, _) => _buildPlaceholder(isGrid),
                    ),
                  ),
                )
              else
                _buildPlaceholder(isGrid),
              Flexible(
                child: Padding(
                  padding: EdgeInsets.all(isGrid ? SpaceTokens.md : SpaceTokens.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              memory.title,
                              style: isGrid ? AppTypography.bodySmall.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ) : AppTypography.titleMedium,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (!isGrid)
                            _YearBadge(year: memory.year),
                        ],
                      ),
                      if (memory.caption.isNotEmpty && !isGrid) ...[
                        const SizedBox(height: SpaceTokens.sm),
                        Text(
                          memory.caption,
                          style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholder(bool isGrid) {
    return AspectRatio(
      aspectRatio: isGrid ? 0.75 : 4 / 3,
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primaryLight, AppColors.bg],
          ),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(isGrid ? RadiusTokens.md : RadiusTokens.lg),
            topRight: Radius.circular(isGrid ? RadiusTokens.md : RadiusTokens.lg),
          ),
        ),
        child: Center(
          child: Icon(
            Icons.photo_camera_outlined,
            color: AppColors.textTertiary.withValues(alpha: 0.5),
            size: isGrid ? 28 : 48,
          ),
        ),
      ),
    );
  }
}

class _YearBadge extends StatelessWidget {
  final String year;

  const _YearBadge({required this.year});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(RadiusTokens.pill),
      ),
      child: Text(
        year,
        style: TextStyle(
          fontFamily: 'Inter',
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: AppColors.primary,
        ),
      ),
    );
  }
}
