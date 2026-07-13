import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../../theme/app_theme.dart';
import '../../widgets/memory_card.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/shimmer_loading.dart';
import '../../widgets/route_transitions.dart';
import '../../widgets/press_feedback.dart';
import '../../models/memory.dart';
import '../../providers/memories_provider.dart';
import '../../providers/locale_provider.dart';
import '../../services/ui_feedback.dart';
import '../../l10n/app_localizations.dart';
import '../memory_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _welcomeController;
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _welcomeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..forward();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MemoriesProvider>().loadInitialData();
    });
  }

  @override
  void dispose() {
    _welcomeController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _openMemory(BuildContext context, Memory memory) {
    Navigator.of(context).pushSlide(MemoryDetailScreen(memory: memory));
  }

  String Function(String) _s() {
    final locale = context.read<LocaleProvider>();
    return (String key) => AppStrings.of(key, locale.locale.languageCode);
  }

  Future<void> _pickImage() async {
    try {
      final picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);
      if (image != null && mounted) {
        final bytes = await image.readAsBytes();
        if (mounted) {
          context.showToast('Processing image...');
          await context.read<MemoriesProvider>().createMemory(bytes, image.name);
          if (mounted) {
            final err = context.read<MemoriesProvider>().error;
            if (err != null) {
              context.showToast(err, isError: true);
            } else {
              context.showToast('Memory imported successfully!');
            }
          }
        }
      }
    } catch (e) {
      if (mounted) context.showToast('Could not import image.', isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MemoriesProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          backgroundColor: context.colorBg,
          floatingActionButton: PressScale(
            onTap: _pickImage,
            child: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(RadiusTokens.lg),
                boxShadow: AppShadows.button,
              ),
              child: const Icon(Icons.add, color: AppColors.textOnPrimary, size: 24),
            ),
          ),
          body: SafeArea(
            child: RefreshIndicator(
              color: AppColors.primary,
              backgroundColor: AppColors.surface,
              onRefresh: () => provider.refresh(),
              child: SingleChildScrollView(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 80),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    const SizedBox(height: 28),
                    if (provider.error != null)
                      _buildErrorBanner(provider.error!)
                    else if (provider.isLoading && provider.memories.isEmpty)
                      _buildShimmer()
                    else ...[
                      _buildDailyMemory(provider),
                      const SizedBox(height: 28),
                      _buildRecentSection(provider),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildErrorBanner(String message) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colorErrorLight,
        borderRadius: BorderRadius.circular(RadiusTokens.md),
        border: Border.all(color: context.colorError.withValues(alpha: 0.15)),
      ),
      child: Row(
        children: [
          Icon(Icons.cloud_off, color: AppColors.error, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 13,
                color: context.colorError,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return FadeTransition(
      opacity: _welcomeController,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, -0.05),
          end: Offset.zero,
        ).animate(CurvedAnimation(
          parent: _welcomeController,
          curve: Curves.easeOutCubic,
        )),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_s()('todays_memory'), style: AppTypography.headingMedium),
                const SizedBox(height: 4),
                Text(
                  _formatDate(DateTime.now()),
                  style: AppTypography.bodySmall.copyWith(
                    color: context.colorTextTertiary,
                  ),
                ),
              ],
            ),
            PressScale(
              onTap: () => context.showToast(_s()('notifications_soon')),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(RadiusTokens.md),
                  boxShadow: AppShadows.card,
                ),
                child: Icon(
                  Icons.notifications_none,
                  color: context.colorTextSecondary,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDailyMemory(MemoriesProvider provider) {
    if (provider.dailyMemory != null) {
      return FadeTransition(
        opacity: _welcomeController,
        child: MemoryCard(
          memory: provider.dailyMemory!,
          onTap: () => _openMemory(context, provider.dailyMemory!),
          style: MemoryCardStyle.hero,
        ),
      );
    }
    return FadeTransition(
      opacity: _welcomeController,
      child: EmptyState(
        icon: Icons.photo_library_outlined,
        title: _s()('no_memories_yet'),
        subtitle: _s()('import_photos_subtitle'),
        actionLabel: _s()('import_photos'),
        onAction: _pickImage,
      ),
    );
  }

  Widget _buildRecentSection(MemoriesProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(_s()('recent_memories'), style: AppTypography.titleLarge),
            if (provider.memories.length > 3)
              GestureDetector(
                onTap: () => context.showToast(_s()('view_all_memories')),
                child: Text(
                  'See all',
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        if (provider.memories.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: EmptyState(
              icon: Icons.photo_camera_outlined,
              title: _s()('start_building'),
              subtitle: _s()('start_building_subtitle'),
            ),
          )
        else
          ...provider.memories.take(5).map((m) => MemoryCard(
            memory: m,
            onTap: () => _openMemory(context, m),
          )),
          if (provider.hasMore)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Center(
                child: PressScale(
                  onTap: () => provider.loadMore(),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(RadiusTokens.md),
                      border: Border.all(color: AppColors.glassBorder),
                    ),
                    child: Text(_s()('load_more'), style: AppTypography.bodySmall.copyWith(color: AppColors.primary)),
                  ),
                ),
              ),
            ),
      ],
    );
  }

  Widget _buildShimmer() {
    return Column(
      children: [
        const MemoryShimmer(isLarge: true),
        ...List.generate(3, (i) => const MemoryShimmer()),
      ],
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}
