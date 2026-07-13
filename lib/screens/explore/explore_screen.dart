import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/memory_card.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/shimmer_loading.dart';
import '../../widgets/press_feedback.dart';
import '../../widgets/route_transitions.dart';
import '../../models/memory.dart';
import '../../providers/memories_provider.dart';
import '../../providers/locale_provider.dart';
import '../../services/ui_feedback.dart';
import '../../l10n/app_localizations.dart';
import '../memory_detail_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _searchController = TextEditingController();
  final _scrollController = ScrollController();
  final _focusNode = FocusNode();
  String? _activeFilter;

  String Function(String) _s() {
    final locale = context.read<LocaleProvider>();
    return (String key) => AppStrings.of(key, locale.locale.languageCode);
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      context.read<MemoriesProvider>().loadMore();
    }
  }

  void _openMemory(BuildContext context, Memory memory) {
    Navigator.of(context).pushSlide(MemoryDetailScreen(memory: memory));
  }

  void _applyFilter(String filter, MemoriesProvider provider) {
    if (_activeFilter == filter) {
      setState(() => _activeFilter = null);
      provider.refresh();
    } else {
      setState(() => _activeFilter = filter);
      if (filter == 'Favorites') provider.filterByFavorites();
      else if (filter == 'People') _applySearch(provider);
      else if (filter == 'Places') _applySearch(provider);
      else if (filter == 'Videos') provider.filterByType('video');
      else _applySearch(provider);
    }
  }

  void _applySearch(MemoriesProvider provider) {
    final query = _searchController.text.trim();
    if (query.isNotEmpty) {
      _focusNode.unfocus();
      provider.searchMemories(query);
    } else {
      provider.refresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MemoriesProvider>(
      builder: (context, provider, _) {
        return SafeArea(
          child: RefreshIndicator(
            color: AppColors.primary,
            backgroundColor: AppColors.surface,
            onRefresh: () {
              _focusNode.unfocus();
              return provider.refresh();
            },
            child: SingleChildScrollView(
              controller: _scrollController,
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_s()('explore'), style: AppTypography.headingMedium),
                  if (provider.error != null) ...[
                    const SizedBox(height: 12),
                    _buildErrorBanner(provider.error!),
                  ],
                  const SizedBox(height: 20),
                  _buildSearchBar(provider),
                  const SizedBox(height: 20),
                  _buildFilterPills(provider),
                  const SizedBox(height: 28),
                  _buildPeopleSection(provider),
                  const SizedBox(height: 28),
                  _buildContent(provider),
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

  Widget _buildSearchBar(MemoriesProvider provider) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(RadiusTokens.md),
        border: Border.all(color: AppColors.glassBorder),
        boxShadow: AppShadows.card,
      ),
      child: Row(
        children: [
          Icon(Icons.search, color: AppColors.textTertiary, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _searchController,
              focusNode: _focusNode,
              decoration: InputDecoration(
                hintText: _s()('search_hint'),
                hintStyle: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  color: AppColors.textTertiary,
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 14),
              ),
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 14,
                color: AppColors.textPrimary,
              ),
              textInputAction: TextInputAction.search,
              onSubmitted: (query) => _applySearch(provider),
            ),
          ),
          if (_searchController.text.isNotEmpty)
            GestureDetector(
              onTap: () {
                _searchController.clear();
                setState(() => _activeFilter = null);
                _focusNode.unfocus();
                provider.refresh();
              },
              child: Icon(Icons.close, color: AppColors.textTertiary, size: 18),
            ),
        ],
      ),
    );
  }

  Widget _buildFilterPills(MemoriesProvider provider) {
    final pills = ['People', 'Places', 'Years', 'Favorites', 'Videos'];
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: pills.map((pill) {
        final isActive = _activeFilter == pill;
        return PressScale(
          scale: 0.95,
          onTap: () => _applyFilter(pill, provider),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: isActive ? AppColors.primaryLight : AppColors.surface,
              borderRadius: BorderRadius.circular(RadiusTokens.pill),
              border: Border.all(
                color: isActive ? AppColors.primary : AppColors.glassBorder,
              ),
              boxShadow: AppShadows.card,
            ),
            child: Text(
              pill,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: isActive ? AppColors.primary : AppColors.textSecondary,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPeopleSection(MemoriesProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(_s()('people'), style: AppTypography.titleLarge),
            if (provider.people.length > 4)
              GestureDetector(
                onTap: () => context.showToast(_s()('all_people_coming_soon')),
                child: Text(
                  'See all',
                  style: AppTypography.bodySmall.copyWith(color: AppColors.primary),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 80,
          child: provider.people.isEmpty
              ? Center(
                  child: Text(
                    _s()('no_people_detected'),
                    style: AppTypography.bodySmall.copyWith(
                      color: context.colorTextTertiary,
                    ),
                  ),
                )
              : ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: provider.people.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 16),
                  itemBuilder: (context, i) {
                    final p = provider.people[i];
                    return PressScale(
                      onTap: () => context.showToast('${p.name}: ${p.memoryCount} memories'),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 28,
                            backgroundColor: AppColors.primaryLight,
                            child: Text(
                              p.name.isNotEmpty ? p.name[0].toUpperCase() : '?',
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            p.name,
                            style: const TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 12,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildContent(MemoriesProvider provider) {
    final hasSearch = _searchController.text.trim().isNotEmpty || _activeFilter != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(hasSearch ? _s()('results') : 'Recent', style: AppTypography.titleLarge),
        const SizedBox(height: 16),
          if (provider.isLoading && provider.memories.isEmpty)
          const GridShimmer()
        else if (provider.memories.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: EmptyState(
              icon: hasSearch ? Icons.search_off : Icons.search,
              title: hasSearch ? 'No results found' : 'No memories to explore yet',
              subtitle: hasSearch ? 'Try a different search or filter.' : 'Import your photos and they\'ll appear here.',
            ),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.75,
            ),
            itemCount: provider.memories.length,
            itemBuilder: (context, i) => MemoryCard(
              memory: provider.memories[i],
              onTap: () => _openMemory(context, provider.memories[i]),
              style: MemoryCardStyle.grid,
            ),
          ),
          if (provider.isLoading && provider.memories.isNotEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(child: SizedBox(
                width: 20, height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )),
            ),
      ],
    );
  }
}
