import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../shared/themes/theme_provider.dart';
import '../../../../core/utils/number_formatter.dart';
import '../../data/models/profile_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProgressBlock extends StatelessWidget {
  final BloomTheme t;
  final String label, value, sub;
  final int pct;
  const ProgressBlock({
    super.key,
    required this.t,
    required this.label,
    required this.value,
    required this.pct,
    required this.sub,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all((12).w),
      decoration: BoxDecoration(
        color: t.bgSurface2.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular((16).w),
        border: Border.all(
          color: t.textPrimary.withValues(alpha: 0.15),
          width: (2).w,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                label,
                style: GoogleFonts.nunito(
                  color: t.textSecondary.withValues(alpha: 0.6),
                  fontSize: (12).sp,
                  fontWeight: FontWeight.w800,
                  letterSpacing: (0.5).w,
                ),
              ),
              const Spacer(),
              Text(
                value,
                style: GoogleFonts.nunito(
                  color: t.textPrimary,
                  fontSize: (14).sp,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          SizedBox(height: (8).w),
          Container(
            height: (8).w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular((4).w),
              border: Border.all(color: t.textPrimary.withValues(alpha: 0.15), width: (1).w),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular((3).w),
              child: LinearProgressIndicator(
                value: pct / 100.0,
                backgroundColor: t.bgSurface3,
                valueColor: AlwaysStoppedAnimation(t.primary),
                minHeight: (6).w,
              ),
            ),
          ),
          SizedBox(height: (4).w),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              sub,
              style: GoogleFonts.nunito(
                color: t.textHint,
                fontSize: (11).sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MiniStat extends StatelessWidget {
  final BloomTheme t;
  final IconData icon;
  final Color iconColor;
  final Color bgColor, borderColor;
  final String label, value;
  const MiniStat({
    super.key,
    required this.t,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    required this.borderColor,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all((10).w),
      decoration: BoxDecoration(
        color: t.bgSurface2.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular((12).w),
        border: Border.all(
          color: t.textPrimary.withValues(alpha: 0.15),
          width: (2).w,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: (32).w,
            height: (32).w,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular((8).w),
              border: Border.all(color: borderColor, width: (1).w),
            ),
            child: Center(
              child: ExcludeSemantics(child: Icon(icon, color: iconColor, size: (16).w)),
            ),
          ),
          SizedBox(width: (8).w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.nunito(
                      color: t.textSecondary.withValues(alpha: 0.55),
                      fontSize: (10).sp,
                      fontWeight: FontWeight.w700,
                      letterSpacing: (0.5).w,
                    ),
                  ),
                ),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.nunito(
                      color: t.textPrimary,
                      fontSize: (14).sp,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileLearningSummary extends StatelessWidget {
  final BloomTheme t;
  final ProfileModel profile;
  const ProfileLearningSummary({super.key, required this.t, required this.profile});

  @override
  Widget build(BuildContext context) {
    final courseRate = profile.coursesEnrolled > 0
        ? (profile.coursesCompleted / profile.coursesEnrolled * 100).round()
        : 0;
    final quizPassRate = profile.quizAttempts > 0
        ? (profile.quizPassed / profile.quizAttempts * 100).round()
        : 0;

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
              ExcludeSemantics(child: Icon(Icons.menu_book_rounded, color: t.primary, size: (20).w)),
              SizedBox(width: (8).w),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Text(
                    'Ringkasan Belajar',
                    maxLines: 1,
                    style: GoogleFonts.nunito(
                      color: t.textPrimary,
                      fontSize: (16).sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              SizedBox(width: (8).w),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: (10).w,
                  vertical: (4).w,
                ),
                decoration: BoxDecoration(
                  color: t.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular((50).w),
                  border: Border.all(
                    color: t.textPrimary.withValues(alpha: 0.35),
                    width: (1).w,
                  ),
                ),
                child: Text(
                  '${profile.lessonsCompleted} lesson selesai',
                  style: GoogleFonts.nunito(
                    color: t.primary,
                    fontSize: (11).sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: (16).w),
          ProgressBlock(
            t: t,
            label: 'Progres Course',
            value: '${profile.coursesCompleted}/${profile.coursesEnrolled}',
            pct: courseRate,
            sub: '$courseRate% course sudah dituntaskan',
          ),
          SizedBox(height: (12).w),
          ProgressBlock(
            t: t,
            label: 'Pass Rate Quiz',
            value: '${profile.quizPassed}/${profile.quizAttempts}',
            pct: quizPassRate,
            sub: '$quizPassRate% quiz berhasil dilalui',
          ),
          SizedBox(height: (16).w),
          LayoutBuilder(
            builder: (_, constraints) {
              final spacing = (12).w;
              final childWidth = (constraints.maxWidth - spacing) / 2;
              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: [
                  SizedBox(
                    width: childWidth,
                    child: MiniStat(
                      t: t,
                      icon: Icons.track_changes_rounded,
                      iconColor: t.success,
                      bgColor: t.success.withValues(alpha: 0.1),
                      borderColor: t.success.withValues(alpha: 0.3),
                      label: 'Skor Rata-rata',
                      value: '${profile.avgScore.round()}%',
                    ),
                  ),
                  SizedBox(
                    width: childWidth,
                    child: MiniStat(
                      t: t,
                      icon: Icons.emoji_events_rounded,
                      iconColor: t.warning,
                      bgColor: t.warning.withValues(alpha: 0.1),
                      borderColor: t.warning.withValues(alpha: 0.3),
                      label: 'Skor Terbaik',
                      value: '${profile.bestScore.round()}%',
                    ),
                  ),
                  SizedBox(
                    width: childWidth,
                    child: MiniStat(
                      t: t,
                      icon: Icons.check_circle_rounded,
                      iconColor: t.primary,
                      bgColor: t.primary.withValues(alpha: 0.1),
                      borderColor: t.primary.withValues(alpha: 0.3),
                      label: 'Quiz Attempt',
                      value: formatNumber(profile.quizAttempts),
                    ),
                  ),
                  SizedBox(
                    width: childWidth,
                    child: MiniStat(
                      t: t,
                      icon: Icons.menu_book_rounded,
                      iconColor: t.primary,
                      bgColor: t.primary.withValues(alpha: 0.1),
                      borderColor: t.textPrimary.withValues(alpha: 0.35),
                      label: 'Lesson Selesai',
                      value: formatNumber(profile.lessonsCompleted),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    ).animate().fadeIn(delay: 150.ms);
  }
}
