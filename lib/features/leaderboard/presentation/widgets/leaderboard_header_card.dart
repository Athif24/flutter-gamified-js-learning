import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HeaderCard extends StatelessWidget {
  final BloomTheme t;
  const HeaderCard({
    super.key,
    required this.t,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Header Leaderboard',
      child: Container(
        padding: EdgeInsets.all((16).w),
        decoration: BoxDecoration(
          color: t.primary,
          borderRadius: BorderRadius.circular((24).w),
          border: Border.all(
            color: t.textPrimary,
            width: (2).w,
          ),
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
                ExcludeSemantics(
                  child: Icon(
                    Icons.emoji_events_rounded,
                    color: t.primaryContent,
                    size: (32).w,
                  ),
                ),
                SizedBox(width: (8).w),
                Text(
                  'Leaderboard',
                  style: GoogleFonts.nunito(
                    color: t.primaryContent,
                    fontSize: (24).sp,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
            SizedBox(height: (4).w),
            Padding(
              padding: EdgeInsets.only(left: (4).w),
              child: Text(
                'Lihat peringkat Anda dan kompetisi dengan pemain lain',
                style: GoogleFonts.nunito(
                  color: t.primaryContent.withValues(alpha: 0.8),
                  fontSize: (14).sp,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
