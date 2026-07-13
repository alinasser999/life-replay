import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../services/photo_import_service.dart';
import '../../services/supabase_service.dart';
import '../../services/onboarding_state.dart';
import '../../services/ml_service.dart';
import '../../services/analysis_service.dart';
import '../../services/ui_feedback.dart';
import '../../models/memory.dart';
import 'widgets/welcome_step.dart';
import 'widgets/photo_permission_step.dart';
import 'widgets/ai_preview_step.dart';
import 'widgets/notification_step.dart';
import 'widgets/first_memory_step.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  int _step = 0;
  int _direction = 0;
  NotificationPref _notifyPref = NotificationPref.daily;
  List<String> _selectedAlbumIds = [];
  late final MlService _mlService;
  late final AnalysisService _analysisService;
  late final PhotoImportService _importService;
  late AnimationController _decoController;

  @override
  void initState() {
    super.initState();
    _mlService = MlService();
    _analysisService = AnalysisService(SupabaseService.instance.client);
    _importService = PhotoImportService(
      SupabaseService.instance.client,
      _mlService,
      _analysisService,
    );
    _decoController = AnimationController(
      duration: const Duration(milliseconds: 4000),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _decoController.dispose();
    super.dispose();
  }

  void _next() {
    setState(() {
      _direction = 1;
      _step = (_step + 1).clamp(0, 4);
    });
  }

  void _prev() {
    setState(() {
      _direction = -1;
      _step = (_step - 1).clamp(0, 4);
    });
  }

  Future<void> _complete() async {
    try {
      await OnboardingState.markComplete(
        notifyPref: _notifyPref,
        albumIds: _selectedAlbumIds,
      );
      if (!mounted) return;
      context.showToast('Welcome to your life story');
      Navigator.of(context).pushReplacementNamed('/home');
    } catch (e) {
      if (!mounted) return;
      context.showToast('Could not save preferences. Please try again.', isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          AnimatedBuilder(
            animation: _decoController,
            builder: (context, child) {
              return Positioned(
                top: -120 - _decoController.value * 40,
                right: -120 - _decoController.value * 20,
                child: Container(
                  width: 280,
                  height: 280,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        AppColors.primary.withValues(alpha: 0.06),
                        AppColors.primary.withValues(alpha: 0.0),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          Positioned(
            bottom: -160,
            left: -160,
            child: Container(
              width: 320,
              height: 320,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.accentGold.withValues(alpha: 0.06),
                    AppColors.accentGold.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 350),
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,
                    transitionBuilder: (child, animation) {
                      final offset = _direction == 1
                          ? const Offset(0.3, 0.0)
                          : const Offset(-0.3, 0.0);
                      return SlideTransition(
                        position: Tween<Offset>(
                          begin: offset,
                          end: Offset.zero,
                        ).animate(CurvedAnimation(
                          parent: animation,
                          curve: Curves.easeOutCubic,
                        )),
                        child: FadeTransition(
                          opacity: animation,
                          child: child,
                        ),
                      );
                    },
                    child: _buildStep(_step),
                  ),
                ),
                _buildStepIndicator(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 8),
          Text('Life Replay', style: AppTypography.titleMedium),
          const Spacer(),
          if (_step > 0)
            GestureDetector(
              onTap: _prev,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.chevron_left, color: AppColors.textTertiary, size: 18),
                  Text(
                    'Back',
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

  Widget _buildStep(int step) {
    switch (step) {
      case 0:
        return WelcomeStep(key: const ValueKey(0), onNext: _next);
      case 1:
        return PhotoPermissionStep(
          key: const ValueKey(1),
          importService: _importService,
          onNext: (albums) {
            _selectedAlbumIds = albums.map((a) => a.id).toList();
            _next();
          },
        );
      case 2:
        return AIPreviewStep(key: const ValueKey(2), onNext: _next);
      case 3:
        return NotificationStep(
          key: const ValueKey(3),
          onNext: (pref) {
            _notifyPref = pref;
            _next();
          },
        );
      case 4:
        return FirstMemoryStep(key: const ValueKey(4), onComplete: _complete);
      default:
        return const SizedBox();
    }
  }

  Widget _buildStepIndicator() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(5, (i) {
          final isActive = i == _step;
          final isPast = i < _step;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: isActive ? 24 : 6,
            height: 4,
            margin: const EdgeInsets.symmetric(horizontal: 3),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2),
              gradient: isActive || isPast
                  ? const LinearGradient(
                      colors: [AppColors.primary, AppColors.accentGold],
                    )
                  : null,
              color: isActive || isPast ? null : AppColors.textTertiary.withValues(alpha: 0.3),
            ),
          );
        }),
      ),
    );
  }
}
