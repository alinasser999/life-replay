import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/press_feedback.dart';
import '../../providers/auth_provider.dart';
import '../../providers/memories_provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/locale_provider.dart';
import '../../services/ui_feedback.dart';
import '../../l10n/app_localizations.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer4<AuthProvider, MemoriesProvider, ThemeProvider, LocaleProvider>(
      builder: (context, auth, memories, theme, locale, _) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
            child: Column(
              children: [
                _buildProfileHeader(auth),
                const SizedBox(height: 24),
                _StatRow(memories: memories),
                const SizedBox(height: 24),
                _PeopleSection(memories: memories),
                const SizedBox(height: 24),
                _buildSettingsSection(auth, theme, locale, context),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfileHeader(AuthProvider auth) {
    return GlassCard(
      padding: const EdgeInsets.all(SpaceTokens.xxl),
      borderRadius: RadiusTokens.xxl,
      showGlow: true,
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.primaryHover],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.2),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Center(
              child: auth.user?.email != null
                  ? Text(
                      auth.user!.email![0].toUpperCase(),
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textOnPrimary,
                      ),
                    )
                  : Icon(Icons.person_outline, color: AppColors.textOnPrimary, size: 36),
            ),
          ),
          const SizedBox(height: 12),
          Text(auth.user?.email ?? 'Your Name', style: AppTypography.headingSmall),
          Text(
            'Member since ${auth.user?.createdAt != null ? DateTime.parse(auth.user!.createdAt).year : '2026'}',
            style: AppTypography.bodySmall.copyWith(color: AppColors.textTertiary),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(AuthProvider auth, ThemeProvider theme, LocaleProvider locale, BuildContext context) {
    final s = (String key) => AppStrings.of(key, locale.locale.languageCode);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(s('settings'), style: AppTypography.titleLarge),
        ),
        _SettingsTile(
          icon: theme.isDark ? Icons.nightlight_round : Icons.wb_sunny_outlined,
          label: theme.isDark ? s('theater_mode_on') : s('theater_mode'),
          trailing: Switch(
            value: theme.isDark,
            onChanged: (_) => theme.toggle(),
            activeTrackColor: AppColors.darkPrimary,
          ),
          onTap: () => theme.toggle(),
        ),
        _SettingsTile(
          icon: Icons.language,
          label: locale.isArabic ? s('arabic_label') : s('english_label'),
          trailing: Switch(
            value: locale.isArabic,
            onChanged: (_) => locale.toggle(),
            activeTrackColor: AppColors.darkPrimary,
          ),
          onTap: () => locale.toggle(),
        ),
        _SettingsTile(icon: Icons.cloud_outlined, label: s('backup_sync'),
          onTap: () => context.showToast(s('backup_sync_soon'))),
        _SettingsTile(icon: Icons.visibility_outlined, label: s('privacy'),
          onTap: () => context.showToast(s('privacy_soon'))),
        _SettingsTile(icon: Icons.notifications_outlined, label: s('notifications'),
          onTap: () => context.showToast(s('notifications_soon_settings'))),
        _SettingsTile(icon: Icons.info_outline, label: s('about'),
          onTap: () => context.showToast(s('about_version'))),
        _SettingsTile(
          icon: Icons.logout,
          label: s('sign_out'),
          iconColor: AppColors.secondary,
          textColor: AppColors.secondary,
          onTap: () {
            try {
              auth.signOut();
              context.showToast(s('signed_out'));
              Navigator.of(context).pushReplacementNamed('/auth');
            } catch (e) {
              context.showToast(s('could_not_sign_out'), isError: true);
            }
          },
        ),
      ],
    );
  }
}

class _StatRow extends StatelessWidget {
  final MemoriesProvider memories;
  const _StatRow({required this.memories});

  @override
  Widget build(BuildContext context) {
    final locale = context.watch<LocaleProvider>();
    final s = (String key) => AppStrings.of(key, locale.locale.languageCode);
    final memoryCount = memories.memories.length;
    final replayCount = memories.replays.length;
    final albumCount = memories.trips.length;
    return GlassCard(
      padding: const EdgeInsets.symmetric(vertical: SpaceTokens.xl),
      borderRadius: RadiusTokens.xl,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _stat(_formatCount(memoryCount), s('memories')),
          _divider(),
          _stat(_formatCount(albumCount), s('albums')),
          _divider(),
          _stat(_formatCount(replayCount), s('replays_nav')),
        ],
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}k';
    return count.toString();
  }

  Widget _stat(String value, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Text(value, style: const TextStyle(
            fontFamily: 'Inter', fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.primary,
          )),
          const SizedBox(height: 2),
          Text(label, style: AppTypography.bodySmall.copyWith(color: AppColors.textTertiary)),
        ],
      ),
    );
  }

  Widget _divider() {
    return Container(width: 1, height: 32, color: AppColors.glassBorder);
  }
}

class _PeopleSection extends StatelessWidget {
  final MemoriesProvider memories;
  const _PeopleSection({required this.memories});

  @override
  Widget build(BuildContext context) {
    final locale = context.watch<LocaleProvider>();
    final s = (String key) => AppStrings.of(key, locale.locale.languageCode);
    final people = memories.people;
    return GlassCard(
      padding: const EdgeInsets.all(SpaceTokens.xl),
      borderRadius: RadiusTokens.xl,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(s('people'), style: AppTypography.titleLarge),
          const SizedBox(height: 16),
          if (people.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                s('no_people_profile'),
                style: AppTypography.bodySmall.copyWith(color: AppColors.textTertiary),
              ),
            )
          else
            ...people.take(5).map((p) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _PersonChip(name: p.name, count: p.memoryCount),
            )),
        ],
      ),
    );
  }
}

class _PersonChip extends StatelessWidget {
  final String name;
  final int count;
  const _PersonChip({required this.name, required this.count});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 36, height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primaryLight,
          ),
          child: Center(child: Text(
            name[0],
            style: const TextStyle(fontFamily: 'Inter', fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.primary),
          )),
        ),
        const SizedBox(width: 12),
        Text(name, style: AppTypography.bodyMedium),
        const Spacer(),
        Text('$count memories', style: AppTypography.bodySmall.copyWith(color: AppColors.textTertiary)),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? iconColor;
  final Color? textColor;
  final Widget? trailing;
  final VoidCallback? onTap;

  const _SettingsTile({
    required this.icon,
    required this.label,
    this.iconColor,
    this.textColor,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(RadiusTokens.md),
          border: Border.all(color: AppColors.glassBorder),
          boxShadow: AppShadows.card,
        ),
        child: Row(
          children: [
            Icon(icon, color: iconColor ?? AppColors.textSecondary, size: 20),
            const SizedBox(width: 12),
            Text(label, style: TextStyle(fontFamily: 'Inter', fontSize: 14, color: textColor ?? AppColors.textPrimary)),
            const Spacer(),
            trailing ?? Icon(Icons.chevron_right, color: AppColors.textTertiary, size: 18),
          ],
        ),
      ),
    );
  }
}
