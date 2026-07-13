import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../models/memory.dart';
import '../services/ui_feedback.dart';
import '../providers/memories_provider.dart';
import '../widgets/route_transitions.dart';
import '../widgets/press_feedback.dart';
import '../widgets/shimmer_loading.dart';

class MemoryDetailScreen extends StatefulWidget {
  final Memory memory;

  const MemoryDetailScreen({super.key, required this.memory});

  @override
  State<MemoryDetailScreen> createState() => _MemoryDetailScreenState();
}

class _MemoryDetailScreenState extends State<MemoryDetailScreen> {
  List<Memory> _similar = [];
  bool _loadingSimilar = true;
  String? _similarError;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.memory.isFavorite;
    _loadSimilar();
  }

  Future<void> _loadSimilar() async {
    try {
      final similar = await context.read<MemoriesProvider>().findSimilar(widget.memory.id);
      if (mounted && similar.isEmpty) {
        setState(() { _loadingSimilar = false; });
        return;
      }
      if (mounted) {
        setState(() {
          _similar = similar;
          _loadingSimilar = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _loadingSimilar = false;
          _similarError = 'Could not load similar memories.';
        });
      }
    }
  }

  void _toggleFavorite() {
    final provider = context.read<MemoriesProvider>();
    final newValue = !_isFavorite;
    setState(() => _isFavorite = newValue);
    provider.toggleFavorite(widget.memory.id, newValue);
    context.showToast(newValue ? 'Added to favorites' : 'Removed from favorites');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: PressScale(
          onTap: () => Navigator.of(context).pop(),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(RadiusTokens.md),
              boxShadow: AppShadows.card,
            ),
            child: const Icon(Icons.chevron_left, color: AppColors.textPrimary),
          ),
        ),
        actions: [
          PressScale(
            onTap: _toggleFavorite,
            child: Container(
              margin: const EdgeInsets.all(8),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(RadiusTokens.md),
                boxShadow: AppShadows.card,
              ),
              child: Icon(
                _isFavorite ? Icons.favorite : Icons.favorite_outline,
                color: AppColors.secondary,
                size: 20,
              ),
            ),
          ),
        ],
      ),
      body: GestureDetector(
        onVerticalDragEnd: (details) {
          if (details.primaryVelocity != null && details.primaryVelocity! > 800) {
            Navigator.of(context).pop();
          }
        },
        child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'memory_${widget.memory.id}',
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(RadiusTokens.xl),
                  color: AppColors.surface,
                  boxShadow: AppShadows.cardElevated,
                ),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(RadiusTokens.xl),
                        topRight: Radius.circular(RadiusTokens.xl),
                      ),
                      child: widget.memory.imageUrl != null
                          ? SizedBox(
                              height: 300,
                              width: double.infinity,
                              child: InteractiveViewer(
                                maxScale: 4,
                                minScale: 1,
                                child: Image.network(
                                  widget.memory.imageUrl!,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: 300,
                                  errorBuilder: (_, _, _) => _imagePlaceholder(),
                                ),
                              ),
                            )
                          : _imagePlaceholder(),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(SpaceTokens.xl),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryLight,
                                  borderRadius: BorderRadius.circular(RadiusTokens.pill),
                                ),
                                child: Text(
                                  widget.memory.year,
                                  style: const TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              Icon(Icons.location_on_outlined,
                                color: AppColors.textTertiary, size: 14),
                              const SizedBox(width: 4),
                              Text(
                                widget.memory.locationName ?? 'Unknown',
                                style: const TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 12,
                                  color: AppColors.textTertiary,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            widget.memory.title,
                            style: AppTypography.headingSmall,
                          ),
                          if (widget.memory.caption.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            Text(
                              widget.memory.caption,
                              style: AppTypography.bodyLarge.copyWith(
                                color: AppColors.textSecondary,
                                height: 1.6,
                              ),
                            ),
                          ],
                          const SizedBox(height: 20),
                          if (widget.memory.tags.isNotEmpty)
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: widget.memory.tags.map((tag) => _tagChip(tag)).toList(),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Similar Memories', style: AppTypography.titleLarge),
                if (!_loadingSimilar)
                  Text(
                    '${_similar.length} found',
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 12,
                      color: AppColors.textTertiary,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            if (_loadingSimilar)
              SizedBox(
                height: 120,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 4,
                  separatorBuilder: (_, _) => const SizedBox(width: 12),
                  itemBuilder: (_, _) => const ShimmerLoading(height: 120, width: 120, borderRadius: 12),
                ),
              )
            else if (_similarError != null)
              _buildSimilarError()
            else if (_similar.isEmpty)
              _buildSimilarEmpty()
            else
              _buildSimilarList(),
          ],
        ),
      ),
      ),
    );
  }

  Widget _buildSimilarError() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cloud_off, color: AppColors.textTertiary, size: 14),
            const SizedBox(width: 6),
            Text(
              _similarError!,
              style: AppTypography.bodySmall.copyWith(color: AppColors.textTertiary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSimilarEmpty() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Center(
        child: Text(
          'No similar memories found yet.\nImport more photos to discover connections.',
          textAlign: TextAlign.center,
          style: AppTypography.bodyMedium.copyWith(color: AppColors.textTertiary),
        ),
      ),
    );
  }

  Widget _buildSimilarList() {
    return SizedBox(
      height: 120,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _similar.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, i) => PressScale(
          scale: 0.95,
          onTap: () => context.pushSlide(
            MemoryDetailScreen(memory: _similar[i]),
          ),
          child: Container(
            width: 120,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(RadiusTokens.md),
              boxShadow: AppShadows.card,
            ),
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(RadiusTokens.md),
                        topRight: Radius.circular(RadiusTokens.md),
                      ),
                    ),
                    child: _similar[i].imageUrl != null
                        ? ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(RadiusTokens.md),
                              topRight: Radius.circular(RadiusTokens.md),
                            ),
                            child: Image.network(
                              _similar[i].imageUrl!,
                              fit: BoxFit.cover,
                              width: double.infinity,
                              errorBuilder: (_, _, _) => const Icon(
                                Icons.photo_camera_outlined,
                                color: AppColors.textTertiary,
                                size: 24,
                              ),
                            ),
                          )
                        : const Icon(
                            Icons.photo_camera_outlined,
                            color: AppColors.textTertiary,
                            size: 24,
                          ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(SpaceTokens.sm),
                  child: Text(
                    _similar[i].title,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 11,
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      height: 300,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primaryLight, AppColors.bg],
        ),
      ),
      child: Center(
        child: Icon(
          Icons.photo_camera_outlined,
          color: AppColors.textTertiary.withValues(alpha: 0.3),
          size: 64,
        ),
      ),
    );
  }

  Widget _tagChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.bg,
        borderRadius: BorderRadius.circular(RadiusTokens.pill),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 12,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }
}
