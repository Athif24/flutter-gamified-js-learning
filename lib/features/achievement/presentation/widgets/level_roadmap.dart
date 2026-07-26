import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';import '../../../../shared/themes/theme_provider.dart';
import '../../../../core/utils/number_formatter.dart';
import '../../data/models/achievement_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LevelRoadmap extends ConsumerWidget {
  final List<LevelModel> levels;
  final int xpTotal;

  const LevelRoadmap({super.key, required this.levels, required this.xpTotal});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(currentThemeProvider);
    final sorted = List<LevelModel>.from(levels)
      ..sort((a, b) => a.requiredXp.compareTo(b.requiredXp));

    final currentLevelIdx = sorted.lastIndexWhere(
      (l) => l.requiredXp <= xpTotal,
    );

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all((20).w),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ExcludeSemantics(
                child: Icon(
                  Icons.map_rounded,
                  color: t.primary,
                  size: (20).w,
                ),
              ),
              SizedBox(width: (8).w),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  'Peta Level',
                  style: GoogleFonts.nunito(
                    color: t.textPrimary,
                    fontSize: (16).sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const Spacer(),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  '${currentLevelIdx + 1} / ${sorted.length} level',
                  style: GoogleFonts.nunito(
                    color: t.mutedText,
                    fontSize: (14).sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: (20).w),
          ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.4,
            ),
            child: SingleChildScrollView(
              child: Stack(
                children: [
                  Positioned(
                    left: (26).w,
                    top: (16).w,
                    bottom: (16).w,
                    child: Container(
                      width: (2).w,
                      color: t.border.withValues(alpha: 25 / 255),
                    ),
                  ),
                  Column(
                    children: sorted.asMap().entries.map((entry) {
                      final i = entry.key;
                      final level = entry.value;
                      final nextLevel = i + 1 < sorted.length
                          ? sorted[i + 1]
                          : null;
                      final isPassed = i < currentLevelIdx;
                      final isCurrent = i == currentLevelIdx;
                      final isLocked = i > currentLevelIdx;

                      final xpInLevel = xpTotal - level.requiredXp;
                      final xpNeeded = nextLevel != null
                          ? nextLevel.requiredXp - level.requiredXp
                          : 0;
                      final pct = isCurrent && nextLevel != null
                          ? (xpInLevel / xpNeeded).clamp(0.0, 1.0)
                          : 0.0;

                      final outerCard = Container(
                        margin: EdgeInsets.only(
                          bottom: i < sorted.length - 1
                              ? (12).w
                              : 0,
                        ),
                        padding: EdgeInsets.all((16).w),
                        decoration: BoxDecoration(
                          color: isCurrent
                              ? t.primary.withValues(alpha: 12 / 255)
                              : isPassed
                              ? t.success.withValues(alpha: 12 / 255)
                              : t.bgSurface2.withValues(alpha: 76 / 255),
                          borderRadius: BorderRadius.circular(
                            (16).w,
                          ),
                          border: Border.all(
                            color: isCurrent
                                ? t.primary
                                : isPassed
                                ? t.success.withValues(alpha: 102 / 255)
                                : t.border.withValues(alpha: 25 / 255),
                            width: (2).w,
                          ),
                          boxShadow: isCurrent
                              ? [
                                  BoxShadow(
                                    color: t.primary.withValues(
                                      alpha: 76 / 255,
                                    ),
                                    offset: Offset(
                                      (3).w,
                                      (3).w,
                                    ),
                                    blurRadius: 0,
                                  ),
                                ]
                              : null,
                        ),
                        child: IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: (28).w,
                                child: Column(
                                  children: [
                                    SizedBox(height: (2).w),
                                    Container(
                                      width: (28).w,
                                      height: (28).w,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: isPassed
                                            ? t.success
                                            : isCurrent
                                            ? t.primary
                                            : t.bgSurface2,
                                        border: Border.all(
                                          color: isPassed
                                              ? t.success
                                              : isCurrent
                                              ? t.primary
                                              : t.border.withValues(
                                                  alpha: 50 / 255,
                                                ),
                                          width: (2).w,
                                        ),
                                      ),
                                      child: Center(
                                        child: isPassed
                                            ? ExcludeSemantics(
                                                child: Icon(
                                                  Icons.check_rounded,
                                                  color: t.primaryContent,
                                                  size: (16).w,
                                                ),
                                              )
                                            : isCurrent
                                            ? ExcludeSemantics(
                                                child: Icon(
                                                  Icons.star_rounded,
                                                  color: t.primaryContent,
                                                  size: (14).w,
                                                ),
                                              )
                                            : ExcludeSemantics(
                                                child: Icon(
                                                  Icons.lock_rounded,
                                                  color: t.mutedText.withValues(
                                                    alpha: 100 / 255,
                                                  ),
                                                  size: (14).w,
                                                ),
                                              ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: (16).w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Wrap(
                                      spacing: (8).w,
                                      runSpacing: (4).w,
                                      crossAxisAlignment:
                                          WrapCrossAlignment.center,
                                      children: [
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            FittedBox(
                                              fit: BoxFit.scaleDown,
                                              child: Text(
                                                level.name,
                                                style: GoogleFonts.nunito(
                                                  color: isCurrent
                                                      ? t.primary
                                                      : isPassed
                                                      ? t.success
                                                      : t.mutedText.withValues(
                                                          alpha: 127 / 255,
                                                        ),
                                                  fontWeight: FontWeight.w800,
                                                  fontSize: (14).sp,
                                                ),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                            if (isCurrent) ...[
                                              SizedBox(
                                                width: (8).w,
                                              ),
                                              Container(
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: (8).w,
                                                    vertical: (2).w,
                                                  ),
                                                decoration: BoxDecoration(
                                                  color: t.primary.withValues(
                                                    alpha: 25 / 255,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        (50).w,
                                                      ),
                                                  border: Border.all(
                                                    color: t.primary.withValues(
                                                      alpha: 100 / 255,
                                                    ),
                                                  ),
                                                ),
                                                  child: FittedBox(
                                                  fit: BoxFit.scaleDown,
                                                  child: Text(
                                                    'SEKARANG',
                                                    style: GoogleFonts.nunito(
                                                      color: t.primary,
                                                      fontSize: (10).sp,
                                                      fontWeight:
                                                          FontWeight.w900,
                                                      letterSpacing: (0.5).w,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                            if (isPassed) ...[
                                              SizedBox(
                                                width: (8).w,
                                              ),
                                              Container(
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: (8).w,
                                                    vertical: (2).w,
                                                  ),
                                                decoration: BoxDecoration(
                                                  color: t.success.withValues(
                                                    alpha: 25 / 255,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        (50).w,
                                                      ),
                                                  border: Border.all(
                                                    color: t.success.withValues(
                                                      alpha: 100 / 255,
                                                    ),
                                                  ),
                                                ),
                                                  child: FittedBox(
                                                  fit: BoxFit.scaleDown,
                                                  child: Text(
                                                    'SELESAI',
                                                    style: GoogleFonts.nunito(
                                                      color: t.success,
                                                      fontSize: (10).sp,
                                                      fontWeight:
                                                          FontWeight.w900,
                                                      letterSpacing: (0.5).w,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            ExcludeSemantics(
                                              child: Icon(
                                                Icons.bolt_rounded,
                                                color: t.warning,
                                                size: (14).w,
                                              ),
                                            ),
                                            SizedBox(
                                              width: (4).w,
                                            ),
                                            FittedBox(
                                              fit: BoxFit.scaleDown,
                                              child: Text(
                                                '${formatNumber(level.requiredXp)} XP',
                                                style: GoogleFonts.nunito(
                                                  color: t.mutedText,
                                                  fontSize: (11).sp,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                            ),
                                            if (level.rewardJewels > 0) ...[
                                              SizedBox(
                                                width: (8).w,
                                              ),
                                              FittedBox(
                                                fit: BoxFit.scaleDown,
                                                child: Text(
                                                  '+${level.rewardJewels}',
                                                  style: GoogleFonts.nunito(
                                                    color: t.info,
                                                    fontSize: (11).sp,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(
                                                width: (2).w,
                                              ),
                                              ExcludeSemantics(
                                                child: Icon(
                                                  Icons.diamond_rounded,
                                                  color: t.info,
                                                  size: (14).w,
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                      ],
                                    ),
                                    if (isCurrent && nextLevel != null) ...[
                                      SizedBox(height: (8).w),
                                      Container(
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: t.border.withValues(
                                              alpha: 50 / 255,
                                            ),
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            (4).w,
                                          ),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            (3).w,
                                          ),
                                          child: LinearProgressIndicator(
                                            value: pct,
                                            backgroundColor: t.bgSurface3,
                                            valueColor: AlwaysStoppedAnimation(
                                              t.primary,
                                            ),
                                            minHeight: (8).w,
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: (4).w),
                                      FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Text(
                                          '${xpInLevel.clamp(0, 999999)} / $xpNeeded XP dalam level ini',
                                          style: GoogleFonts.nunito(
                                            color: t.mutedText,
                                            fontSize: (10).sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ).animate().fadeIn(delay: Duration(milliseconds: 60 * i));

                      if (isLocked) return Opacity(opacity: 0.6, child: outerCard);
                      return outerCard;
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}