import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HeaderBannerSkeleton extends StatelessWidget {
  final BloomTheme t;
  const HeaderBannerSkeleton({super.key, required this.t});

  @override
  Widget build(BuildContext context) {
    final shimmerColor = t.bgSurface3;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        (20).w,
        (12).w,
        (20).w,
        0,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: t.bgSurface2,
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
                children: [
                  Container(
                    width: (24).w,
                    height: (24).w,
                    decoration: BoxDecoration(
                      color: shimmerColor,
                      borderRadius: BorderRadius.circular((6).w),
                    ),
                  ),
                  SizedBox(width: (8).w),
                  Container(
                    width: (140).w,
                    height: (14).w,
                    decoration: BoxDecoration(
                      color: shimmerColor,
                      borderRadius: BorderRadius.circular((4).w),
                    ),
                  ),
                ],
              ),
              SizedBox(height: (6).w),
              Container(
                width: (220).w,
                height: (12).w,
                decoration: BoxDecoration(
                  color: shimmerColor,
                  borderRadius: BorderRadius.circular((4).w),
                ),
              ),
              SizedBox(height: (14).w),
              Container(
                width: (130).w,
                height: (26).w,
                decoration: BoxDecoration(
                  color: shimmerColor,
                  borderRadius: BorderRadius.circular((50).w),
                ),
              ),
            ],
          )
              .animate(onPlay: (c) => c.repeat())
              .shimmer(duration: 1200.ms, color: shimmerColor),
        ),
      ),
    );
  }
}

class CourseCardSkeleton extends StatelessWidget {
  final BloomTheme t;
  const CourseCardSkeleton({super.key, required this.t});

  @override
  Widget build(BuildContext context) {
    final shimmerColor = t.bgSurface3;
    return Container(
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
          Container(
            height: (144).w,
            decoration: BoxDecoration(
              color: shimmerColor,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular((23).w),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all((16).w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: (180).w,
                  height: (14).w,
                  decoration: BoxDecoration(
                    color: shimmerColor,
                    borderRadius: BorderRadius.circular((4).w),
                  ),
                ),
                SizedBox(height: (6).w),
                Container(
                  width: (250).w,
                  height: (12).w,
                  decoration: BoxDecoration(
                    color: shimmerColor,
                    borderRadius: BorderRadius.circular((4).w),
                  ),
                ),
                SizedBox(height: (4).w),
                Container(
                  width: (200).w,
                  height: (12).w,
                  decoration: BoxDecoration(
                    color: shimmerColor,
                    borderRadius: BorderRadius.circular((4).w),
                  ),
                ),
                SizedBox(height: (10).w),
                Container(
                  width: (80).w,
                  height: (12).w,
                  decoration: BoxDecoration(
                    color: shimmerColor,
                    borderRadius: BorderRadius.circular((4).w),
                  ),
                ),
                SizedBox(height: (12).w),
                Container(
                  width: double.infinity,
                  height: (48).w,
                  decoration: BoxDecoration(
                    color: shimmerColor,
                    borderRadius: BorderRadius.circular((14).w),
                  ),
                ),
              ],
            )
                .animate(onPlay: (c) => c.repeat())
                .shimmer(duration: 1200.ms, color: shimmerColor),
          ),
        ],
      ),
    );
  }
}
