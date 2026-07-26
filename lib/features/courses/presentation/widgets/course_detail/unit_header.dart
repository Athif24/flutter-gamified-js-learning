import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class UnitHeader extends StatelessWidget {
  final String name;
  final BloomTheme t;
  final bool compact;
  const UnitHeader({
    super.key,
    required this.name,
    required this.t,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: compact ? (48).w : (72).w,
      child: Row(
        children: [
          const Expanded(child: SizedBox()),
          Expanded(
            flex: 3,
            child: Divider(
              height: (16).w,
              color: t.border.withValues(alpha: 0.15),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: (12).w),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: (14).w,
                vertical: (5).w,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular((50).w),
                border: Border.all(
                  width: (2).w,
                  color: t.textPrimary,
                ),
                color: t.bgSurface2,
                boxShadow: [
                  BoxShadow(
                    color: t.textPrimary,
                    offset: Offset((3).w, (3).w),
                    blurRadius: 0,
                  ),
                ],
              ),
              child: Text(
                name.toUpperCase(),
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.nunito(
                  color: t.mutedText,
                  fontSize: (11).sp,
                  fontWeight: FontWeight.w900,
                  letterSpacing: (1.5).w,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Divider(
              height: (16).w,
              color: t.border.withValues(alpha: 0.15),
            ),
          ),
          const Expanded(child: SizedBox()),
        ],
      ),
    );
  }
}