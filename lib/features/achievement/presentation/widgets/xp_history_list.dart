import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';import '../../../../shared/themes/theme_provider.dart';
import '../../../../core/utils/number_formatter.dart';
import '../../data/models/achievement_model.dart';
import '../utils/date_utils.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class XpHistoryList extends ConsumerStatefulWidget {
  final List<XpHistoryEntry> entries;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasMore;
  final VoidCallback? onLoadMore;

  const XpHistoryList({
    super.key,
    required this.entries,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.hasMore = false,
    this.onLoadMore,
  });

  @override
  ConsumerState<XpHistoryList> createState() => _XpHistoryListState();
}

class _SourceConfig {
  final IconData icon;
  final String label;
  final Color color;
  final Color bg;
  const _SourceConfig({
    required this.icon,
    required this.label,
    required this.color,
    required this.bg,
  });
}

class _XpHistoryListState extends ConsumerState<XpHistoryList> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!widget.hasMore || widget.isLoadingMore || widget.onLoadMore == null) {
      return;
    }
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    if (currentScroll >= maxScroll * 0.8) {
      widget.onLoadMore!();
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  Map<String, _SourceConfig> _sourceConfig(BloomTheme t) => {
    'quiz': _SourceConfig(
      icon: Icons.code_rounded,
      label: 'Quiz',
      color: t.primary,
      bg: t.primary.withValues(alpha: 25/255),
    ),
    'lesson': _SourceConfig(
      icon: Icons.menu_book_rounded,
      label: 'Pelajaran',
      color: t.success,
      bg: t.success.withValues(alpha: 25/255),
    ),
    'bonus': _SourceConfig(
      icon: Icons.card_giftcard_rounded,
      label: 'Bonus',
      color: t.secondary,
      bg: t.secondary.withValues(alpha: 25/255),
    ),
    'unit': _SourceConfig(
      icon: Icons.folder_rounded,
      label: 'Unit',
      color: t.info,
      bg: t.info.withValues(alpha: 25/255),
    ),
    'course': _SourceConfig(
      icon: Icons.school_rounded,
      label: 'Kursus',
      color: t.warning,
      bg: t.warning.withValues(alpha: 25/255),
    ),
  };

  String _formatDateGroup(String dateStr) {
    final date = DateTime.tryParse(dateStr);
    if (date == null) return dateStr;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final dateDay = DateTime(date.year, date.month, date.day);

    if (dateDay == today) return 'Hari Ini';
    if (dateDay == yesterday) return 'Kemarin';

    return '${date.day} ${monthsId[date.month - 1]} ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final t = ref.watch(currentThemeProvider);
    final sorted = List<XpHistoryEntry>.from(widget.entries)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    final Map<String, List<XpHistoryEntry>> groups = {};
    for (final entry in sorted) {
      final key = _formatDateGroup(entry.createdAt);
      groups.putIfAbsent(key, () => []);
      groups[key]!.add(entry);
    }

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
          Row(
            children: [
              ExcludeSemantics(
                child: Icon(
                  Icons.history_rounded,
                  color: t.mutedText,
                  size: (20).w,
                ),
              ),
              SizedBox(width: (8).w),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  'Riwayat XP',
                  style: GoogleFonts.nunito(
                    color: t.textPrimary,
                    fontSize: (16).sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              if (sorted.isNotEmpty || widget.isLoading) const Spacer(),
              if (sorted.isNotEmpty && !widget.isLoading)
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    'Total ${sorted.length} transaksi',
                    style: GoogleFonts.nunito(
                      color: t.mutedText,
                      fontSize: (14).sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: (16).w),
          if (widget.isLoading)
            _loadingSkeleton(t)
          else if (sorted.isEmpty)
            _emptyState(t)
          else
            _buildList(t, groups),
        ],
      ),
    );
  }

  Widget _loadingSkeleton(BloomTheme t) {
    return Column(
      children: List.generate(
        6,
        (i) => Padding(
          padding: EdgeInsets.only(top: i == 0 ? 0 : (8).w),
          child:
              Container(
                    height: (56).w,
                    decoration: BoxDecoration(
                      color: t.bgSurface2,
                      borderRadius: BorderRadius.circular(
                        (12).w,
                      ),
                    ),
                  )
                  .animate(onPlay: (c) => c.repeat())
                  .shimmer(duration: 1200.ms, color: t.bgSurface3),
        ),
      ),
    );
  }

  Widget _buildList(BloomTheme t, Map<String, List<XpHistoryEntry>> groups) {
    final groupList = groups.entries.toList();

    final children = groupList.asMap().entries.expand((groupEntry) {
      final groupIdx = groupEntry.key;
      final dateLabel = groupEntry.value.key;
      final groupEntries = groupEntry.value.value;

      final items = <Widget>[];

      items.add(
        Padding(
          padding: EdgeInsets.only(top: groupIdx == 0 ? 0 : (20).w),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                      child: Divider(
                        color: t.textPrimary.withValues(alpha: 25/255),
                        height: (1).w,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: (10).w,
                    ),
                    child: Text(
                      dateLabel,
                      style: GoogleFonts.nunito(
                        color: t.mutedText.withValues(alpha: 102/255),
                        fontSize: (11).sp,
                        fontWeight: FontWeight.w800,
                        letterSpacing: (1.1).w,
                      ),
                    ),
                  ),
                  Expanded(
                      child: Divider(
                        color: t.textPrimary.withValues(alpha: 25/255),
                        height: (1).w,
                    ),
                  ),
                ],
              ),
              SizedBox(height: (8).w),
            ],
          ),
        ),
      );

      for (final entry in groupEntries.asMap().entries) {
        if (entry.key > 0) items.add(SizedBox(height: (8).w));
        items.add(_buildEntry(t, entry.value, groupIdx, entry.key));
      }

      return items;
    }).toList();

    if (widget.isLoadingMore) {
      children.add(
        Padding(
          padding: EdgeInsets.only(top: (8).w),
          child:
              Container(
                    height: (56).w,
                    decoration: BoxDecoration(
                      color: t.bgSurface2,
                      borderRadius: BorderRadius.circular(
                        (12).w,
                      ),
                    ),
                  )
                  .animate(onPlay: (c) => c.repeat())
                  .shimmer(duration: 1200.ms, color: t.bgSurface3),
              ),
            );
        }

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: (384).w),
      child: ListView.builder(
        controller: _scrollController,
        shrinkWrap: true,
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: children.length,
        itemBuilder: (_, i) => children[i],
      ),
    );
  }

  Widget _buildEntry(
    BloomTheme t,
    XpHistoryEntry e,
    int groupIdx,
    int entryIdx,
  ) {
    final totalIdx = groupIdx * 100 + entryIdx;
    final cfg =
        _sourceConfig(t)[e.sourceType] ??
        _SourceConfig(
          icon: Icons.star_rounded,
          label: e.sourceType,
          color: t.mutedText,
          bg: t.bgSurface2,
        );
    final icon = cfg.icon;
    final label = cfg.label;
    final iconColor = cfg.color;
    final bgColor = cfg.bg;
    final dateTime = DateTime.tryParse(e.createdAt);
    final time = dateTime != null
        ? '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}'
        : null;

    return Container(
          padding: EdgeInsets.symmetric(
            horizontal: (16).w,
            vertical: (10).w,
          ),
          decoration: BoxDecoration(
            color: t.bgSurface2.withValues(alpha: 102/255),
            borderRadius: BorderRadius.circular((12).w),
            border: Border.all(color: t.textPrimary.withAlpha(25)),
          ),
          child: Row(
            children: [
              Container(
                width: (36).w,
                height: (36).w,
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular((12).w),
                  border: Border.all(color: iconColor.withValues(alpha: 76/255)),
                ),
                child: ExcludeSemantics(child: Icon(icon, color: iconColor, size: (18).w)),
              ),
              SizedBox(width: (12).w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        label,
                        style: GoogleFonts.nunito(
                          color: t.textPrimary,
                          fontWeight: FontWeight.w800,
                          fontSize: (14).sp,
                        ),
                      ),
                    ),
                    if (time != null)
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          time,
                          style: GoogleFonts.nunito(
                            color: t.mutedText.withValues(alpha: 128/255),
                            fontSize: (11).sp,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: (10).w,
                  vertical: (2).w,
                ),
                decoration: BoxDecoration(
                  color: t.warning.withValues(alpha: 25/255),
                  borderRadius: BorderRadius.circular((50).w),
                  border: Border.all(
                    color: t.warning.withValues(alpha: 102/255),
                    width: (2).w,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ExcludeSemantics(
                      child: Icon(
                        Icons.bolt_rounded,
                        color: t.warning,
                        size: (14).w,
                      ),
                    ),
                    SizedBox(width: (3).w),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        '+${formatNumber(e.earnedXp)}',
                        style: GoogleFonts.nunito(
                          color: t.warning,
                          fontWeight: FontWeight.w800,
                          fontSize: (14).sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        )
        .animate()
        .fadeIn(delay: Duration(milliseconds: totalIdx * 30))
        .slideX(begin: 0.05);
  }

  Widget _emptyState(BloomTheme t) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: (32).w),
      child: Column(
        children: [
          ExcludeSemantics(
            child: Icon(
              Icons.bolt_rounded,
              size: (48).w,
              color: t.mutedText,
            ),
          ),
          SizedBox(height: (12).w),
          Text(
            'Belum ada XP yang dikumpulkan',
            style: GoogleFonts.nunito(
              color: t.mutedText,
              fontSize: (14).sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: (4).w),
          Text(
            'Selesaikan quiz atau pelajaran untuk mendapat XP',
            style: GoogleFonts.nunito(
              color: t.mutedText,
              fontSize: (12).sp,
            ),
          ),
        ],
      ),
    );
  }
}