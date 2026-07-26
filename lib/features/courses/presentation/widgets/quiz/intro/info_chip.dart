import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class InfoChip extends StatelessWidget {
  final BloomTheme t;
  final IconData icon;
  final String label;
  final Color color;

  const InfoChip(this.t, this.icon, this.label, this.color, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: (14).w,
        vertical: (7).w,
      ),
      decoration: BoxDecoration(
        color: t.bgSurface2,
        borderRadius: BorderRadius.circular((50).w),
        border: Border.all(color: t.border, width: (1).w),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: (16).w, color: color),
          SizedBox(width: (6).w),
          Text(
            label,
            style: GoogleFonts.nunito(
              color: t.textPrimary,
              fontSize: (12).sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}