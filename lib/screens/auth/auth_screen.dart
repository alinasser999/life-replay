import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/press_feedback.dart';
import '../../providers/auth_provider.dart';
import '../../providers/locale_provider.dart';
import '../../services/ui_feedback.dart';
import '../../l10n/app_localizations.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _loading = false;
  bool _showEmailForm = false;
  String? _errorMessage;
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _signIn(String method) async {
    setState(() {
      _loading = true;
      _errorMessage = null;
    });
    try {
      final auth = context.read<AuthProvider>();
      if (method == 'apple') await auth.signInWithApple();
      if (method == 'google') await auth.signInWithGoogle();
      if (method == 'guest') await auth.signInAnonymously();
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed('/onboarding');
    } catch (e) {
      if (!mounted) return;
      final msg = 'Sign in failed. Please try again.';
      setState(() {
        _loading = false;
        _errorMessage = msg;
      });
      context.showToast(msg, isError: true);
    }
  }

  Future<void> _signInWithEmail() async {
    final email = _emailCtrl.text.trim();
    final password = _passwordCtrl.text.trim();
    final locale = context.read<LocaleProvider>();
    final s = (String key) => AppStrings.of(key, locale.locale.languageCode);
    if (email.isEmpty || password.isEmpty) {
      context.showToast(s('enter_email_password'), isError: true);
      return;
    }
    setState(() { _loading = true; _errorMessage = null; });
    try {
      await context.read<AuthProvider>().signInWithEmail(email, password);
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed('/onboarding');
    } catch (e) {
      if (!mounted) return;
      setState(() { _loading = false; _errorMessage = s('sign_in_failed'); });
    }
  }

  Future<void> _signUpWithEmail() async {
    final email = _emailCtrl.text.trim();
    final password = _passwordCtrl.text.trim();
    final locale = context.read<LocaleProvider>();
    final s = (String key) => AppStrings.of(key, locale.locale.languageCode);
    if (email.isEmpty || password.isEmpty) {
      context.showToast(s('enter_email_password'), isError: true);
      return;
    }
    if (password.length < 6) {
      context.showToast(s('password_min'), isError: true);
      return;
    }
    setState(() { _loading = true; _errorMessage = null; });
    try {
      await context.read<AuthProvider>().signUpWithEmail(email, password);
      if (!mounted) return;
      context.showToast(s('account_created'));
      Navigator.of(context).pushReplacementNamed('/onboarding');
    } catch (e) {
      if (!mounted) return;
      setState(() { _loading = false; _errorMessage = s('could_not_create_account'); });
    }
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.watch<LocaleProvider>();
    final s = (String key) => AppStrings.of(key, locale.locale.languageCode);
    return Scaffold(
      backgroundColor: context.colorBg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const Spacer(flex: 2),
              const _NileLogo(),
              const SizedBox(height: 24),
              Text(s('app_name'), style: AppTypography.displayLarge),
              const SizedBox(height: 12),
              Text(
                s('auth_subtitle'),
                textAlign: TextAlign.center,
                style: AppTypography.bodyLarge.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              if (_errorMessage != null) ...[
                const SizedBox(height: 16),
                _ErrorBanner(message: _errorMessage!),
              ],
              const Spacer(),
              if (_showEmailForm)
                _buildEmailForm(s)
              else ...[
                _SocialButton(
                  label: s('continue_apple'),
                  icon: Icons.apple,
                  onTap: _loading ? null : () => _signIn('apple'),
                  isLoading: _loading,
                ),
                const SizedBox(height: 12),
                _SocialButton(
                  label: s('continue_google'),
                  icon: Icons.g_mobiledata,
                  onTap: _loading ? null : () => _signIn('google'),
                  isLoading: _loading,
                ),
                const SizedBox(height: 12),
                _SocialButton(
                  label: s('continue_guest'),
                  icon: Icons.person_outline,
                  onTap: _loading ? null : () => _signIn('guest'),
                  isSecondary: true,
                  isLoading: _loading,
                ),
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: () => setState(() { _showEmailForm = true; _errorMessage = null; }),
                  child: Text(
                    s('sign_in_email'),
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.primary,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
              const Spacer(),
              _PrivacyFooter(s: s),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmailForm(String Function(String) s) {
    return Column(
      children: [
        TextField(
          controller: _emailCtrl,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            hintText: 'Email',
            filled: true,
            fillColor: AppColors.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(RadiusTokens.md),
              borderSide: BorderSide(color: AppColors.glassBorder),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
          style: const TextStyle(fontFamily: 'Inter', fontSize: 14),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _passwordCtrl,
          obscureText: true,
          decoration: InputDecoration(
            hintText: 'Password',
            filled: true,
            fillColor: AppColors.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(RadiusTokens.md),
              borderSide: BorderSide(color: AppColors.glassBorder),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
          style: const TextStyle(fontFamily: 'Inter', fontSize: 14),
        ),
        const SizedBox(height: 16),
        _SocialButton(
          label: 'Sign In',
          icon: Icons.email_outlined,
          onTap: _loading ? null : _signInWithEmail,
          isLoading: _loading,
        ),
        const SizedBox(height: 8),
        _SocialButton(
          label: 'Create Account',
          icon: Icons.person_add_outlined,
          onTap: _loading ? null : _signUpWithEmail,
          isSecondary: true,
          isLoading: _loading,
        ),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: () => setState(() { _showEmailForm = false; _errorMessage = null; }),
          child: Text(
            'Back to social sign in',
            style: AppTypography.bodySmall.copyWith(
              color: AppColors.primary,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  final String message;
  const _ErrorBanner({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.errorLight,
        borderRadius: BorderRadius.circular(RadiusTokens.md),
        border: Border.all(
          color: AppColors.error.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: AppColors.error, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 13,
                color: AppColors.error,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NileLogo extends StatelessWidget {
  const _NileLogo();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.15),
            blurRadius: 24,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: CustomPaint(
        painter: _AuthLogoPainter(),
      ),
    );
  }
}

class _AuthLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final glow = Paint()
      ..color = AppColors.primary.withValues(alpha: 0.1)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 16);
    canvas.drawCircle(center, size.width / 2.4, glow);

    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = AppColors.primary;
    canvas.drawCircle(center, size.width / 2.8, ring);

    final dot = Paint()..color = AppColors.primary;
    canvas.drawCircle(center, 4, dot);

    final dot2 = Paint()..color = AppColors.accentGold;
    canvas.drawCircle(
      Offset(center.dx + 12, center.dy - 8),
      2.5,
      dot2,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SocialButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback? onTap;
  final bool isSecondary;
  final bool isLoading;

  const _SocialButton({
    required this.label,
    required this.icon,
    this.onTap,
    this.isSecondary = false,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: PressScale(
        onTap: isLoading ? null : onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: isSecondary ? AppColors.bg : AppColors.surface,
            borderRadius: BorderRadius.circular(RadiusTokens.md),
            border: Border.all(color: AppColors.glassBorder),
            boxShadow: AppShadows.card,
          ),
          curve: Curves.easeOutCubic,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isLoading)
                const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.primary,
                  ),
                )
              else ...[
                Icon(
                  icon,
                  color: isSecondary ? AppColors.textSecondary : AppColors.textPrimary,
                  size: 22,
                ),
                const SizedBox(width: 10),
                Text(
                  label,
                  style: AppTypography.labelLarge.copyWith(
                    color: isSecondary ? AppColors.textSecondary : AppColors.textPrimary,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _PrivacyFooter extends StatelessWidget {
  final String Function(String) s;
  const _PrivacyFooter({required this.s});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      borderRadius: RadiusTokens.md,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.lock_outline, size: 14, color: AppColors.textTertiary),
          const SizedBox(width: 6),
          Text(
            s('privacy_footer'),
            style: AppTypography.labelSmall.copyWith(
              color: AppColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }
}
