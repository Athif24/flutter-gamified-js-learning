import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../shared/themes/theme_provider.dart';
import '../../../../../core/utils/number_formatter.dart';
import 'leaderboard_rank_badge.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UserRankCard extends StatelessWidget {
  final BloomTheme t;
  final int rank;
  final int xp;
  const UserRankCard({
    super.key,
    required this.t,
    required this.rank,
    required this.xp,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Posisi Anda: ranking $rank, total XP $xp',
      child: Container(
        padding: EdgeInsets.all((24).w),
        decoration: BoxDecoration(
          color: t.bgSurface,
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
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Posisi Anda',
                  style: GoogleFonts.nunito(
                    color: t.textPrimary,
                    fontSize: (18).sp,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                ExcludeSemantics(
                  child: Icon(
                        Icons.local_fire_department_rounded,
                        size: (24).w,
                        color: t.warning,
                      )
                      .animate(onPlay: (c) => c.repeat(reverse: true))
                      .scale(
                        begin: const Offset(1, 1),
                        end: const Offset(1.15, 1.15),
                        duration: 1000.ms,
                      ),
                ),
              ],
            ),
            SizedBox(height: (16).w),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'RANKING',
                        style: GoogleFonts.nunito(
                          color: t.mutedText,
                          fontWeight: FontWeight.w800,
                          fontSize: (10).sp,
                          letterSpacing: (1.5).w,
                        ),
                      ),
                      SizedBox(height: (4).w),
                      Row(
                        children: [
                          Text(
                            '#$rank',
                            style: GoogleFonts.nunito(
                              color: t.textPrimary,
                              fontWeight: FontWeight.w900,
                              fontSize: (36).sp,
                            ),
                          ),
                          SizedBox(width: (8).w),
                          RankBadgeSmall(rank: rank, t: t),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'TOTAL XP',
                        style: GoogleFonts.nunito(
                          color: t.mutedText,
                          fontWeight: FontWeight.w800,
                          fontSize: (10).sp,
                          letterSpacing: (1.5).w,
                        ),
                      ),
                      SizedBox(height: (4).w),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              formatNumber(xp),
                              style: GoogleFonts.nunito(
                                color: t.textPrimary,
                                fontWeight: FontWeight.w900,
                                fontSize: (36).sp,
                              ),
                            ),
                          ),
                          SizedBox(width: (4).w),
                          Text(
                            'XP',
                            style: GoogleFonts.nunito(
                              color: t.mutedText,
                              fontWeight: FontWeight.w700,
                              fontSize: (12).sp,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
