import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/press_feedback.dart';
import 'home/home_screen.dart';
import 'explore/explore_screen.dart';
import 'replay/replay_screen.dart';
import 'profile/profile_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;
  final _pageController = PageController(initialPage: 0);
  DateTime? _lastTapBack;

  final _screens = const [
    HomeScreen(),
    ExploreScreen(),
    ReplayScreen(),
    ProfileScreen(),
  ];

  void _onTabTapped(int index) {
    final now = DateTime.now();
    if (_currentIndex == index &&
        (_lastTapBack == null || now.difference(_lastTapBack!) > const Duration(milliseconds: 300))) {
      _lastTapBack = now;
    } else if (_currentIndex == index) {
      return;
    }
    setState(() => _currentIndex = index);
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorBg,
      body: PageView(
        controller: _pageController,
        physics: const PageScrollPhysics(),
        onPageChanged: (i) => setState(() => _currentIndex = i),
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: context.colorSurface,
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 16,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _navItem(0, Icons.home_outlined, Icons.home, 'Memories'),
                _navItem(1, Icons.search_outlined, Icons.search, 'Explore'),
                _navItem(2, Icons.auto_awesome_outlined, Icons.auto_awesome, 'Replay'),
                _navItem(3, Icons.person_outline, Icons.person, 'Profile'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem(int index, IconData outlined, IconData filled, String label) {
    final isActive = _currentIndex == index;
    return PressScale(
      scale: 0.93,
      onTap: () => _onTabTapped(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? context.colorPrimaryLight : Colors.transparent,
          borderRadius: BorderRadius.circular(RadiusTokens.md),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isActive ? filled : outlined,
              color: isActive ? context.colorPrimary : context.colorTextTertiary,
              size: 22,
            ),
            if (isActive) ...[
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: context.colorPrimary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
