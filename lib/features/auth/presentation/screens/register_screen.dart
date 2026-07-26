import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../shared/themes/theme_provider.dart';
import '../../../../shared/widgets/game_3d_button.dart';
import '../providers/auth_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});
  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confCtrl = TextEditingController();
  bool _obscure = true;
  bool _obscureConf = true;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confCtrl.dispose();
    super.dispose();
  }


  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final ok = await ref
        .read(authProvider.notifier)
        .register(
          _nameCtrl.text.trim(),
          _emailCtrl.text.trim(),
          _passCtrl.text,
        );
    if (ok && mounted) {
      context.go('/onboarding');
    }
  }

  InputDecoration _inputDecoration(String hint, IconData icon, BloomTheme t) {
    return InputDecoration(
      hintText: hint,
      hintStyle: GoogleFonts.nunito(color: t.mutedText, fontSize: (13).sp),
      prefixIcon: ExcludeSemantics(child: Icon(icon, color: t.textPrimary, size: (20).w)),
      filled: true,
      fillColor: t.bgSurface2,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular((10).w),
        borderSide: BorderSide(color: t.textPrimary, width: (2).w),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular((10).w),
        borderSide: BorderSide(color: t.border, width: (2).w),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular((10).w),
        borderSide: BorderSide(color: t.primary, width: (2).w),
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: (16).w, vertical: (14).w),
    );
  }

  InputDecoration _passwordInputDecoration(BloomTheme t) {
    return _inputDecoration('••••••••', Icons.lock_outline, t);
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);
    final t = ref.watch(currentThemeProvider);

    return Scaffold(
      backgroundColor: t.bgPrimary,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: (24).w),
                child: Column(
                  children: [
                    const Spacer(flex: 2),
                    // Badge + logo
                    Center(
                      child:
                          Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: (12).w,
                                      vertical: (3).w,
                                    ),
                                    decoration: BoxDecoration(
                                      color: t.primary.withValues(alpha: 0.15),
                                      borderRadius: BorderRadius.circular((20).w),
                                      border: Border.all(
                                        color: t.primary.withValues(
                                          alpha: 0.35,
                                        ),
                                      ),
                                    ),
                                    child: Text(
                                      'Welcome to Bloom',
                                      style: GoogleFonts.nunito(
                                          fontSize: (12).sp,
                                        fontWeight: FontWeight.w600,
                                        color: t.textPrimary,
                                        letterSpacing: (0.5).w,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: (8).w),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        width: (44).w,
                                        height: (44).w,
                                        decoration: BoxDecoration(
                                          color: t.primary,
                                          borderRadius: BorderRadius.circular(
                                            (12).w,
                                          ),
                                          border: Border.all(
                                            color: t.textPrimary,
                                            width: (2).w,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: t.textPrimary,
                                              offset: Offset((2).w, (2).w),
                                              blurRadius: 0,
                                            ),
                                          ],
                                        ),
                                        child: ColorFiltered(
                                          colorFilter: ColorFilter.mode(t.primaryContent, BlendMode.srcIn),
                                          child: Image.asset(
                                            'assets/logo/logo_app.png',
                                            width: (22).w,
                                            height: (22).w,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: (10).w),
                                      Text(
                                        'Bloom',
                                        style: GoogleFonts.nunito(
                                          fontSize: (28).sp,
                                          fontWeight: FontWeight.w900,
                                          color: t.textPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              )
                              .animate()
                              .fadeIn(duration: 500.ms)
                              .scale(begin: const Offset(.8, .8)),
                    ),

                    SizedBox(height: (32).w),

                    // Form card — Neo Brutalism
                    Container(
                      padding: EdgeInsets.all((22).w),
                      decoration: BoxDecoration(
                        color: t.bgSurface,
                        borderRadius: BorderRadius.circular((10).w),
                        border: Border.all(color: t.textPrimary, width: (2).w),
                        boxShadow: [
                          BoxShadow(
                            color: t.textPrimary,
                            offset: Offset((3).w, (3).w),
                            blurRadius: 0,
                          ),
                        ],
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildField(
                              'Nama Lengkap',
                              _nameCtrl,
                              t,
                              icon: Icons.person_outline_rounded,
                              hint: 'Masukkan nama lengkap',
                              validator: (v) => (v == null || v.length < 3)
                                  ? 'Min. 3 karakter'
                                  : null,
                            ),
                            SizedBox(height: (14).w),
                            _buildField(
                              'Email',
                              _emailCtrl,
                              t,
                              icon: Icons.email_outlined,
                              hint: 'Masukkan email',
                              keyboardType: TextInputType.emailAddress,
                              validator: (v) => (v == null || !v.contains('@'))
                                  ? 'Email tidak valid'
                                  : null,
                            ),
                            SizedBox(height: (14).w),
                            _buildPasswordField(
                              'Password',
                              _passCtrl,
                              t,
                              _obscure,
                              () => setState(() => _obscure = !_obscure),
                              validator: (v) => (v == null || v.length < 6)
                                  ? 'Min. 6 karakter'
                                  : null,
                            ),
                            SizedBox(height: (14).w),
                            _buildPasswordField(
                              'Konfirmasi Password',
                              _confCtrl,
                              t,
                              _obscureConf,
                              () =>
                                  setState(() => _obscureConf = !_obscureConf),
                              validator: (v) => v != _passCtrl.text
                                  ? 'Password tidak cocok'
                                  : null,
                            ),

                            if (auth.error != null) ...[
                              SizedBox(height: (12).w),
                              Container(
                                width: double.infinity,
                                padding: EdgeInsets.all((12).w),
                                decoration: BoxDecoration(
                                  color: t.error.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular((10).w),
                                  border: Border.all(color: t.error, width: (2).w),
                                ),
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    auth.error!,
                                    style: GoogleFonts.nunito(
                                      color: t.error,
                                      fontSize: (12).sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ).animate().fadeIn().shakeX(),
                            ],

                            SizedBox(height: (20).w),

                            SizedBox(
                              width: double.infinity,
                              child: Game3DButton(
                                label: 'Daftar & Mulai Belajar',
                                color: t.primary,
                                shadowColor: t.textPrimary,
                                textColor: t.primaryContent,
                                horizontalPadding: (16).w,
                                isLoading: auth.isLoading,
                                onTap: auth.isLoading ? null : _submit,
                                child: auth.isLoading
                                    ? null
                                    : Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            'Daftar & Mulai Belajar',
                                            style: GoogleFonts.nunito(
                                              fontWeight: FontWeight.w800,
                                              fontSize: (14).sp,
                                              color: t.primaryContent,
                                            ),
                                          ),
                                          SizedBox(width: (8).w),
                                          Icon(
                                            Icons.rocket_launch_rounded,
                                            color: t.primaryContent,
                                            size: (16).w,
                                          ),
                                        ],
                                      ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ).animate().fadeIn(delay: 160.ms).slideY(begin: 0.1),
                    SizedBox(height: (12).w),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Sudah punya akun? ',
                          style: GoogleFonts.nunito(
                            color: t.mutedText,
                          fontSize: (14).sp,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          context.pop();
                        },
                        child: Text(
                          'Masuk',
                          style: GoogleFonts.nunito(
                            color: t.primary,
                            fontSize: (14).sp,
                              fontWeight: FontWeight.w800,
                              decoration: TextDecoration.underline,
                              decorationColor: t.primary,
                            ),
                          ),
                        ),
                      ],
                    ).animate().fadeIn(delay: 460.ms),
                    const Spacer(flex: 2),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField(
    String label,
    TextEditingController ctrl,
    BloomTheme t, {
    required IconData icon,
    required String hint,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
          Text(
            label,
            style: GoogleFonts.nunito(
              fontSize: (13).sp,
              fontWeight: FontWeight.w700,
              color: t.textPrimary,
            ),
          ),
          SizedBox(height: (8).w),
          TextFormField(
            controller: ctrl,
            keyboardType: keyboardType,
            style: GoogleFonts.nunito(color: t.textPrimary),
            decoration: _inputDecoration(hint, icon, t),
            validator: validator,
          ),
        ],
      );
    }

  Widget _buildPasswordField(
    String label,
    TextEditingController ctrl,
    BloomTheme t,
    bool obscure,
    VoidCallback toggle, {
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
          Text(
            label,
            style: GoogleFonts.nunito(
              fontSize: (13).sp,
              fontWeight: FontWeight.w700,
              color: t.textPrimary,
            ),
          ),
          SizedBox(height: (8).w),
          TextFormField(
            controller: ctrl,
            obscureText: obscure,
            style: GoogleFonts.nunito(color: t.textPrimary),
          decoration: _passwordInputDecoration(t).copyWith(
            suffixIcon: IconButton(
              icon: Icon(
                obscure
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: t.mutedText,
                size: (20).w,
              ),
              onPressed: () {
                toggle();
              },
            ),
          ),
          validator: validator,
        ),
      ],
    );
  }
}
