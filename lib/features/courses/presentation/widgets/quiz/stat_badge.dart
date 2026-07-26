import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
enum StatBadgeVariant { standard, neoBru }

class StatBadge extends StatelessWidget {
  final BloomTheme t;
  final String emoji;
  final String value, label;
  final Color color;
  final int delay;
  final StatBadgeVariant variant;

  const StatBadge({
    super.key,
    required this.t,
    required this.emoji,
    required this.value,
    required this.label,
    required this.color,
    this.delay = 0,
    this.variant = StatBadgeVariant.standard,
  });

  @override
  Widget build(BuildContext context) {
    if (variant == StatBadgeVariant.neoBru) {
      return _buildNeoBru(context);
    }
    return Column(
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(emoji, style: TextStyle(fontSize: (18).sp)),
                SizedBox(width: (4).w),
                Text(
                  value,
                  style: GoogleFonts.nunito(
                    color: color,
                    fontSize: (18).sp,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
            SizedBox(height: (4).w),
            Text(
              label.toUpperCase(),
              style: GoogleFonts.nunito(
                color: t.mutedText,
                fontSize: (10).sp,
                fontWeight: FontWeight.w900,
                letterSpacing: (1.5).w,
              ),
            ),
          ],
        )
        .animate()
        .fadeIn(delay: Duration(milliseconds: delay))
        .scale(begin: const Offset(0.6, 0.6));
  }

  Widget _buildNeoBru(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: (5).w),
      padding: EdgeInsets.symmetric(
        horizontal: (14).w,
        vertical: (10).w,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular((10).w),
        border: Border.all(color: t.textPrimary.withValues(alpha: 0.75), width: 2),
        boxShadow: [
          BoxShadow(
            color: t.textPrimary.withValues(alpha: 0.7),
            offset: Offset((3).w, (3).w),
            blurRadius: 0,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: TextStyle(fontSize: (18).sp)),
          SizedBox(height: (3).w),
          Text(
            value,
            style: GoogleFonts.nunito(
              color: color,
              fontSize: (19).sp,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.nunito(
              color: t.textSecondary,
              fontSize: (9).sp,
              fontWeight: FontWeight.w700,
              letterSpacing: (0.6).w,
            ),
          ),
        ],
      ),
    );
  }
}
