import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/press_feedback.dart';

class FirstMemoryStep extends StatefulWidget {
  final VoidCallback onComplete;
  const FirstMemoryStep({super.key, required this.onComplete});

  @override
  State<FirstMemoryStep> createState() => _FirstMemoryStepState();
}

class _FirstMemoryStepState extends State<FirstMemoryStep>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final _cards = _cardData;
  int _currentCard = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..forward();
    _timer = Timer.periodic(const Duration(seconds: 2), (_) {
      if (mounted) {
        setState(() {
          _currentCard = (_currentCard + 1) % _cards.length;
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 180,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 600),
              transitionBuilder: (child, animation) {
                return FadeTransition(
                  opacity: animation,
                  child: ScaleTransition(
                    scale: CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutBack,
                    ),
                    child: child,
                  ),
                );
              },
              child: _buildMemoryCard(_currentCard),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_cards.length, (i) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: i == _currentCard ? 24 : 6,
                height: 4,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
                  gradient: i == _currentCard
                      ? const LinearGradient(
                          colors: [AppColors.primary, AppColors.accentGold],
                        )
                      : null,
                  color: i == _currentCard ? null : AppColors.textTertiary.withValues(alpha: 0.3),
                ),
              );
            }),
          ),
          const SizedBox(height: 24),
          Text(
            'Your life is made of moments. We\'ll help you remember them all.',
            textAlign: TextAlign.center,
            style: AppTypography.bodyLarge.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 32),
          if (_currentCard == _cards.length - 1)
            PressScale(
              onTap: widget.onComplete,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.primaryHover],
                  ),
                  borderRadius: BorderRadius.circular(RadiusTokens.md),
                  boxShadow: AppShadows.button,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Enter Your Life',
                      style: AppTypography.labelLarge.copyWith(
                        color: AppColors.textOnPrimary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(Icons.chevron_right, color: AppColors.textOnPrimary, size: 20),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildMemoryCard(int index) {
    final card = _cards[index];
    return Container(
      key: ValueKey(index),
      width: 260,
      padding: const EdgeInsets.all(SpaceTokens.xl),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [card.color1, card.color2],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(RadiusTokens.xl),
        boxShadow: [
          BoxShadow(
            color: card.color1.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(RadiusTokens.pill),
            ),
            child: Text(
              card.year,
              style: GoogleFonts.inter(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            card.title,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            card.caption,
            style: GoogleFonts.inter(
              fontSize: 12,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}

class _MemoryCardData {
  final String title;
  final String caption;
  final String year;
  final Color color1;
  final Color color2;

  const _MemoryCardData({
    required this.title,
    required this.caption,
    required this.year,
    required this.color1,
    required this.color2,
  });
}

const _cardData = [
  _MemoryCardData(
    title: 'First Day at the Beach',
    caption: 'The salt air, the sand between your toes.',
    year: '2019',
    color1: Color(0xFF2D7D7A),
    color2: Color(0xFF3D9D9A),
  ),
  _MemoryCardData(
    title: 'Late Nights in Cairo',
    caption: 'Stories shared under city lights.',
    year: '2021',
    color1: Color(0xFFC97A54),
    color2: Color(0xFFB86540),
  ),
  _MemoryCardData(
    title: 'Mountain Sunrise',
    caption: 'Watching the world wake up from above.',
    year: '2023',
    color1: Color(0xFFC9A96E),
    color2: Color(0xFFB8944E),
  ),
  _MemoryCardData(
    title: 'Dinner with Friends',
    caption: 'Laughter that echoed into the night.',
    year: '2024',
    color1: Color(0xFF4A7D7A),
    color2: Color(0xFF3D6D6A),
  ),
];
