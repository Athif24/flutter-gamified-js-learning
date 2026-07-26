import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../shared/themes/theme_provider.dart';
import '../../../data/models/course_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HeaderCard extends StatelessWidget {
  final CourseModel course;
  final double progress;
  final int progressPct;
  final int completedUnits;
  final BloomTheme t;
  final bool isExpanded;
  final VoidCallback onToggle;
  const HeaderCard({
    super.key,
    required this.course,
    required this.progress,
    required this.progressPct,
    required this.completedUnits,
    required this.t,
    required this.isExpanded,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final cBg = t.primary;
    final cFg = t.primaryContent;

    return Container(
      margin: EdgeInsets.fromLTRB(
        (16).w,
        (12).w,
        (16).w,
        0,
      ),
      decoration: BoxDecoration(
        color: cBg,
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
      child: Padding(
        padding: EdgeInsets.all((24).w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Hero(
                    tag: 'course-title-${course.id}',
                    child: Material(
                      color: Colors.transparent,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          course.title,
                          style: GoogleFonts.nunito(
                            color: cFg,
                            fontSize: (24).sp,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: (8).w),
                GestureDetector(
                  onTap: onToggle,
                  child: CircleAvatar(
                    radius: (16).w,
                    backgroundColor: cFg.withValues(alpha: 0.15),
                    child: Icon(
                      isExpanded
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                      color: cFg,
                      size: (20).w,
                    ),
                  ),
                ),
              ],
            ),
            AnimatedCrossFade(
              duration: const Duration(milliseconds: 300),
              firstCurve: Curves.easeInOut,
              secondCurve: Curves.easeInOut,
              crossFadeState: isExpanded
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              firstChild: const SizedBox.shrink(),
              secondChild: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (course.description != null &&
                      course.description!.isNotEmpty) ...[
                    SizedBox(height: (4).w),
                    Text(
                      course.description!,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.nunito(
                        color: cFg.withValues(alpha: 0.8),
                        fontSize: (13).sp,
                      ),
                    ),
                  ],
                  SizedBox(height: (16).w),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      vertical: (12).w,
                      horizontal: MediaQuery.of(context).size.shortestSide >= 600
                          ? (32).w
                          : (16).w,
                    ),
                    decoration: BoxDecoration(
                      color: cFg.withValues(alpha: 0.15),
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
                              Container(
                                width: (32).w,
                                height: (32).w,
                                decoration: BoxDecoration(
                                  color: cFg.withValues(alpha: 0.15),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: cFg.withValues(alpha: 0.3),
                                    width: (1.5).w,
                                  ),
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.menu_book,
                                    color: cFg,
                                    size: (16).w,
                                  ),
                                ),
                              ),
                              SizedBox(height: (8).w),
                              Text(
                                '${course.totalLessons}',
                                style: GoogleFonts.nunito(
                                  color: cFg,
                                  fontSize: (18).sp,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              Text(
                                'LESSON',
                                style: GoogleFonts.nunito(
                                  color: cFg.withValues(alpha: 0.8),
                                  fontSize: (10).sp,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: (0.5).w,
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
                              Container(
                                width: (32).w,
                                height: (32).w,
                                decoration: BoxDecoration(
                                  color: cFg.withValues(alpha: 0.15),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: cFg.withValues(alpha: 0.3),
                                    width: (1.5).w,
                                  ),
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.check,
                                    color: cFg,
                                    size: (16).w,
                                  ),
                                ),
                              ),
                              SizedBox(height: (8).w),
                              Text(
                                '$completedUnits/${course.units.length}',
                                style: GoogleFonts.nunito(
                                  color: cFg,
                                  fontSize: (18).sp,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              Text(
                                'UNIT SELESAI',
                                style: GoogleFonts.nunito(
                                  color: cFg.withValues(alpha: 0.8),
                                  fontSize: (10).sp,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: (0.5).w,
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
                              Container(
                                width: (32).w,
                                height: (32).w,
                                decoration: BoxDecoration(
                                  color: cFg.withValues(alpha: 0.15),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: cFg.withValues(alpha: 0.3),
                                    width: (1.5).w,
                                  ),
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.percent_rounded,
                                    color: cFg,
                                    size: (16).w,
                                  ),
                                ),
                              ),
                              SizedBox(height: (8).w),
                              Text(
                                '$progressPct%',
                                style: GoogleFonts.nunito(
                                  color: cFg,
                                  fontSize: (18).sp,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              Text(
                                'PROGRES',
                                style: GoogleFonts.nunito(
                                  color: cFg.withValues(alpha: 0.8),
                                  fontSize: (10).sp,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: (0.5).w,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: (16).w),
                  ClipRRect(
                    borderRadius: BorderRadius.circular((6).w),
                    child: LinearProgressIndicator(
                      value: progress.clamp(0.0, 1.0),
                      backgroundColor: cFg.withValues(alpha: 0.3),
                      valueColor: AlwaysStoppedAnimation(cFg),
                      minHeight: (12).w,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}