import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StatCard extends StatelessWidget {
  final BloomTheme t;
  final IconData icon;
  final String value, label;
  final String? subtitle;
  final Color color;
  const StatCard({
    super.key,
    required this.t,
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all((16).w),
      decoration: BoxDecoration(
        color: Color.alphaBlend(color.withValues(alpha: 0.08), t.bgSurface),
        borderRadius: BorderRadius.circular((16).w),
        border: Border.all(
          color: t.textPrimary,
          width: (2).w,
        ),
        boxShadow: [
          BoxShadow(
            color: t.textPrimary,
            offset: Offset(
              (3).w,
              (3).w,
            ),
            blurRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: (40).w,
            height: (40).w,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular((12).w),
              border: Border.all(
                color: color.withValues(alpha: 0.4),
                width: (2).w,
              ),
            ),
            child: Center(
              child: ExcludeSemantics(child: Icon(icon, color: color, size: (20).w)),
            ),
          ),
          SizedBox(height: (12).w),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              label,
              style: GoogleFonts.nunito(
                color: t.mutedText,
                fontSize: (11).sp,
                fontWeight: FontWeight.w700,
                letterSpacing: (0.5).w,
              ),
            ),
          ),
          SizedBox(height: (2).w),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: GoogleFonts.nunito(
                color: t.textPrimary,
                fontSize: (20).sp,
                fontWeight: FontWeight.w900,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (subtitle != null) ...[
            SizedBox(height: (2).w),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Text(
                subtitle!,
                style: GoogleFonts.nunito(
                  color: t.textPrimary.withValues(alpha: 0.5),
                  fontSize: (11).sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
