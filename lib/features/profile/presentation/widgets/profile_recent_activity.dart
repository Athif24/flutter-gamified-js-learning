import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../shared/themes/theme_provider.dart';
import '../../../../core/utils/number_formatter.dart';
import '../../data/models/profile_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileRecentActivity extends StatelessWidget {
  final BloomTheme t;
  final List<RecentXpEntry> entries;
  const ProfileRecentActivity({
    super.key,
    required this.t,
    required this.entries,
  });

  static const _sourceConfig = {
    'quiz': {'icon': Icons.code_rounded, 'label': 'Quiz'},
    'lesson': {'icon': Icons.menu_book_rounded, 'label': 'Lesson'},
    'bonus': {'icon': Icons.card_giftcard_rounded, 'label': 'Bonus'},
    'unit': {'icon': Icons.folder_rounded, 'label': 'Unit Selesai'},
    'course': {'icon': Icons.school_rounded, 'label': 'Kursus Selesai'},
  };

  String _dateLabel(String dateStr) {
    final d = DateTime.tryParse(dateStr);
    if (d == null) return dateStr;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final dateDay = DateTime(d.year, d.month, d.day);
    if (dateDay == today) return 'Hari ini';
    if (dateDay == yesterday) return 'Kemarin';
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }

  String _timeStr(String dateStr) {
    final d = DateTime.tryParse(dateStr);
    if (d == null) return '';
    return '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final totalXp = entries.fold<int>(0, (sum, e) => sum + e.xpEarned);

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
              ExcludeSemantics(
                child: Icon(
                  Icons.timeline_rounded,
                  color: t.warning,
                  size: (20).w,
                ),
              ),
              SizedBox(width: (8).w),
              Text(
                'Aktivitas Terbaru',
                style: GoogleFonts.nunito(
                  color: t.textPrimary,
                  fontSize: (16).sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: (10).w,
                  vertical: (4).w,
                ),
                decoration: BoxDecoration(
                  color: t.warning.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular((50).w),
                  border: Border.all(
                    color: t.textPrimary.withValues(alpha: 0.35),
                    width: (1).w,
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
                        '+${formatNumber(totalXp)} XP',
                        style: GoogleFonts.nunito(
                          color: t.warning,
                          fontSize: (11).sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: (16).w),
          if (entries.isEmpty)
            _emptyActivity(t, context)
          else
            ConstrainedBox(
              constraints: BoxConstraints(maxHeight: (320).w),
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: entries.length,
                separatorBuilder: (_, __) =>
                    SizedBox(height: (8).w),
                itemBuilder: (ctx, i) => _buildEntry(t, entries[i], context),
              ),
            ),
        ],
      ),
    ).animate().fadeIn(delay: 200.ms);
  }

  Widget _buildEntry(BloomTheme t, RecentXpEntry e, BuildContext context) {
    final cfg = _sourceConfig[e.sourceType] ?? _sourceConfig['lesson']!;
    final icon = cfg['icon'] as IconData;
    final label = cfg['label'] as String;

    Color iconColor;
    Color bgColor;
    switch (e.sourceType) {
      case 'quiz':
        iconColor = t.primary;
        bgColor = t.primary.withValues(alpha: 0.1);
        break;
      case 'bonus':
        iconColor = t.secondary;
        bgColor = t.secondary.withValues(alpha: 0.1);
        break;
      default:
        iconColor = t.success;
        bgColor = t.success.withValues(alpha: 0.1);
    }

    return Padding(
      padding: EdgeInsets.zero,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: (12).w,
          vertical: (10).w,
        ),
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
              width: (36).w,
              height: (36).w,
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular((12).w),
                border: Border.all(
                  color: t.textPrimary.withValues(alpha: 0.35),
                  width: (1).w,
                ),
              ),
              child: ExcludeSemantics(
                child: Icon(icon, color: iconColor, size: (16).w),
              ),
            ),
            SizedBox(width: (12).w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: GoogleFonts.nunito(
                      color: t.textPrimary,
                      fontSize: (14).sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    '${_dateLabel(e.createdAt)} • ${_timeStr(e.createdAt)}',
                    style: GoogleFonts.nunito(
                      color: t.textHint,
                      fontSize: (11).sp,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: (10).w,
                vertical: (4).w,
              ),
              decoration: BoxDecoration(
                color: t.warning.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular((50).w),
                border: Border.all(
                  color: t.textPrimary.withValues(alpha: 0.35),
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
                  Text(
                    '+${formatNumber(e.xpEarned)}',
                    style: GoogleFonts.nunito(
                      color: t.warning,
                      fontSize: (14).sp,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ).animate().fadeIn(),
    );
  }

  Widget _emptyActivity(BloomTheme t, BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: (40).w),
      decoration: BoxDecoration(
        color: t.bgSurface2,
        borderRadius: BorderRadius.circular((16).w),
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
        children: [
          ExcludeSemantics(
            child: Icon(
              Icons.bolt_rounded,
              size: (40).w,
              color: t.mutedText,
            ),
          ),
          SizedBox(height: (8).w),
          Text(
            'Belum ada aktivitas terbaru',
            style: GoogleFonts.nunito(
              color: t.mutedText,
              fontSize: (13).sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: (4).w),
          Text(
            'Selesaikan quiz atau lesson untuk mulai kumpulkan XP.',
            style: GoogleFonts.nunito(
              color: t.mutedText,
              fontSize: (11).sp,
            ),
          ),
        ],
      ),
    );
  }
}