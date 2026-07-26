import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileSkeleton extends StatelessWidget {
  final BloomTheme t;
  const ProfileSkeleton({super.key, required this.t});

  @override
  Widget build(BuildContext context) {
    final shimmerColor = t.bgSurface3;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        (20).w,
        (20).w,
        (20).w,
        (40).w,
      ),
      child: Column(
        children: [
          _buildHeroSkeleton(context, shimmerColor),
          SizedBox(height: (16).w),
          _buildStatsSkeleton(context, shimmerColor),
          SizedBox(height: (16).w),
          _buildLearningSkeleton(context, shimmerColor),
          SizedBox(height: (16).w),
          _buildRecentActivitySkeleton(context, shimmerColor),
          SizedBox(height: (16).w),
          _buildNotificationSkeleton(context, shimmerColor),
          SizedBox(height: (16).w),
          _buildAccountSkeleton(context, shimmerColor),
        ],
      ),
    );
  }

  Widget _buildHeroSkeleton(BuildContext context, Color shimmerColor) {
    return Container(
          width: double.infinity,
          height: (180).w,
          decoration: BoxDecoration(
            color: t.bgSurface2,
            borderRadius: BorderRadius.circular((24).w),
            border: Border.all(
              color: t.textPrimary.withValues(alpha: 0.15),
              width: (2).w,
            ),
          ),
        )
        .animate(onPlay: (c) => c.repeat())
        .shimmer(duration: 1200.ms, color: shimmerColor);
  }

  Widget _buildStatsSkeleton(BuildContext context, Color shimmerColor) {
    return LayoutBuilder(
      builder: (_, constraints) {
        final crossAxisCount = constraints.maxWidth > 600 ? 4 : 2;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: (12).w,
            mainAxisSpacing: (12).w,
            childAspectRatio: 1.1,
          ),
          itemCount: 4,
          itemBuilder: (_, __) =>
              Container(
                    decoration: BoxDecoration(
                      color: t.bgSurface2,
                      borderRadius: BorderRadius.circular((16).w),
                      border: Border.all(
                        color: t.textPrimary.withValues(alpha: 0.15),
                        width: (2).w,
                      ),
                    ),
                  )
                  .animate(onPlay: (c) => c.repeat())
                  .shimmer(duration: 1200.ms, color: shimmerColor),
        );
      },
    );
  }

  Widget _buildLearningSkeleton(BuildContext context, Color shimmerColor) {
    return LayoutBuilder(
      builder: (_, constraints) {
        final isTablet = constraints.maxWidth > 600;
        if (isTablet) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child:
                    Container(
                          height: (200).w,
                          decoration: BoxDecoration(
                            color: t.bgSurface2,
                            borderRadius: BorderRadius.circular(
                              (24).w,
                            ),
                            border: Border.all(
                              color: t.textPrimary.withValues(alpha: 0.15),
                              width: (2).w,
                            ),
                          ),
                        )
                        .animate(onPlay: (c) => c.repeat())
                        .shimmer(duration: 1200.ms, color: shimmerColor),
              ),
              SizedBox(width: (16).w),
              Expanded(
                child:
                    Container(
                          height: (200).w,
                          decoration: BoxDecoration(
                            color: t.bgSurface2,
                            borderRadius: BorderRadius.circular(
                              (24).w,
                            ),
                            border: Border.all(
                              color: t.textPrimary.withValues(alpha: 0.15),
                              width: (2).w,
                            ),
                          ),
                        )
                        .animate(onPlay: (c) => c.repeat())
                        .shimmer(duration: 1200.ms, color: shimmerColor),
              ),
            ],
          );
        }
        return Container(
              width: double.infinity,
              height: (200).w,
              decoration: BoxDecoration(
                color: t.bgSurface2,
                borderRadius: BorderRadius.circular((24).w),
                border: Border.all(
                  color: t.textPrimary.withValues(alpha: 0.15),
                  width: (2).w,
                ),
              ),
            )
            .animate(onPlay: (c) => c.repeat())
            .shimmer(duration: 1200.ms, color: shimmerColor);
      },
    );
  }

  Widget _buildRecentActivitySkeleton(
    BuildContext context,
    Color shimmerColor,
  ) {
    return LayoutBuilder(
      builder: (_, constraints) {
        final isTablet = constraints.maxWidth > 600;
        if (isTablet) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child:
                    Container(
                          height: (180).w,
                          decoration: BoxDecoration(
                            color: t.bgSurface2,
                            borderRadius: BorderRadius.circular(
                              (24).w,
                            ),
                            border: Border.all(
                              color: t.textPrimary.withValues(alpha: 0.15),
                              width: (2).w,
                            ),
                          ),
                        )
                        .animate(onPlay: (c) => c.repeat())
                        .shimmer(duration: 1200.ms, color: shimmerColor),
              ),
              SizedBox(width: (16).w),
              Expanded(
                child:
                    Container(
                          height: (180).w,
                          decoration: BoxDecoration(
                            color: t.bgSurface2,
                            borderRadius: BorderRadius.circular(
                              (24).w,
                            ),
                            border: Border.all(
                              color: t.textPrimary.withValues(alpha: 0.15),
                              width: (2).w,
                            ),
                          ),
                        )
                        .animate(onPlay: (c) => c.repeat())
                        .shimmer(duration: 1200.ms, color: shimmerColor),
              ),
            ],
          );
        }
        return Container(
              width: double.infinity,
              height: (180).w,
              decoration: BoxDecoration(
                color: t.bgSurface2,
                borderRadius: BorderRadius.circular((24).w),
                border: Border.all(
                  color: t.textPrimary.withValues(alpha: 0.15),
                  width: (2).w,
                ),
              ),
            )
            .animate(onPlay: (c) => c.repeat())
            .shimmer(duration: 1200.ms, color: shimmerColor);
      },
    );
  }

  Widget _buildNotificationSkeleton(BuildContext context, Color shimmerColor) {
    return Container(
          width: double.infinity,
          height: (80).w,
          decoration: BoxDecoration(
            color: t.bgSurface2,
            borderRadius: BorderRadius.circular((24).w),
            border: Border.all(
              color: t.textPrimary.withValues(alpha: 0.15),
              width: (2).w,
            ),
          ),
        )
        .animate(onPlay: (c) => c.repeat())
        .shimmer(duration: 1200.ms, color: shimmerColor);
  }

  Widget _buildAccountSkeleton(BuildContext context, Color shimmerColor) {
    return Container(
          width: double.infinity,
          height: (120).w,
          decoration: BoxDecoration(
            color: t.bgSurface2,
            borderRadius: BorderRadius.circular((24).w),
            border: Border.all(
              color: t.textPrimary.withValues(alpha: 0.15),
              width: (2).w,
            ),
          ),
        )
        .animate(onPlay: (c) => c.repeat())
        .shimmer(duration: 1200.ms, color: shimmerColor);
  }
}