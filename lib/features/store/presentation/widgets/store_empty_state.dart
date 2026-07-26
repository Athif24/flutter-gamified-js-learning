import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StoreEmptyState extends StatelessWidget {
  final BloomTheme t;
  final String emoji, title, subtitle;

  const StoreEmptyState({
    super.key,
    required this.t,
    required this.emoji,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              emoji,
              style: TextStyle(fontSize: (56).sp),
            ),
          ),
          SizedBox(height: (14).w),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              title,
              style: GoogleFonts.nunito(
                color: t.textPrimary,
                fontWeight: FontWeight.w700,
                fontSize: (16).sp,
              ),
            ),
          ),
          if (subtitle.isNotEmpty) ...[
            SizedBox(height: (6).w),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                subtitle,
                style: GoogleFonts.nunito(
                  color: t.mutedText,
                  fontSize: (13).sp,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ],
      ),
    );
  }
}