import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../shared/themes/theme_provider.dart';
import '../../../../core/utils/number_formatter.dart';
import '../../data/models/achievement_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HeroCard extends StatelessWidget {
  final BloomTheme t;
  final XpModel xp;
  final StreakModel? streak;
  final LivesModel? lives;
  final String name;
  const HeroCard({
    super.key,
    required this.t,
    required this.xp,
    this.streak,
    this.lives,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.all((24).w),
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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      'Progress Kamu',
                      style: GoogleFonts.nunito(
                        color: t.primaryContent.withValues(alpha: 0.8),
                        fontSize: (14).sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: (8).w,
                      vertical: (4).w,
                    ),
                    decoration: BoxDecoration(
                      color: t.primaryContent.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular((50).w),
                      border: Border.all(
                        color: t.textPrimary,
                        width: (1.5).w,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ExcludeSemantics(
                          child: Icon(
                            Icons.military_tech_rounded,
                            color: t.primaryContent,
                            size: (12).w,
                          ),
                        ),
                        SizedBox(width: (4).w),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            xp.levelTitle,
                            style: GoogleFonts.nunito(
                              color: t.primaryContent,
                              fontWeight: FontWeight.w800,
                              fontSize: (11).sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  name,
                  style: GoogleFonts.nunito(
                    color: t.primaryContent,
                    fontSize: (24).sp,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              SizedBox(height: (12).w),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      ExcludeSemantics(
                        child: Icon(
                          Icons.bolt_rounded,
                          color: t.primaryContent.withValues(alpha: 0.8),
                          size: (16).w,
                        ),
                      ),
                      SizedBox(width: (6).w),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          '${formatNumber(xp.totalXp)} XP',
                          style: GoogleFonts.nunito(
                            color: t.primaryContent.withValues(alpha: 0.8),
                            fontWeight: FontWeight.w800,
                            fontSize: (14).sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Flexible(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              xp.nextLevelTitle != null
                                  ? '${formatNumber(xp.xpToNextLevel)} XP lagi menuju ${xp.nextLevelTitle}'
                                  : 'Max level!',
                              style: GoogleFonts.nunito(
                                color: t.primaryContent.withValues(alpha: 0.8),
                                fontSize: (12).sp,
                              ),
                            ),
                          ),
                        ),
                        if (xp.nextLevelTitle != null)
                          Padding(
                            padding: EdgeInsets.only(left: (4).w),
                            child: ExcludeSemantics(
                              child: Icon(
                                Icons.chevron_right,
                                color: t.primaryContent.withValues(alpha: 0.8),
                                size: (14).w,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: (6).w),
              Container(
                height: (24).w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular((12).w),
                  border: Border.all(
                    color: t.border.withValues(alpha: 120 / 255),
                    width: (2).w,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: t.border.withValues(alpha: 75 / 255),
                      offset: Offset((1).w, (1).w),
                      blurRadius: 0,
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular((10).w),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: xp.progress),
                    duration: const Duration(milliseconds: 1000),
                    curve: Curves.easeOutCubic,
                    builder: (_, value, __) => LinearProgressIndicator(
                      value: value,
                      backgroundColor: t.bgSurface3,
                      valueColor: AlwaysStoppedAnimation(t.primary),
                      minHeight: (20).w,
                    ),
                  ),
                ),
              ),
              SizedBox(height: (8).w),
              Row(
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      xp.levelTitle,
                      style: GoogleFonts.nunito(
                        color: t.primaryContent.withValues(alpha: 0.8),
                        fontSize: (12).sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const Spacer(),
                  if (xp.nextLevelTitle != null)
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        xp.nextLevelTitle!,
                        style: GoogleFonts.nunito(
                          color: t.primaryContent.withValues(alpha: 0.8),
                          fontSize: (12).sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                ],
              ),

              SizedBox(height: (12).w),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  vertical: (12).w,
                  horizontal: (16).w,
                ),
                decoration: BoxDecoration(
                  color: t.bgSurface.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular((16).w),
                  border: Border.all(
                    color: t.textPrimary.withValues(alpha: 0.5),
                    width: (2).w,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          ExcludeSemantics(
                            child: Container(
                              width: (28).w,
                              height: (28).w,
                              decoration: BoxDecoration(
                                color: t.warning.withValues(alpha: 0.15),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: t.warning.withValues(alpha: 0.3),
                                  width: (1.5).w,
                                ),
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.local_fire_department_rounded,
                                  color: t.warning,
                                  size: (16).w,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: (8).w),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              '${streak?.currentStreak ?? 0}',
                              style: GoogleFonts.nunito(
                                color: t.primaryContent,
                                fontSize: (18).sp,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              'HARI STREAK',
                              style: GoogleFonts.nunito(
                                color: t.primaryContent.withValues(alpha: 0.8),
                                fontSize: (10).sp,
                                fontWeight: FontWeight.w700,
                                letterSpacing: (0.5).w,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: (1).w,
                      height: (40).w,
                      color: t.textPrimary.withValues(alpha: 0.2),
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          ExcludeSemantics(
                            child: Container(
                              width: (32).w,
                              height: (32).w,
                              decoration: BoxDecoration(
                                color: t.info.withValues(alpha: 0.15),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: t.info.withValues(alpha: 0.3),
                                  width: (1.5).w,
                                ),
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.diamond_rounded,
                                  color: t.info,
                                  size: (16).w,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: (8).w),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              formatNumber(xp.jewels),
                              style: GoogleFonts.nunito(
                                color: t.primaryContent,
                                fontSize: (18).sp,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              'JEWELS',
                              style: GoogleFonts.nunito(
                                color: t.primaryContent.withValues(alpha: 0.8),
                                fontSize: (10).sp,
                                fontWeight: FontWeight.w700,
                                letterSpacing: (0.5).w,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: (1).w,
                      height: (40).w,
                      color: t.textPrimary.withValues(alpha: 0.2),
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          ExcludeSemantics(
                            child: Container(
                              width: (32).w,
                              height: (32).w,
                              decoration: BoxDecoration(
                                color: t.error.withValues(alpha: 0.15),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: t.error.withValues(alpha: 0.3),
                                  width: (1.5).w,
                                ),
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.favorite_rounded,
                                  color: t.error,
                                  size: (16).w,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: (8).w),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              '${lives?.current ?? 0}',
                              style: GoogleFonts.nunito(
                                color: t.primaryContent,
                                fontSize: (18).sp,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              'LIVES',
                              style: GoogleFonts.nunito(
                                color: t.primaryContent.withValues(alpha: 0.8),
                                fontSize: (10).sp,
                                fontWeight: FontWeight.w700,
                                letterSpacing: (0.5).w,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}