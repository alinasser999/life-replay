import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/glass_card.dart';
import '../../../widgets/press_feedback.dart';
import '../../../models/memory.dart';
import '../../../services/photo_import_service.dart';

enum _PermissionState { idle, granted, denied }

class PhotoPermissionStep extends StatefulWidget {
  final PhotoImportService importService;
  final void Function(List<Album> albums) onNext;

  const PhotoPermissionStep({
    super.key,
    required this.importService,
    required this.onNext,
  });

  @override
  State<PhotoPermissionStep> createState() => _PhotoPermissionStepState();
}

class _PhotoPermissionStepState extends State<PhotoPermissionStep>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeIn;
  _PermissionState _state = _PermissionState.idle;
  List<Album> _albums = [];
  final Set<String> _selected = {};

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

  Future<void> _requestPermission() async {
    final granted = await widget.importService.requestPermission();
    if (!mounted) return;
    if (granted) {
      final albums = await widget.importService.getAlbums();
      if (mounted) {
        setState(() {
          _state = _PermissionState.granted;
          _albums = albums;
        });
      }
    } else {
      setState(() => _state = _PermissionState.denied);
    }
  }

  void _toggleAlbum(Album album) {
    setState(() {
      if (_selected.contains(album.id)) {
        _selected.remove(album.id);
      } else {
        _selected.add(album.id);
      }
    });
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
                child: Icon(Icons.photo_library_outlined, color: AppColors.primary, size: 36),
              ),
              const SizedBox(height: 24),
              Text(
                'Connect Your Photos',
                textAlign: TextAlign.center,
                style: AppTypography.headingMedium,
              ),
              const SizedBox(height: 12),
              Text(
                'Import your photo library to unlock your story.',
                textAlign: TextAlign.center,
                style: AppTypography.bodyLarge.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 32),
              _buildAction(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAction() {
    switch (_state) {
      case _PermissionState.idle:
        return _WarmButton(
          label: 'Allow Access',
          onTap: _requestPermission,
        );
      case _PermissionState.denied:
        return Column(
          children: [
            const Text(
              'Permission denied. You can enable access in Settings.',
              textAlign: TextAlign.center,
              style: TextStyle(fontFamily: 'Inter', fontSize: 13, color: AppColors.textTertiary),
            ),
            const SizedBox(height: 16),
            GlassCard(
              padding: const EdgeInsets.all(SpaceTokens.lg),
              borderRadius: RadiusTokens.md,
              child: Column(
                children: [
                  const Text(
                    'Upload from gallery instead',
                    style: TextStyle(fontFamily: 'Inter', fontSize: 13, color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 12),
                  _WarmButton(
                    label: 'Choose Photos',
                    onTap: () => widget.onNext([]),
                  ),
                ],
              ),
            ),
          ],
        );
      case _PermissionState.granted:
        return Column(
          children: [
            ..._albums.take(5).map((album) => _AlbumTile(
              album: album,
              selected: _selected.contains(album.id),
              onTap: () => _toggleAlbum(album),
            )),
            const SizedBox(height: 20),
            _WarmButton(
              label: 'Continue with ${_selected.length} albums',
              onTap: () {
                final selectedAlbums = _albums.where((a) => _selected.contains(a.id)).toList();
                widget.onNext(selectedAlbums);
              },
            ),
          ],
        );
    }
  }
}

class _AlbumTile extends StatelessWidget {
  final Album album;
  final bool selected;
  final VoidCallback onTap;

  const _AlbumTile({
    required this.album,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: PressScale(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected ? AppColors.primary : Colors.transparent,
                  border: Border.all(
                    color: selected ? AppColors.primary : AppColors.textTertiary,
                  ),
                ),
                child: selected
                    ? const Icon(Icons.check, color: AppColors.textOnPrimary, size: 14)
                    : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  album.name,
                  style: AppTypography.bodyMedium,
                ),
              ),
              Text(
                '${album.count}',
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WarmButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;

  const _WarmButton({required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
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
          label,
          style: AppTypography.labelLarge.copyWith(
            color: AppColors.textOnPrimary,
          ),
        ),
      ),
    );
  }
}
