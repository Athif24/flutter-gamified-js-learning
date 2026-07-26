import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../shared/themes/theme_provider.dart';
import 'leaderboard_helpers.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RankBadgeSmall extends StatelessWidget {
  final int rank;
  final BloomTheme t;
  const RankBadgeSmall({
    super.key,
    required this.rank,
    required this.t,
  });

  bool get _isTop3 => rank >= 1 && rank <= 3;

  Color get _bg {
    if (rank == 1) return const Color(0xFFFFD600);
    if (rank == 2) return const Color(0xFFC8C8C8);
    if (rank == 3) return const Color(0xFFFF7A00);
    return t.bgSurface2;
  }

  Color get _fg {
    if (rank == 1) return const Color(0xFF78350F);
    if (rank == 2) return const Color(0xFF475569);
    if (rank == 3) return const Color(0xFF7C2D12);
    return t.mutedText;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: (10).w,
        vertical: (4).w,
      ),
      decoration: BoxDecoration(
        color: _bg,
        borderRadius: BorderRadius.circular((6).w),
        border: _isTop3
            ? Border.all(
                color: _fg.withValues(alpha: 0.3),
                width: (1).w,
              )
            : Border.all(
                color: t.border,
                width: (1).w,
              ),
        boxShadow: _isTop3
            ? [BoxShadow(
                color: _bg,
                offset: Offset(
                  (2).w,
                  (2).w,
                ),
                blurRadius: 0,
              )]
            : null,
      ),
      child: Text(
        fmtCompact(rank),
        style: GoogleFonts.nunito(
          color: _fg,
          fontWeight: FontWeight.w900,
          fontSize: (12).sp,
        ),
      ),
    );
  }
}
