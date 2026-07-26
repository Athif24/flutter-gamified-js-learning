import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StoreSkeleton extends StatelessWidget {
  final BloomTheme t;
  final int tabId;
  const StoreSkeleton({super.key, required this.t, this.tabId = 0});

  static const double _cardAspectRatio = 0.78;

  @override
  Widget build(BuildContext context) {
    final shimmerColor = t.bgSurface3;
    final items = switch (tabId) {
      0 => _shopSkeleton(context, shimmerColor),
      1 => _inventorySkeleton(context, shimmerColor),
      2 => _historySkeleton(context, shimmerColor),
      _ => <Widget>[],
    };
    return Padding(
      padding: EdgeInsets.all((20).w),
      child: SingleChildScrollView(child: Column(children: items)),
    );
  }

  List<Widget> _shopSkeleton(BuildContext c, Color shimmerColor) {
    return [
      Row(
            children: [
              _box(c: c, size: 20, color: shimmerColor),
              SizedBox(width: (8).w),
              _box(c: c, width: 100, height: 16, color: shimmerColor),
            ],
          )
          .animate(onPlay: (p) => p.repeat())
          .shimmer(duration: 1200.ms, color: shimmerColor),
      SizedBox(height: (12).w),
      SizedBox(
        height: (300).w,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: 2,
          separatorBuilder: (_, __) => SizedBox(width: (14).w),
          itemBuilder: (_, __) =>
              Container(
                    width: (240).w,
                    height: (300).w,
                    decoration: BoxDecoration(
                      color: t.bgSurface,
                      borderRadius: BorderRadius.circular((18).w),
                      border: Border.all(
                        color: t.textPrimary,
                        width: (2).w,
                      ),
                    ),
                  )
                  .animate(onPlay: (p) => p.repeat())
                  .shimmer(duration: 1200.ms, color: shimmerColor),
        ),
      ),
      SizedBox(height: (24).w),
      _box(c: c, width: 60, height: 16, color: shimmerColor)
          .animate(onPlay: (p) => p.repeat())
          .shimmer(duration: 1200.ms, color: shimmerColor),
      SizedBox(height: (12).w),
      LayoutBuilder(
        builder: (_, constraints) {
          final crossAxisCount = constraints.maxWidth > 600
              ? (constraints.maxWidth > 900 ? 4 : 3)
              : 2;
          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: (14).w,
              crossAxisSpacing: (14).w,
              childAspectRatio: _cardAspectRatio,
            ),
            itemCount: 4,
            itemBuilder: (ctx, __) =>
                Container(
                      decoration: BoxDecoration(
                        color: t.bgSurface,
                        borderRadius: BorderRadius.circular((18).w),
                        border: Border.all(
                          color: t.textPrimary,
                          width: (2).w,
                        ),
                      ),
                    )
                    .animate(onPlay: (p) => p.repeat())
                    .shimmer(duration: 1200.ms, color: shimmerColor),
          );
        },
      ),
    ];
  }

  List<Widget> _inventorySkeleton(BuildContext c, Color shimmerColor) {
    return [
      _box(c: c, width: 100, height: 16, color: shimmerColor)
          .animate(onPlay: (p) => p.repeat())
          .shimmer(duration: 1200.ms, color: shimmerColor),
      SizedBox(height: (12).w),
      ...List.generate(
        4,
        (i) => Padding(
          padding: EdgeInsets.only(bottom: (14).w),
          child:
              Container(
                    height: (120).w,
                    decoration: BoxDecoration(
                      color: t.bgSurface,
                      borderRadius: BorderRadius.circular((18).w),
                      border: Border.all(
                        color: t.textPrimary,
                        width: (2).w,
                      ),
                    ),
                  )
                  .animate(onPlay: (p) => p.repeat())
                  .shimmer(duration: 1200.ms, color: shimmerColor),
        ),
      ),
    ];
  }

  List<Widget> _historySkeleton(BuildContext c, Color shimmerColor) {
    return [
      Row(
            children: [
              _box(c: c, size: 16, color: shimmerColor),
              SizedBox(width: (6).w),
              _box(c: c, width: 50, height: 14, color: shimmerColor),
              SizedBox(width: (8).w),
              _box(c: c, width: 120, height: 36, color: shimmerColor),
            ],
          )
          .animate(onPlay: (p) => p.repeat())
          .shimmer(duration: 1200.ms, color: shimmerColor),
      SizedBox(height: (16).w),
      Container(
            decoration: BoxDecoration(
              color: t.bgSurface,
              borderRadius: BorderRadius.circular((16).w),
              border: Border.all(color: t.textPrimary, width: (2).w),
            ),
            child: Column(
              children: [
                Container(
                  height: (40).w,
                  color: t.bgSurface2,
                  padding: EdgeInsets.symmetric(horizontal: (16).w),
                  child: Row(
                    children: [
                      Expanded(
                        child: _box(c: c, width: 60, color: shimmerColor),
                      ),
                      Expanded(
                        child: _box(c: c, width: 70, color: shimmerColor),
                      ),
                      Expanded(
                        child: _box(c: c, width: 50, color: shimmerColor),
                      ),
                      Expanded(
                        child: _box(c: c, width: 70, color: shimmerColor),
                      ),
                    ],
                  ),
                ),
                ...List.generate(
                  5,
                  (i) => Container(
                    height: (48).w,
                    padding: EdgeInsets.symmetric(horizontal: (16).w),
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(
                          color: t.textPrimary.withValues(alpha: 0.08),
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _box(c: c, width: 80, color: shimmerColor),
                        ),
                        Expanded(
                          child: _box(c: c, width: 60, color: shimmerColor),
                        ),
                        Expanded(
                          child: _box(c: c, width: 50, color: shimmerColor),
                        ),
                        Expanded(
                          child: _box(c: c, width: 60, color: shimmerColor),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          )
          .animate(onPlay: (p) => p.repeat())
          .shimmer(duration: 1200.ms, color: shimmerColor),
    ];
  }

  Widget _box({
    required BuildContext c,
    double? width,
    double? height,
    double? size,
    required Color color,
  }) {
    final w = size ?? width ?? 50;
    final h = size ?? height ?? 12;
    return Container(
      height: (h).w,
      width: (w).w,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular((4).w),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════
// STORE HEADER SKELETON
// ════════════════════════════════════════════════════════════════════════════

class StoreHeaderSkeleton extends StatelessWidget {
  final BloomTheme t;
  const StoreHeaderSkeleton({super.key, required this.t});

  @override
  Widget build(BuildContext context) {
    final shimmerColor = t.bgSurface3;
    return Container(
      padding: EdgeInsets.fromLTRB(
        (20).w,
        (16).w,
        (20).w,
        0,
      ),
      color: t.bgPrimary,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all((24).w),
            decoration: BoxDecoration(
              color: t.bgSurface,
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
                      children: [
                        _headerBox(c: context, s: 24, color: shimmerColor),
                        SizedBox(width: (10).w),
                        _headerBox(
                          c: context,
                          w: 80,
                          h: 24,
                          color: shimmerColor,
                        ),
                      ],
                    )
                    .animate(onPlay: (p) => p.repeat())
                    .shimmer(duration: 1200.ms, color: shimmerColor),
                SizedBox(height: (8).w),
                _headerBox(c: context, w: 200, h: 14, color: shimmerColor)
                    .animate(onPlay: (p) => p.repeat())
                    .shimmer(duration: 1200.ms, color: shimmerColor),
                SizedBox(height: (14).w),
                Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: (20).w,
                        vertical: (12).w,
                      ),
                      decoration: BoxDecoration(
                        color: t.bgSurface2.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(
                          (16).w,
                        ),
                        border: Border.all(
                          color: t.textPrimary.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _headerBox(c: context, s: 24, color: shimmerColor),
                          SizedBox(width: (8).w),
                          _headerBox(
                            c: context,
                            w: 80,
                            h: 24,
                            color: shimmerColor,
                          ),
                        ],
                      ),
                    )
                    .animate(onPlay: (p) => p.repeat())
                    .shimmer(duration: 1200.ms, color: shimmerColor),
              ],
            ),
          ),
          SizedBox(height: (14).w),
          SizedBox(
                height: (40).w,
                child: Row(
                  children: [
                    for (int i = 0; i < 3; i++) ...[
                      if (i > 0) SizedBox(width: (8).w),
                      Container(
                        width: (100).w,
                        height: (40).w,
                        decoration: BoxDecoration(
                          color: t.bgSurface2,
                          borderRadius: BorderRadius.circular(
                            (12).w,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              )
              .animate(onPlay: (p) => p.repeat())
              .shimmer(duration: 1200.ms, color: shimmerColor),
          SizedBox(height: (10).w),
          Container(
            height: (2).w,
            decoration: BoxDecoration(color: t.bgSurface2),
          ),
          SizedBox(height: (14).w),
        ],
      ),
    );
  }

  Widget _headerBox({
    required BuildContext c,
    double? w,
    double? h,
    double? s,
    required Color color,
  }) {
    final width = s ?? w ?? 50;
    final height = s ?? h ?? 12;
    return Container(
      width: (width).w,
      height: (height).w,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular((6).w),
      ),
    );
  }
}