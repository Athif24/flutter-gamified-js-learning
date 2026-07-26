import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class HeaderBanner extends StatelessWidget {
  final int courseCount;
  final BloomTheme t;
  const HeaderBanner({super.key, required this.courseCount, required this.t});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        (16).w,
        (12).w,
        (16).w,
        0,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: t.primary,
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
        child: Padding(
          padding: EdgeInsets.all((24).w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.menu_book,
                    size: (24).w,
                    color: t.primaryContent,
                  ),
                  SizedBox(width: (8).w),
                  Expanded(
                    child: Text(
                      'Pilih Kursusmu',
                      style: GoogleFonts.nunito(
                        color: t.primaryContent,
                        fontSize: (22).sp,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: (6).w),
              Text(
                'Mulai perjalanan belajarmu dan kuasai skill baru!',
                style: GoogleFonts.nunito(
                  color: t.primaryContent.withValues(alpha: 0.8),
                  fontSize: (13).sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: (14).w),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: (14).w,
                  vertical: (7).w,
                ),
                decoration: BoxDecoration(
                  color: t.primaryContent.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular((16).w),
                  border: Border.all(color: t.textPrimary, width: (2).w),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.auto_awesome,
                      size: (16).w,
                      color: t.primaryContent.withValues(alpha: 0.9),
                    ),
                    SizedBox(width: (6).w),
                    Text(
                      '$courseCount Kursus Tersedia',
                      style: GoogleFonts.nunito(
                        color: t.primaryContent.withValues(alpha: 0.9),
                        fontSize: (12).sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
