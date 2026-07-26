import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../../../../shared/themes/theme_provider.dart';
import '../../../../../core/utils/error_helper.dart';
import '../../../data/models/course_model.dart';
import '../../providers/course_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CourseCard extends ConsumerStatefulWidget {
  final CourseModel course;
  final int index;
  final BloomTheme t;
  const CourseCard({
    super.key,
    required this.course,
    required this.index,
    required this.t,
  });

  @override
  ConsumerState<CourseCard> createState() => CourseCardState();
}

class CourseCardState extends ConsumerState<CourseCard> {
  bool _isEnrolling = false;

  Future<void> _enroll() async {
    setState(() => _isEnrolling = true);
    try {
      await ref.read(courseDsProvider).enrollCourse(widget.course.id);
      ref.invalidate(coursesProvider);
      ref.invalidate(enrolledCoursesProvider);
      if (mounted) context.push('/course/${widget.course.id}');
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Gagal enroll: ${sanitizeErrorMessage(e)}',
              style: GoogleFonts.nunito(fontWeight: FontWeight.w600),
            ),
            backgroundColor: widget.t.error,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular((12).w),
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isEnrolling = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final course = widget.course;
    final index = widget.index;
    final t = widget.t;
    final isEnrolled = course.isEnrolled;
    final isCompleted = course.isCompleted;
    final progress = course.progress > 0
        ? course.progress
        : (course.totalLessons > 0
              ? course.completedLessons / course.totalLessons
              : 0.0);
    final progressPct = (progress * 100).toInt();

    final palettes = <(Color, Color)>[
      (t.primary, t.primaryContent),
      (t.success, t.primaryContent),
      (t.warning, Colors.white),
      (t.info, t.primaryContent),
      (t.success, Colors.white),
      (t.info, t.primaryContent),
    ];
    final (headerBg, headerFg) = palettes[index % palettes.length];

    Widget card = Container(
      margin: EdgeInsets.only(bottom: (16).w),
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
          Hero(
            tag: 'course-thumb-${course.id}',
            child: Container(
              height: (144).w,
              decoration: BoxDecoration(
                color: headerBg,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular((23).w),
                ),
                image: course.thumbnail != null
                    ? DecorationImage(
                        image: CachedNetworkImageProvider(course.thumbnail!),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
              child: Stack(
                children: [
                  if (course.thumbnail == null)
                    Center(
                      child: Icon(
                        Icons.menu_book,
                        size: (56).w,
                        color: headerFg.withValues(alpha: 0.8),
                      ),
                    ),
                  if (isCompleted)
                    Positioned(
                      right: (12).w,
                      top: (12).w,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: (8).w,
                          vertical: (4).w,
                        ),
                        decoration: BoxDecoration(
                          color: t.primary.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(
                            (50).w,
                          ),
                          border: Border.all(color: t.textPrimary, width: (2).w),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.check,
                              size: (12).w,
                              color: t.primary,
                            ),
                            SizedBox(width: (4).w),
                            Text(
                              'Selesai',
                              style: GoogleFonts.nunito(
                                color: t.primary,
                                fontSize: (10).sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (isEnrolled && !isCompleted)
                    Positioned(
                      right: (12).w,
                      top: (12).w,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: (8).w,
                          vertical: (4).w,
                        ),
                        decoration: BoxDecoration(
                          color: t.primary.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(
                            (50).w,
                          ),
                          border: Border.all(color: t.textPrimary, width: (2).w),
                        ),
                        child: Text(
                          'Enrolled',
                          style: GoogleFonts.nunito(
                            color: t.textPrimary,
                            fontSize: (10).sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              (16).w,
              (12).w,
              (16).w,
              (16).w,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Hero(
                  tag: 'course-title-${course.id}',
                  child: Material(
                    color: Colors.transparent,
                    child: Text(
                      course.title,
                      style: GoogleFonts.nunito(
                        color: t.textPrimary,
                        fontSize: (16).sp,
                        fontWeight: FontWeight.w800,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                if (course.description != null &&
                    course.description!.isNotEmpty) ...[
                  SizedBox(height: (4).w),
                  Text(
                    course.description!,
                    style: GoogleFonts.nunito(
                      color: t.mutedText,
                      fontSize: (12).sp,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                SizedBox(height: (4).w),
                Text(
                  '${course.totalLessons} lesson',
                  style: GoogleFonts.nunito(
                    color: t.mutedText,
                    fontSize: (12).sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (isEnrolled) ...[
                  SizedBox(height: (10).w),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Progress',
                        style: GoogleFonts.nunito(
                          color: t.mutedText,
                          fontSize: (11).sp,
                        ),
                      ),
                      Text(
                        '$progressPct%',
                        style: GoogleFonts.nunito(
                          color: t.textPrimary,
                          fontSize: (11).sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: (4).w),
                  ClipRRect(
                    borderRadius: BorderRadius.circular((4).w),
                    child: LinearProgressIndicator(
                      value: progress.clamp(0.0, 1.0),
                      backgroundColor: t.bgSurface2,
                      valueColor: AlwaysStoppedAnimation(t.primary),
                      minHeight: (10).w,
                    ),
                  ),
                ],
                SizedBox(height: (12).w),
                if (isEnrolled)
                  Semantics(
                    label: isCompleted
                        ? 'Ulangi kursus ${course.title}'
                        : 'Lanjutkan kursus ${course.title}',
                    child: Bounceable(
                      onTap: () {
                      context.push('/course/${course.id}');
                      },
                      child: Container(
                        width: double.infinity,
                        constraints: BoxConstraints(
                          minHeight: (48).w,
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: (8).w,
                        ),
                        decoration: BoxDecoration(
                          color: t.bgSurface,
                          borderRadius: BorderRadius.circular(
                            (16).w,
                          ),
                          border: Border.all(color: t.textPrimary, width: (2).w),
                          boxShadow: [
                            BoxShadow(
                              color: t.textPrimary,
                              offset: Offset(
                                (3).w,
                                (3).w,
                              ),
                              blurRadius: 0,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (isCompleted)
                                Icon(
                                  Icons.check,
                                  size: (16).w,
                                  color: t.success,
                                ),
                              Text(
                                isCompleted ? ' Ulangi' : 'Lanjutkan',
                                style: GoogleFonts.nunito(
                                  color: t.textPrimary,
                                  fontSize: (13).sp,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              if (!isCompleted) ...[
                                SizedBox(width: (4).w),
                                Icon(
                                  Icons.arrow_forward,
                                  size: (16).w,
                                  color: t.textPrimary,
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                if (!isEnrolled)
                  Semantics(
                    label: _isEnrolling
                        ? 'Memproses pendaftaran'
                        : 'Mulai kursus ${course.title}',
                    child: Bounceable(
                      onTap: _isEnrolling
                          ? null
                          : () {
                               _enroll();
                            },
                      child: Container(
                        width: double.infinity,
                        constraints: BoxConstraints(
                          minHeight: (48).w,
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: (8).w,
                        ),
                        decoration: BoxDecoration(
                          color: t.primary,
                          borderRadius: BorderRadius.circular(
                            (16).w,
                          ),
                          border: Border.all(color: t.textPrimary, width: (2).w),
                          boxShadow: [
                            BoxShadow(
                              color: t.textPrimary,
                              offset: Offset(
                                (3).w,
                                (3).w,
                              ),
                              blurRadius: 0,
                            ),
                          ],
                        ),
                        child: Center(
                          child: _isEnrolling
                              ? SizedBox(
                                  width: (18).w,
                                  height: (18).w,
                                  child: CircularProgressIndicator(
                                    strokeWidth: (2).w,
                                    color: t.primaryContent,
                                  ),
                                )
                              : Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Mulai',
                                      style: GoogleFonts.nunito(
                                        color: t.primaryContent,
                                        fontSize: (13).sp,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    SizedBox(width: (4).w),
                                    Icon(
                                      Icons.arrow_forward,
                                      size: (16).w,
                                      color: t.primaryContent,
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
    return card;
  }
}
