import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HeroCardSkeleton extends StatelessWidget {
  final BloomTheme t;
  const HeroCardSkeleton({super.key, required this.t});

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: EdgeInsets.all((24).w),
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
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: (100).w,
                  height: (14).w,
                  decoration: BoxDecoration(
                    color: t.bgSurface3,
                    borderRadius: BorderRadius.circular((4).w),
                  ),
                ),
                Container(
                  width: (80).w,
                  height: (24).w,
                  decoration: BoxDecoration(
                    color: t.bgSurface3,
                    borderRadius: BorderRadius.circular((50).w),
                  ),
                ),
              ],
            )
            .animate(onPlay: (c) => c.repeat())
            .shimmer(duration: 1200.ms, color: t.bgSurface3),
        SizedBox(height: (8).w),
        Container(
              width: (160).w,
              height: (28).w,
              decoration: BoxDecoration(
                color: t.bgSurface3,
                borderRadius: BorderRadius.circular((4).w),
              ),
            )
            .animate(onPlay: (c) => c.repeat())
            .shimmer(duration: 1200.ms, color: t.bgSurface3),
        SizedBox(height: (16).w),
        Container(
              width: double.infinity,
              height: (24).w,
              decoration: BoxDecoration(
                color: t.bgSurface3,
                borderRadius: BorderRadius.circular((12).w),
                border: Border.all(
                  color: t.textPrimary,
                  width: (2).w,
                ),
              ),
            )
            .animate(onPlay: (c) => c.repeat())
            .shimmer(duration: 1200.ms, color: t.bgSurface3),
        SizedBox(height: (20).w),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(
            3,
            (_) =>
                Container(
                      width: (80).w,
                      height: (70).w,
                      decoration: BoxDecoration(
                        color: t.bgSurface3,
                        borderRadius: BorderRadius.circular(
                          (16).w,
                        ),
                        border: Border.all(
                          color: t.textPrimary,
                          width: (2).w,
                        ),
                      ),
                    )
                    .animate(onPlay: (c) => c.repeat())
                    .shimmer(duration: 1200.ms, color: t.bgSurface3),
          ),
        ),
      ],
    ),
  );
}

class StatsRowSkeleton extends StatelessWidget {
  final BloomTheme t;
  const StatsRowSkeleton({super.key, required this.t});

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (_, constraints) {
      final crossAxisCount = constraints.maxWidth > 600 ? 4 : 2;
      final spacing = (12).w;
      final totalGutter = spacing * (crossAxisCount - 1);
      final childWidth = (constraints.maxWidth - totalGutter) / crossAxisCount;
      return Wrap(
        spacing: spacing,
        runSpacing: spacing,
        children: List.generate(
          4,
          (_) => SizedBox(
            width: childWidth,
            child:
                Container(
                      padding: EdgeInsets.all((16).w),
                      decoration: BoxDecoration(
                        color: t.bgSurface2,
                        borderRadius: BorderRadius.circular(
                          (16).w,
                        ),
                        border: Border.all(
                          color: t.textPrimary,
                          width: (2).w,
                        ),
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: (40).w,
                            height: (40).w,
                            decoration: BoxDecoration(
                              color: t.bgSurface3,
                              borderRadius: BorderRadius.circular(
                                (12).w,
                              ),
                              border: Border.all(
                                color: t.textPrimary,
                                width: (2).w,
                              ),
                            ),
                          ),
                          SizedBox(height: (12).w),
                          Container(
                            width: (60).w,
                            height: (11).w,
                            decoration: BoxDecoration(
                              color: t.bgSurface3,
                              borderRadius: BorderRadius.circular(
                                (4).w,
                              ),
                            ),
                          ),
                          SizedBox(height: (6).w),
                          Container(
                            width: (80).w,
                            height: (20).w,
                            decoration: BoxDecoration(
                              color: t.bgSurface3,
                              borderRadius: BorderRadius.circular(
                                (4).w,
                              ),
                            ),
                          ),
                          SizedBox(height: (6).w),
                          Container(
                            width: (70).w,
                            height: (11).w,
                            decoration: BoxDecoration(
                              color: t.bgSurface3,
                              borderRadius: BorderRadius.circular(
                                (4).w,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                    .animate(onPlay: (c) => c.repeat())
                    .shimmer(duration: 1200.ms, color: t.bgSurface3),
          ),
        ),
      );
    },
  );
}

class LevelSkeleton extends StatelessWidget {
  final BloomTheme t;
  const LevelSkeleton({super.key, required this.t});

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: EdgeInsets.all((20).w),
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
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
              children: [
                Container(
                  width: (20).w,
                  height: (20).w,
                  decoration: BoxDecoration(
                    color: t.bgSurface3,
                    borderRadius: BorderRadius.circular((4).w),
                  ),
                ),
                SizedBox(width: (8).w),
                Container(
                  width: (80).w,
                  height: (16).w,
                  decoration: BoxDecoration(
                    color: t.bgSurface3,
                    borderRadius: BorderRadius.circular((4).w),
                  ),
                ),
                const Spacer(),
                Container(
                  width: (60).w,
                  height: (14).w,
                  decoration: BoxDecoration(
                    color: t.bgSurface3,
                    borderRadius: BorderRadius.circular((4).w),
                  ),
                ),
              ],
            )
            .animate(onPlay: (c) => c.repeat())
            .shimmer(duration: 1200.ms, color: t.bgSurface3),
        SizedBox(height: (20).w),
        ...List.generate(
          3,
          (i) => Padding(
            padding: EdgeInsets.only(bottom: i < 2 ? (12).w : 0),
            child:
                Row(
                      children: [
                        Container(
                          width: (28).w,
                          height: (28).w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: t.bgSurface3,
                            border: Border.all(
                              color: t.textPrimary,
                              width: (2).w,
                            ),
                          ),
                        ),
                        SizedBox(width: (16).w),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.all((16).w),
                            decoration: BoxDecoration(
                              color: t.bgSurface3.withValues(alpha: 50 / 255),
                              borderRadius: BorderRadius.circular(
                                (16).w,
                              ),
                              border: Border.all(
                                color: t.textPrimary,
                                width: (2).w,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: (100).w,
                                  height: (14).w,
                                  decoration: BoxDecoration(
                                    color: t.bgSurface3,
                                    borderRadius: BorderRadius.circular(
                                      (4).w,
                                    ),
                                  ),
                                ),
                                SizedBox(height: (8).w),
                                Container(
                                  width: (80).w,
                                  height: (8).w,
                                  decoration: BoxDecoration(
                                    color: t.bgSurface3,
                                    borderRadius: BorderRadius.circular(
                                      (4).w,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    )
                    .animate(onPlay: (c) => c.repeat())
                    .shimmer(duration: 1200.ms, color: t.bgSurface3),
          ),
        ),
      ],
    ),
  );
}

class BadgeGridSkeleton extends StatelessWidget {
  final BloomTheme t;
  const BadgeGridSkeleton({super.key, required this.t});

  @override
  Widget build(BuildContext context) => Container(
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
                Container(
                  width: (20).w,
                  height: (20).w,
                  decoration: BoxDecoration(
                    color: t.bgSurface3,
                    borderRadius: BorderRadius.circular((4).w),
                  ),
                ),
                SizedBox(width: (8).w),
                Container(
                  width: (100).w,
                  height: (16).w,
                  decoration: BoxDecoration(
                    color: t.bgSurface3,
                    borderRadius: BorderRadius.circular((4).w),
                  ),
                ),
                const Spacer(),
                Container(
                  width: (50).w,
                  height: (14).w,
                  decoration: BoxDecoration(
                    color: t.bgSurface3,
                    borderRadius: BorderRadius.circular((4).w),
                  ),
                ),
              ],
            )
            .animate(onPlay: (c) => c.repeat())
            .shimmer(duration: 1200.ms, color: t.bgSurface3),
        SizedBox(height: (12).w),
        SizedBox(
          height: (34).w,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: List.generate(
              3,
              (_) => Padding(
                padding: EdgeInsets.only(right: (8).w),
                child:
                    Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: (14).w,
                            vertical: (6).w,
                          ),
                          decoration: BoxDecoration(
                            color: t.bgSurface3.withValues(alpha: 50 / 255),
                            borderRadius: BorderRadius.circular(
                              (50).w,
                            ),
                            border: Border.all(
                              color: t.textPrimary,
                              width: (2).w,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: (40).w,
                                height: (13).w,
                                decoration: BoxDecoration(
                                  color: t.bgSurface3,
                                  borderRadius: BorderRadius.circular(
                                    (4).w,
                                  ),
                                ),
                              ),
                              SizedBox(width: (6).w),
                              Container(
                                width: (20).w,
                                height: (13).w,
                                decoration: BoxDecoration(
                                  color: t.bgSurface3,
                                  borderRadius: BorderRadius.circular(
                                    (4).w,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                        .animate(onPlay: (c) => c.repeat())
                        .shimmer(duration: 1200.ms, color: t.bgSurface3),
              ),
            ),
          ),
        ),
        SizedBox(height: (12).w),
        Container(
          height: (2).w,
          decoration: BoxDecoration(
            color: t.textPrimary.withValues(alpha: 80 / 255),
          ),
        ),
        SizedBox(height: (12).w),
        LayoutBuilder(
          builder: (_, constraints) {
            final crossAxisCount = constraints.maxWidth > 800
                ? 5
                : constraints.maxWidth > 600
                ? 4
                : constraints.maxWidth > 400
                ? 3
                : 2;
            final spacing = (12).w;
            final rowCount = 2;

            return Column(
              children: List.generate(rowCount, (rowIndex) {
                return Padding(
                  padding: EdgeInsets.only(
                    bottom: rowIndex < rowCount - 1 ? spacing : 0,
                  ),
                  child: IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (int i = 0; i < crossAxisCount; i++) ...[
                          if (i > 0) SizedBox(width: spacing),
                          Expanded(child: _buildSkeletonCard(t, context)),
                        ],
                      ],
                    ),
                  ),
                );
              }),
            );
          },
        ),
      ],
    ),
  );

  Widget _buildSkeletonCard(BloomTheme t, BuildContext context) =>
      Container(
            padding: EdgeInsets.all((16).w),
            decoration: BoxDecoration(
              color: t.bgSurface3.withValues(alpha: 50 / 255),
              borderRadius: BorderRadius.circular((16).w),
              border: Border.all(
                color: t.textPrimary,
                width: (2).w,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: (4).w),
                Container(
                  width: (56).w,
                  height: (56).w,
                  decoration: BoxDecoration(
                    color: t.bgSurface3,
                    borderRadius: BorderRadius.circular((16).w),
                    border: Border.all(
                      color: t.textPrimary,
                      width: (2).w,
                    ),
                  ),
                ),
                SizedBox(height: (10).w),
                Container(
                  height: (36).w,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: t.bgSurface3,
                    borderRadius: BorderRadius.circular((4).w),
                  ),
                ),
                SizedBox(height: (10).w),
                Container(
                  height: (20).w,
                  width: (60).w,
                  decoration: BoxDecoration(
                    color: t.bgSurface3,
                    borderRadius: BorderRadius.circular((50).w),
                    border: Border.all(
                      color: t.textPrimary.withValues(alpha: 50 / 255),
                      width: (1).w,
                    ),
                  ),
                ),
                SizedBox(height: (10).w),
                Container(
                  height: (16).w,
                  width: (50).w,
                  decoration: BoxDecoration(
                    color: t.bgSurface3,
                    borderRadius: BorderRadius.circular((4).w),
                  ),
                ),
                SizedBox(height: (10).w),
                Container(
                  height: (16).w,
                  width: (70).w,
                  decoration: BoxDecoration(
                    color: t.bgSurface3,
                    borderRadius: BorderRadius.circular((4).w),
                  ),
                ),
                const Spacer(),
              ],
            ),
          )
          .animate(onPlay: (c) => c.repeat())
          .shimmer(duration: 1200.ms, color: t.bgSurface3);
}