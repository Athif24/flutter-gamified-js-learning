import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SectionHeader extends StatelessWidget {
  final BloomTheme t;
  final String title;
  final IconData icon;
  final String? count;
  const SectionHeader({
    super.key,
    required this.t,
    required this.title,
    required this.icon,
    this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ExcludeSemantics(child: Icon(icon, color: t.warning, size: (20).w)),
        SizedBox(width: (8).w),
        Text(
          title,
          style: GoogleFonts.nunito(
            color: t.textPrimary,
            fontSize: (16).sp,
            fontWeight: FontWeight.w800,
          ),
        ),
        if (count != null) ...[
          const Spacer(),
          Text(
            count!,
            style: GoogleFonts.nunito(
              color: t.textSecondary,
              fontSize: (13).sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ],
    );
  }
}
