import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class StartHereLabel extends StatelessWidget {
  final BloomTheme t;
  const StartHereLabel({super.key, required this.t});

  @override
  Widget build(BuildContext context) {
    return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: (12).w,
                vertical: (6).w,
              ),
              decoration: BoxDecoration(
                color: t.textPrimary,
                borderRadius: BorderRadius.circular((12).w),
                border: Border.all(color: t.textPrimary, width: (2).w),
              ),
              child: Text(
                'Mulai di sini!',
                style: GoogleFonts.nunito(
                  color: t.bgPrimary,
                  fontSize: (11).sp,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            Transform.translate(
              offset: Offset(0, (-6).w),
              child: Transform.rotate(
                angle: 0.7854,
                child: Container(width: (10).w, height: (10).w, color: t.textPrimary),
              ),
            ),
          ],
        )
        .animate(onPlay: (c) => c.repeat(reverse: true))
        .moveY(duration: 1500.ms, begin: 0, end: -4);
  }
}