import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class IntroSkeleton extends StatelessWidget {
  final BloomTheme t;
  const IntroSkeleton({super.key, required this.t});

  @override
  Widget build(BuildContext context) {
    final sh = t.bgSurface3;
    return SingleChildScrollView(
      padding: EdgeInsets.all((28).w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: (20).w),
          Container(
                width: (80).w,
                height: (80).w,
                decoration: BoxDecoration(shape: BoxShape.circle, color: sh),
              )
              .animate(onPlay: (c) => c.repeat())
              .shimmer(duration: 1200.ms, color: sh),
          SizedBox(height: (16).w),
          Container(
                width: (140).w,
                height: (22).w,
                decoration: BoxDecoration(
                  color: sh,
                  borderRadius: BorderRadius.circular((6).w),
                ),
              )
              .animate(onPlay: (c) => c.repeat())
              .shimmer(duration: 1200.ms, color: sh),
          SizedBox(height: (10).w),
          Container(
                width: (100).w,
                height: (22).w,
                decoration: BoxDecoration(
                  color: sh,
                  borderRadius: BorderRadius.circular((50).w),
                ),
              )
              .animate(onPlay: (c) => c.repeat())
              .shimmer(duration: 1200.ms, color: sh),
          SizedBox(height: (28).w),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                    width: (20).w,
                    height: (20).w,
                    decoration: BoxDecoration(
                      color: sh,
                      borderRadius: BorderRadius.circular((4).w),
                    ),
                  )
                  .animate(onPlay: (c) => c.repeat())
                  .shimmer(duration: 1200.ms, color: sh),
              SizedBox(width: (6).w),
              Container(
                    width: (40).w,
                    height: (14).w,
                    decoration: BoxDecoration(
                      color: sh,
                      borderRadius: BorderRadius.circular((4).w),
                    ),
                  )
                  .animate(onPlay: (c) => c.repeat())
                  .shimmer(duration: 1200.ms, color: sh),
            ],
          ),
          SizedBox(height: (20).w),
          Wrap(
            spacing: (10).w,
            runSpacing: (8).w,
            children: List.generate(3, (i) {
              final widths = [90.0, 120.0, 80.0];
              return Container(
                    height: (28).w,
                    width: (widths[i]).w,
                    decoration: BoxDecoration(
                      color: sh,
                      borderRadius: BorderRadius.circular((50).w),
                    ),
                  )
                  .animate(onPlay: (c) => c.repeat())
                  .shimmer(duration: 1200.ms, color: sh);
            }),
          ),
          SizedBox(height: (24).w),
          Container(
                width: (140).w,
                height: (12).w,
                decoration: BoxDecoration(
                  color: sh,
                  borderRadius: BorderRadius.circular((4).w),
                ),
              )
              .animate(onPlay: (c) => c.repeat())
              .shimmer(duration: 1200.ms, color: sh),
          SizedBox(height: (6).w),
          Container(
                width: (60).w,
                height: (20).w,
                decoration: BoxDecoration(
                  color: sh,
                  borderRadius: BorderRadius.circular((4).w),
                ),
              )
              .animate(onPlay: (c) => c.repeat())
              .shimmer(duration: 1200.ms, color: sh),
          SizedBox(height: (32).w),
          Container(
                width: double.infinity,
                height: (48).w,
                decoration: BoxDecoration(
                  color: sh,
                  borderRadius: BorderRadius.circular((12).w),
                ),
              )
              .animate(onPlay: (c) => c.repeat())
              .shimmer(duration: 1200.ms, color: sh),
          SizedBox(height: (40).w),
        ],
      ),
    );
  }
}