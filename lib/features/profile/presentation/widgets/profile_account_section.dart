import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileAccountSection extends ConsumerStatefulWidget {
  final BloomTheme t;
  final String email;
  final VoidCallback onChangePassword;
  final VoidCallback onLogout;

  const ProfileAccountSection({
    super.key,
    required this.t,
    required this.email,
    required this.onChangePassword,
    required this.onLogout,
  });

  @override
  ConsumerState<ProfileAccountSection> createState() =>
      ProfileAccountSectionState();
}

class ProfileAccountSectionState extends ConsumerState<ProfileAccountSection> {
  @override
  Widget build(BuildContext context) {
    final t = widget.t;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all((20).w),
      decoration: BoxDecoration(
        color: t.bgSurface,
        borderRadius: BorderRadius.circular((24).w),
        border: Border.all(color: t.textPrimary, width: (2).w),
        boxShadow: [
          BoxShadow(
            color: t.textPrimary,
            offset: Offset((3).w, (3).w),
            blurRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ExcludeSemantics(child: Icon(Icons.shield_rounded, color: t.success, size: (20).w)),
              SizedBox(width: (8).w),
              Text(
                'Akun & Keamanan',
                style: GoogleFonts.nunito(
                  color: t.textPrimary,
                  fontSize: (16).sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          SizedBox(height: (16).w),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all((12).w),
            decoration: BoxDecoration(
              color: t.bgSurface2.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular((16).w),
              border: Border.all(
                color: t.textPrimary.withValues(alpha: 0.15),
                width: (2).w,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: (40).w,
                  height: (40).w,
                  decoration: BoxDecoration(
                    color: t.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular((12).w),
                    border: Border.all(
                      color: t.textPrimary.withValues(alpha: 0.35),
                      width: (1).w,
                    ),
                  ),
                  child: ExcludeSemantics(child: Icon(
                    Icons.email_rounded,
                    color: t.primary,
                    size: (20).w,
                  )),
                ),
                SizedBox(width: (12).w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'EMAIL LOGIN',
                        style: GoogleFonts.nunito(
                          color: t.textSecondary.withValues(alpha: 0.55),
                          fontSize: (11).sp,
                          fontWeight: FontWeight.w700,
                          letterSpacing: (0.5).w,
                        ),
                      ),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          widget.email,
                          style: GoogleFonts.nunito(
                            color: t.textPrimary,
                            fontSize: (14).sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: (12).w),
          Column(
            children: [
              Semantics(
                button: true,
                label: 'Ubah password',
                child: SizedBox(
                  width: double.infinity,
                  child: Bounceable(
                    onTap: () {
                      widget.onChangePassword();
                    },
                  child: Container(
                    constraints: BoxConstraints(minHeight: (48).w),
                    padding: EdgeInsets.symmetric(vertical: (12).w),
                    decoration: BoxDecoration(
                      color: t.primary,
                      borderRadius: BorderRadius.circular((10).w),
                      border: Border.all(color: t.textPrimary, width: (2).w),
                      boxShadow: [
                        BoxShadow(
                          color: t.textPrimary,
                          offset: Offset((2).w, (2).w),
                          blurRadius: 0,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.lock_rounded,
                            color: t.primaryContent,
                            size: (16).w,
                          ),
                          SizedBox(width: (6).w),
                          Text(
                            'Ubah Password',
                            style: GoogleFonts.nunito(
                              color: t.primaryContent,
                              fontSize: (14).sp,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: (12).w),
              SizedBox(
                width: double.infinity,
                child: Semantics(
                  button: true,
                  label: 'Keluar dari aplikasi',
                  child: Bounceable(
                    onTap: () {
                      widget.onLogout();
                    },
                    child: Container(
                    constraints: BoxConstraints(minHeight: (48).w),
                    padding: EdgeInsets.symmetric(vertical: (12).w),
                    decoration: BoxDecoration(
                      color: t.error,
                      borderRadius: BorderRadius.circular((10).w),
                      border: Border.all(color: t.textPrimary, width: (2).w),
                      boxShadow: [
                        BoxShadow(
                          color: t.textPrimary,
                          offset: Offset((2).w, (2).w),
                          blurRadius: 0,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.logout_rounded,
                            color: t.bgPrimary,
                            size: (16).w,
                          ),
                          SizedBox(width: (6).w),
                            Text(
                              'Keluar',
                              style: GoogleFonts.nunito(
                                color: t.bgPrimary,
                                fontSize: (14).sp,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: (12).w),
          Text(
            'Untuk keamanan, ganti password secara berkala dan pastikan tidak '
            'menggunakan password yang sama dengan akun lain.',
            style: GoogleFonts.nunito(color: t.textHint, fontSize: (12).sp),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 300.ms);
  }
}
