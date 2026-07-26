import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class EmptyState extends StatelessWidget {
  final BloomTheme t;
  const EmptyState({super.key, required this.t});

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: EdgeInsets.all((32).w),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: (80).w),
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
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.menu_book,
              size: (64).w,
              color: t.mutedText.withValues(alpha: 0.5),
            ),
            SizedBox(height: (16).w),
            Text(
              'Belum ada kursus nih',
              style: GoogleFonts.nunito(
                color: t.textPrimary.withValues(alpha: 0.6),
                fontWeight: FontWeight.w700,
                fontSize: (16).sp,
              ),
            ),
            SizedBox(height: (4).w),
            Text(
              'Sabar ya, admin lagi nyiapin kursus kece buat kamu!',
              style: GoogleFonts.nunito(
                color: t.mutedText,
                fontSize: (13).sp,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    ),
  );
}
