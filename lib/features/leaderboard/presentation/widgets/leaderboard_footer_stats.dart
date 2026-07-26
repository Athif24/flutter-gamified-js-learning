import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../shared/themes/theme_provider.dart';
import '../../../../../core/utils/number_formatter.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FooterStats extends StatelessWidget {
  final BloomTheme t;
  final int total;
  final int topXp;
  final int? myRank;
  const FooterStats({
    super.key,
    required this.t,
    required this.total,
    required this.topXp,
    this.myRank,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label:
          'Statistik: $total pemain, Top XP $topXp${myRank != null ? ', ranking anda $myRank' : ''}',
      child: Container(
        padding: EdgeInsets.all((16).w),
        decoration: BoxDecoration(
          color: t.bgSurface,
          borderRadius: BorderRadius.circular((18).w),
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
        child: Row(
          children: [
            StatItem(
              t: t,
              label: 'Total Pemain',
              value: formatNumber(total),
              color: t.primary,
            ),
            StatItem(
              t: t,
              label: 'Top XP',
              value: formatNumber(topXp),
              color: t.success,
            ),
            if (myRank != null)
              StatItem(
                t: t,
                label: 'Ranking Anda',
                value: '#$myRank',
                color: t.info,
              ),
          ],
        ),
      ),
    );
  }
}

class StatItem extends StatelessWidget {
  final BloomTheme t;
  final String label;
  final String value;
  final Color color;
  const StatItem({
    super.key,
    required this.t,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
    child: Column(
      children: [
        Text(
          label,
          style: GoogleFonts.nunito(
            color: t.mutedText,
            fontWeight: FontWeight.w800,
            fontSize: (10).sp,
            letterSpacing: (1.5).w,
          ),
        ),
        SizedBox(height: (4).w),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            value,
            style: GoogleFonts.nunito(
              color: color,
              fontWeight: FontWeight.w900,
              fontSize: (20).sp,
            ),
          ),
        ),
      ],
    ),
  );
  }
}
