import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../shared/themes/theme_provider.dart';

import '../../data/models/achievement_model.dart';
import '../utils/date_utils.dart';
import 'achievement_skeletons.dart';
import 'section_header.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BadgeCollection extends ConsumerStatefulWidget {
  final BloomTheme t;
  final AsyncValue<List<BadgeModel>> badgesAsync;
  const BadgeCollection({
    super.key,
    required this.t,
    required this.badgesAsync,
  });

  @override
  ConsumerState<BadgeCollection> createState() => _BadgeCollectionState();
}

class _BadgeCollectionState extends ConsumerState<BadgeCollection> {
  String _activeTab = 'all';

  static const _grayscaleMatrix = <double>[
    0.2126,
    0.7152,
    0.0722,
    0,
    0,
    0.2126,
    0.7152,
    0.0722,
    0,
    0,
    0.2126,
    0.7152,
    0.0722,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
  ];

  static const _conditionIcons = {
    'streak': Icons.local_fire_department_rounded,
    'xp': Icons.bolt_rounded,
    'lesson_completion': Icons.menu_book_rounded,
    'event': Icons.event_rounded,
  };

  static const _conditionLabels = {
    'streak': 'Streak',
    'xp': 'XP',
    'lesson_completion': 'Pelajaran',
    'event': 'Event',
  };

  String _formatDate(String? dateStr) {
    if (dateStr == null) return '';
    final d = DateTime.tryParse(dateStr);
    if (d == null) return '';
    return '${d.day} ${monthsId[d.month - 1]} ${d.year}';
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.t;
    return widget.badgesAsync.when(
      loading: () => BadgeGridSkeleton(t: t),
      error: (e, _) => const SizedBox.shrink(),
      data: (badges) {
        if (badges.isEmpty) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(
                t: t,
                title: 'Koleksi Badge',
                icon: Icons.workspace_premium_rounded,
              ),
              SizedBox(height: (12).w),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all((24).w),
                decoration: BoxDecoration(
                  color: t.bgSurface2,
                  borderRadius: BorderRadius.circular((16).w),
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
                child: Center(
                  child: Column(
                    children: [
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          '🏅',
                          style: TextStyle(fontSize: (36).sp),
                        ),
                      ),
                      SizedBox(height: (8).w),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'Belum ada badge',
                          style: GoogleFonts.nunito(
                            color: t.textSecondary,
                            fontSize: (13).sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }

        final earnedCount = badges.where((b) => b.isEarned).length;
        final lockedCount = badges.length - earnedCount;

        final filtered = badges.where((b) {
          if (_activeTab == 'earned') return b.isEarned;
          if (_activeTab == 'locked') return !b.isEarned;
          return true;
        }).toList();

        return Container(
          width: double.infinity,
          padding: EdgeInsets.all((20).w),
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
              SectionHeader(
                t: t,
                title: 'Koleksi Badge',
                icon: Icons.workspace_premium_rounded,
                count: '$earnedCount/${badges.length}',
              ),
              SizedBox(height: (12).w),
              SizedBox(
                height: (34).w,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    FilterTab(
                      label: 'Semua',
                      count: badges.length,
                      isActive: _activeTab == 'all',
                      onTap: () {
                        setState(() => _activeTab = 'all');
                      },
                      t: t,
                    ),
                    SizedBox(width: (8).w),
                    FilterTab(
                      label: 'Diraih',
                      count: earnedCount,
                      isActive: _activeTab == 'earned',
                      onTap: () {
                        setState(() => _activeTab = 'earned');
                      },
                      t: t,
                    ),
                    SizedBox(width: (8).w),
                    FilterTab(
                      label: 'Terkunci',
                      count: lockedCount,
                      isActive: _activeTab == 'locked',
                      onTap: () {
                        setState(() => _activeTab = 'locked');
                      },
                      t: t,
                    ),
                  ],
                ),
              ),
              SizedBox(height: (12).w),
              Container(
                height: (2).w,
                decoration: BoxDecoration(
                  color: t.textPrimary.withValues(alpha: 80 / 255),
                  boxShadow: [
                    BoxShadow(
                      color: t.textPrimary,
                      offset: Offset((0).w, (1).w),
                      blurRadius: 0,
                    ),
                  ],
                ),
              ),
              SizedBox(height: (12).w),
              if (filtered.isEmpty)
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: (32).w),
                  decoration: BoxDecoration(
                    color: t.bgSurface2,
                    borderRadius: BorderRadius.circular((16).w),
                    border: Border.all(
                      color: t.border,
                      width: (1).w,
                    ),
                  ),
                  child: Column(
                    children: [
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: ExcludeSemantics(
                          child: Icon(
                            Icons.emoji_events_outlined,
                            size: (40).w,
                            color: t.textHint,
                          ),
                        ),
                      ),
                      SizedBox(height: (8).w),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          _activeTab == 'earned'
                              ? 'Belum ada badge yang diraih'
                              : 'Semua badge sudah diraih!',
                          style: GoogleFonts.nunito(
                            color: t.textSecondary,
                            fontSize: (13).sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              else
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height * 0.4,
                  ),
                  child: SingleChildScrollView(
                    child: LayoutBuilder(
                      builder: (_, constraints) {
                        final crossAxisCount = constraints.maxWidth > 800
                            ? 5
                            : constraints.maxWidth > 600
                            ? 4
                            : constraints.maxWidth > 400
                            ? 3
                            : 2;
                        final spacing = (12).w;
                        final rowCount =
                            (filtered.length + crossAxisCount - 1) ~/
                            crossAxisCount;

                        return Column(
                          children: List.generate(rowCount, (rowIndex) {
                            final start = rowIndex * crossAxisCount;
                            final end = (start + crossAxisCount).clamp(
                              0,
                              filtered.length,
                            );
                            final rowItems = filtered.sublist(start, end);

                            final hasAnyDesc = rowItems.any(
                              (b) =>
                                  b.description != null &&
                                  b.description!.isNotEmpty,
                            );
                            final hasAnyCondition = rowItems.any(
                              (b) =>
                                  _conditionIcons[b.conditionType] != null &&
                                  b.conditionValue != null,
                            );
                            final hasAnyReward = rowItems.any(
                              (b) => b.rewardJewels > 0,
                            );
                            final hasAnyDate = rowItems.any(
                              (b) => b.isEarned && b.earnedAt != null,
                            );

                            return Padding(
                              padding: EdgeInsets.only(
                                bottom: rowIndex < rowCount - 1 ? spacing : 0,
                              ),
                              child: IntrinsicHeight(
                                child: Row(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    for (
                                      int i = 0;
                                      i < rowItems.length;
                                      i++
                                    ) ...[
                                      if (i > 0) SizedBox(width: spacing),
                                      Expanded(
                                        child: _buildBadgeCard(
                                          t,
                                          rowItems[i],
                                          hasAnyDesc: hasAnyDesc,
                                          hasAnyCondition: hasAnyCondition,
                                          hasAnyReward: hasAnyReward,
                                          hasAnyDate: hasAnyDate,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            );
                          }),
                        );
                      },
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBadgeCard(
    BloomTheme t,
    BadgeModel b, {
    required bool hasAnyDesc,
    required bool hasAnyCondition,
    required bool hasAnyReward,
    required bool hasAnyDate,
  }) {
    final earned = b.isEarned;
    final condIcon = _conditionIcons[b.conditionType];
    final condLabel = _conditionLabels[b.conditionType];

    final cardBody = Container(
      padding: EdgeInsets.all((16).w),
      decoration: BoxDecoration(
        color: earned ? t.bgSurface : t.bgSurface2.withValues(alpha: 180 / 255),
        borderRadius: BorderRadius.circular((16).w),
        border: Border.all(color: t.textPrimary, width: (2).w),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: (4).w),
          SizedBox(
            height: (56).w,
            child: Align(
              alignment: Alignment.topCenter,
              child: Container(
                width: (56).w,
                height: (56).w,
                decoration: BoxDecoration(
                  color: earned
                      ? t.warning.withValues(alpha: 25 / 255)
                      : t.bgSurface3,
                  borderRadius: BorderRadius.circular((16).w),
                  border: Border.all(
                    color: t.textPrimary,
                    width: (2).w,
                  ),
                ),
                child: Semantics(
                  label:
                      '${b.name} - ${earned ? "Sudah didapat" : "Belum didapat"}',
                  child: Center(
                    child: b.icon.startsWith('http')
                        ? CachedNetworkImage(
                            imageUrl: b.icon,
                            width: (36).w,
                            height: (36).w,
                            fit: BoxFit.contain,
                            placeholder: (_, __) => ExcludeSemantics(
                              child: Icon(
                                Icons.emoji_events_rounded,
                                size: (24).w,
                                color: earned ? t.warning : t.textHint,
                              ),
                            ),
                            errorWidget: (_, __, ___) => ExcludeSemantics(
                              child: Icon(
                                Icons.emoji_events_rounded,
                                size: (24).w,
                                color: earned ? t.warning : t.textHint,
                              ),
                            ),
                          )
                        : Text(
                            b.icon,
                            style: TextStyle(fontSize: (24).sp),
                          ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: (10).w),
          SizedBox(
            height: (36).w,
            child: Align(
              alignment: Alignment.topCenter,
              child: Text(
                b.name,
                style: GoogleFonts.nunito(
                  fontSize: (14).sp,
                  fontWeight: FontWeight.w800,
                  color: earned ? t.textPrimary : t.textHint,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          if (hasAnyDesc) ...[
            SizedBox(height: (4).w),
            SizedBox(
              height: (26).w,
              child: Align(
                alignment: Alignment.topCenter,
                child: b.description != null && b.description!.isNotEmpty
                    ? Text(
                        b.description!,
                        style: GoogleFonts.nunito(
                          fontSize: (11).sp,
                          color: t.textHint,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      )
                    : null,
              ),
            ),
          ],
          if (hasAnyCondition || hasAnyReward || hasAnyDate)
            SizedBox(height: (10).w),
          if (hasAnyCondition)
            SizedBox(
              height: (20).w,
              child: Align(
                alignment: Alignment.topCenter,
                child: condIcon != null && b.conditionValue != null
                    ? Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: (6).w,
                          vertical: (2).w,
                        ),
                        decoration: BoxDecoration(
                          color: t.bgSurface2,
                          borderRadius: BorderRadius.circular(
                            (50).w,
                          ),
                          border: Border.all(
                            color: t.border.withValues(alpha: 50 / 255),
                            width: (1).w,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ExcludeSemantics(
                              child: Icon(
                                condIcon,
                                size: (10).w,
                                color: t.textSecondary,
                              ),
                            ),
                            SizedBox(width: (3).w),
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                '$condLabel: ${b.conditionValue}',
                                style: GoogleFonts.nunito(
                                  fontSize: (10).sp,
                                  color: t.textSecondary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    : null,
              ),
            ),
          if (hasAnyReward || hasAnyDate)
            SizedBox(height: (10).w),
          if (hasAnyReward)
            SizedBox(
              height: (16).w,
              child: Align(
                alignment: Alignment.topCenter,
                child: b.rewardJewels > 0
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ExcludeSemantics(
                            child: Icon(
                              Icons.diamond_rounded,
                              size: (10).w,
                              color: t.info,
                            ),
                          ),
                          SizedBox(width: (2).w),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              '+${b.rewardJewels} jewels',
                              style: GoogleFonts.nunito(
                                fontSize: (11).sp,
                                color: t.info,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      )
                    : null,
              ),
            ),
          if (hasAnyDate) SizedBox(height: (10).w),
          if (hasAnyDate)
            SizedBox(
              height: (16).w,
              child: Align(
                alignment: Alignment.topCenter,
                child: earned && b.earnedAt != null
                    ? FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'Diraih ${_formatDate(b.earnedAt)}',
                          style: GoogleFonts.nunito(
                            fontSize: (10).sp,
                            color: t.textHint,
                          ),
                        ),
                      )
                    : null,
              ),
            ),
          const Spacer(),
        ],
      ),
    );

    final statusIconWidget = Container(
      width: (24).w,
      height: (24).w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: earned ? t.success : t.bgSurface3,
        border: Border.all(color: t.border, width: (2).w),
        boxShadow: [
          BoxShadow(
            color: t.border,
            offset: Offset((1).w, (1).w),
            blurRadius: 0,
          ),
        ],
      ),
      child: Center(
        child: earned
            ? ExcludeSemantics(
                child: Icon(
                  Icons.check_rounded,
                  color: t.accentText,
                  size: (16).w,
                ),
              )
            : ExcludeSemantics(
                child: Icon(
                  Icons.lock_rounded,
                  color: t.textHint,
                  size: (16).w,
                ),
              ),
      ),
    );

    final wrapped = Stack(
      clipBehavior: Clip.none,
      children: [
        cardBody,
        Positioned(
          top: -(8).w,
          right: -(8).w,
          child: statusIconWidget,
        ),
      ],
    );

    if (!earned) {
      return Opacity(
        opacity: 0.5,
        child: ColorFiltered(
          colorFilter: const ColorFilter.matrix(_grayscaleMatrix),
          child: wrapped,
        ),
      );
    }
    return wrapped;
  }
}

class FilterTab extends StatelessWidget {
  final String label;
  final int count;
  final bool isActive;
  final VoidCallback onTap;
  final BloomTheme t;

  const FilterTab({
    super.key,
    required this.label,
    required this.count,
    required this.isActive,
    required this.onTap,
    required this.t,
  });

  @override
  Widget build(BuildContext context) => Bounceable(
    onTap: onTap,
    child: Container(
      padding: EdgeInsets.symmetric(
        horizontal: (14).w,
        vertical: (6).w,
      ),
      decoration: BoxDecoration(
        color: isActive ? t.accent : t.bgSurface,
        borderRadius: BorderRadius.circular((50).w),
        border: Border.all(color: t.textPrimary, width: (2).w),
        boxShadow: [
          BoxShadow(
            color: t.textPrimary,
            offset: Offset((3).w, (3).w),
            blurRadius: 0,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              style: GoogleFonts.nunito(
                color: isActive ? t.accentText : t.textPrimary,
                fontSize: (13).sp,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          SizedBox(width: (6).w),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: (6).w,
              vertical: (1).w,
            ),
            decoration: BoxDecoration(
              color: isActive
                  ? t.accentText.withValues(alpha: 30 / 255)
                  : t.bgSurface2,
              borderRadius: BorderRadius.circular((50).w),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                '$count',
                style: GoogleFonts.nunito(
                  color: isActive ? t.accentText : t.textSecondary,
                  fontSize: (10).sp,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}