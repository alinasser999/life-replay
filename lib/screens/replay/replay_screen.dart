import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/memory_card.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/shimmer_loading.dart';
import '../../widgets/route_transitions.dart';
import '../../widgets/press_feedback.dart';
import '../../models/memory.dart';
import '../../providers/memories_provider.dart';
import '../../services/ui_feedback.dart';
import '../memory_detail_screen.dart';

class ReplayScreen extends StatefulWidget {
  const ReplayScreen({super.key});

  @override
  State<ReplayScreen> createState() => _ReplayScreenState();
}

class _ReplayScreenState extends State<ReplayScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    )..forward();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MemoriesProvider>().loadInitialData();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _openMemory(BuildContext context, Memory memory) {
    Navigator.of(context).pushSlide(MemoryDetailScreen(memory: memory));
  }


  void _playReplay(String title) {
    context.showToast('Playing: $title');
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MemoriesProvider>(
      builder: (context, provider, _) {
        return SafeArea(
          child: RefreshIndicator(
            color: AppColors.primary,
            backgroundColor: AppColors.surface,
            onRefresh: () => provider.refresh(),
            child: SingleChildScrollView(
              controller: _scrollController,
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Replay', style: AppTypography.headingMedium),
                  const SizedBox(height: 6),
                  Text(
                    'Rediscover your best moments',
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  if (provider.error != null) ...[
                    const SizedBox(height: 12),
                    _buildErrorBanner(provider.error!),
                  ],
                  const SizedBox(height: 20),
                  _buildFeaturedReplay(provider),
                  const SizedBox(height: 24),
                  _buildMemoryList(provider),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildErrorBanner(String message) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.errorLight,
        borderRadius: BorderRadius.circular(RadiusTokens.md),
        border: Border.all(color: AppColors.error.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Icon(Icons.cloud_off, color: AppColors.error, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Text(message, style: const TextStyle(fontFamily: 'Inter', fontSize: 12, color: AppColors.error)),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedReplay(MemoriesProvider provider) {
    if (provider.replays.isEmpty) {
      return GlassCard(
        padding: const EdgeInsets.all(SpaceTokens.xl),
        borderRadius: RadiusTokens.xl,
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(RadiusTokens.md),
              ),
              child: Icon(Icons.auto_awesome, color: AppColors.primary, size: 24),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('AI Replays', style: AppTypography.titleMedium),
                  Text(
                    'Import photos to generate your first replay',
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.textTertiary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    final replay = provider.replays.first;
    return GlassCard(
      padding: const EdgeInsets.all(SpaceTokens.xl),
      borderRadius: RadiusTokens.xl,
      showGlow: true,
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.accentGoldLight,
              borderRadius: BorderRadius.circular(RadiusTokens.md),
            ),
            child: Icon(Icons.auto_awesome, color: AppColors.accentGold, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(replay.title, style: AppTypography.titleMedium),
                Text(
                  '${provider.replays.length} replays available',
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
          PressScale(
            onTap: () => _playReplay(replay.title),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(22),
                boxShadow: AppShadows.button,
              ),
              child: const Icon(Icons.play_arrow_rounded, color: AppColors.textOnPrimary, size: 24),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMemoryList(MemoriesProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Featured', style: AppTypography.titleLarge),
        const SizedBox(height: 16),
        if (provider.isLoading)
          ...List.generate(3, (i) => const MemoryShimmer())
        else if (provider.memories.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 40),
            child: EmptyState(
              icon: Icons.replay,
              title: 'No replays yet',
              subtitle: 'Import photos and let our AI weave your story.',
            ),
          )
        else
          ...provider.memories.take(3).map((m) => MemoryCard(
            memory: m,
            onTap: () => _openMemory(context, m),
          )),
      ],
    );
  }
}
