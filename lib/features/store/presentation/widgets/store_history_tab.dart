import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../shared/themes/theme_provider.dart';
import '../../../../shared/widgets/error_body.dart';
import '../../../../core/utils/number_formatter.dart';
import '../../../../core/utils/error_helper.dart';
import '../../../../core/constants/app_strings.dart';
import '../../data/models/store_model.dart';
import '../providers/store_provider.dart';
import '../widgets/store_skeleton.dart';
import '../widgets/store_empty_state.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

const _sourceBadgeColors = <String, Color>{
  'lesson': Color(0xFF22C55E),
  'quiz': Color(0xFF3B82F6),
  'badge': Color(0xFFF59E0B),
  'level_up': Color(0xFF8B5CF6),
  'event': Color(0xFFEC4899),
  'store': Color(0xFFEF4444),
  'admin': Color(0xFF6B7280),
  'mystery_box': Color(0xFFA855F7),
};

class StoreHistoryTab extends ConsumerStatefulWidget {
  const StoreHistoryTab({super.key});

  @override
  ConsumerState<StoreHistoryTab> createState() => _StoreHistoryTabState();
}

class _StoreHistoryTabState extends ConsumerState<StoreHistoryTab> {
  String _sourceFilter = 'all';

  @override
  Widget build(BuildContext context) {
    final t = ref.watch(currentThemeProvider);
    final histAsync = ref.watch(jewelHistoryProvider);

    final allTx = histAsync.maybeWhen(
      data: (list) => list,
      orElse: () => <JewelTransaction>[],
    );
    final filtered = _sourceFilter == 'all'
        ? allTx
        : allTx.where((tx) => tx.source == _sourceFilter).toList();

    return Padding(
      padding: EdgeInsets.fromLTRB(
        (20).w,
        (20).w,
        (20).w,
        0,
      ),
      child: Column(
        children: [
          // Dropdown filter
          Row(
            children: [
              ExcludeSemantics(
                child: Icon(
                  Icons.filter_alt_rounded,
                  size: (16).w,
                  color: t.mutedText,
                ),
              ),
              SizedBox(width: (6).w),
              Text(
                'Filter:',
                style: GoogleFonts.nunito(
                  color: t.mutedText,
                  fontWeight: FontWeight.w600,
                  fontSize: (13).sp,
                ),
              ),
              SizedBox(width: (8).w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: (12).w),
                decoration: BoxDecoration(
                  color: t.bgSurface,
                  borderRadius: BorderRadius.circular((12).w),
                  border: Border.all(
                    color: t.textPrimary,
                    width: (1.5).w,
                  ),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _sourceFilter,
                    isDense: true,
                    dropdownColor: t.bgSurface,
                    style: GoogleFonts.nunito(
                      color: t.textPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: (13).sp,
                    ),
                    items: [
                      const DropdownMenuItem(
                        value: 'all',
                        child: Text('Semua Source'),
                      ),
                      ...jewelSourceLabels.entries.map(
                        (e) => DropdownMenuItem(
                          value: e.key,
                          child: Text(e.value),
                        ),
                      ),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => _sourceFilter = v);
                    },
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: (16).w),

          // Table
          Expanded(
            child: histAsync.when(
              loading: () => StoreSkeleton(t: t, tabId: 2),
              error: (e, _) => ErrorBody(
                t: t,
                title: AppStrings.errLoadJewelHistory,
                message: sanitizeErrorMessage(e),
                onRetry: () => ref.invalidate(jewelHistoryProvider),
              ),
              data: (list) {
                if (list.isEmpty) {
                  return StoreEmptyState(
                    t: t,
                    emoji: '📜',
                    title: 'Belum ada riwayat transaksi',
                    subtitle: 'Transaksi jewels kamu akan muncul di sini',
                  );
                }
                if (filtered.isEmpty) {
                  return StoreEmptyState(
                    t: t,
                    emoji: '🔍',
                    title: 'Tidak ada transaksi',
                    subtitle: '',
                  );
                }
                return SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Container(
                      decoration: BoxDecoration(
                        color: t.bgSurface,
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
                      child: DataTable(
                        headingRowColor: WidgetStatePropertyAll(t.bgSurface2),
                        columnSpacing: (24).w,
                        dataRowMinHeight: (44).w,
                        dataRowMaxHeight: (56).w,
                        columns: [
                          DataColumn(
                            label: Text(
                              'Tanggal',
                              style: GoogleFonts.nunito(
                                color: t.mutedText,
                                fontWeight: FontWeight.w700,
                                fontSize: (12).sp,
                              ),
                            ),
                          ),
                          DataColumn(
                            label: Text(
                              'Source',
                              style: GoogleFonts.nunito(
                                color: t.mutedText,
                                fontWeight: FontWeight.w700,
                                fontSize: (12).sp,
                              ),
                            ),
                          ),
                          DataColumn(
                            label: Text(
                              'Amount',
                              style: GoogleFonts.nunito(
                                color: t.mutedText,
                                fontWeight: FontWeight.w700,
                                fontSize: (12).sp,
                              ),
                            ),
                            numeric: true,
                          ),
                          DataColumn(
                            label: Text(
                              'Balance After',
                              style: GoogleFonts.nunito(
                                color: t.mutedText,
                                fontWeight: FontWeight.w700,
                                fontSize: (12).sp,
                              ),
                            ),
                            numeric: true,
                          ),
                        ],
                        rows: filtered.map((tx) {
                          final isEarn = tx.amount >= 0;
                          return DataRow(
                            cells: [
                              DataCell(
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    formatDate(tx.createdAt),
                                    style: GoogleFonts.nunito(
                                      color: t.textPrimary,
                                      fontSize: (12).sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                              DataCell(
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: (6).w,
                                    vertical: (2).w,
                                  ),
                                  decoration: BoxDecoration(
                                    color:
                                        (_sourceBadgeColors[tx.source] ??
                                                t.mutedText)
                                            .withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(
                                      (4).w,
                                    ),
                                  ),
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      jewelSourceLabels[tx.source] ?? tx.source,
                                      style: GoogleFonts.nunito(
                                        color:
                                            _sourceBadgeColors[tx.source] ??
                                            t.mutedText,
                                        fontSize: (11).sp,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              DataCell(
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    '${isEarn ? '+' : ''}${formatNumber(tx.amount)}',
                                    style: GoogleFonts.nunito(
                                      color: isEarn ? t.success : t.error,
                                      fontWeight: FontWeight.w900,
                                      fontSize: (13).sp,
                                    ),
                                    textAlign: TextAlign.right,
                                  ),
                                ),
                              ),
                              DataCell(
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    ExcludeSemantics(
                                      child: Icon(
                                        Icons.diamond,
                                        size: (14).w,
                                        color: t.info,
                                      ),
                                    ),
                                    SizedBox(width: (4).w),
                                    FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        formatNumber(tx.balanceAfter ?? 0),
                                        style: GoogleFonts.nunito(
                                          color: t.textPrimary,
                                          fontWeight: FontWeight.w800,
                                          fontSize: (13).sp,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}