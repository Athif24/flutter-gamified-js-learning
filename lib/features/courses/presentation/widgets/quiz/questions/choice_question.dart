import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../../shared/themes/theme_provider.dart';
import '../../../../data/models/course_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChoiceQuestion extends StatelessWidget {
  static const _labels = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H'];
  List<Color> get _colors => [
    t.primary,
    t.secondary,
    t.info,
    t.warning,
    t.success,
    t.accent,
    t.info,
    t.warning,
  ];

  final List<QuizOption> options;
  final String? selectedId;
  final BloomTheme t;
  final Function(String optionId) onSelect;

  const ChoiceQuestion({
    super.key,
    required this.options,
    this.selectedId,
    required this.t,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final useGrid = MediaQuery.of(context).size.shortestSide >= 600 && options.length >= 3;
    final halfWidth = useGrid
        ? (MediaQuery.of(context).size.width - (30).w) / 2
        : null;

    final items = options.asMap().entries.map((e) {
      final idx = e.key;
      final opt = e.value;
      final isSel = selectedId == opt.id;
      final label = idx < _labels.length ? _labels[idx] : '${idx + 1}';
      final color = idx < _colors.length ? _colors[idx] : t.primary;

      Widget item = Semantics(
        button: true,
        label: 'Pilih ${opt.text}',
        child: Bounceable(
          onTap: () => onSelect(opt.id),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: EdgeInsets.only(bottom: (10).w),
            padding: EdgeInsets.symmetric(
              horizontal: (14).w,
              vertical: (12).w,
            ),
            decoration: BoxDecoration(
              color: isSel ? color.withValues(alpha: 0.12) : t.bgSurface,
              borderRadius: BorderRadius.circular((16).w),
              border: Border.all(
                color: isSel ? color : t.textPrimary,
                width: (2).w,
              ),
              boxShadow: isSel
                ? [
                    BoxShadow(
                      color: color.withValues(alpha: 0.4),
                      offset: Offset(0, (4).w),
                      blurRadius: 0,
                    ),
                  ]
                : [
                    BoxShadow(
                      color: t.textPrimary,
                      offset: Offset((3).w, (3).w),
                      blurRadius: 0,
                    ),
                  ],
            ),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: (32).w,
                  height: (32).w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSel ? color : color.withValues(alpha: 0.1),
                    border: Border.all(color: t.textPrimary, width: (2).w),
                    boxShadow: [
                      BoxShadow(
                        color: t.textPrimary,
                        offset: Offset((3).w, (3).w),
                        blurRadius: 0,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      label,
                      style: GoogleFonts.nunito(
                        color: isSel ? Colors.white : color,
                        fontWeight: FontWeight.w900,
                        fontSize: (13).sp,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: (14).w),
                Expanded(
                  child: Text(
                    opt.text,
                    style: GoogleFonts.nunito(
                      color: isSel ? color : t.textPrimary,
                      fontWeight: isSel ? FontWeight.w700 : FontWeight.w500,
                      fontSize: (14).sp,
                    ),
                  ),
                ),
                if (isSel)
                  Icon(Icons.check_circle_rounded, color: color, size: (20).w),
              ],
            ),
          ),
        ),
      ).animate(key: ValueKey(e.key)).fadeIn(delay: (50 * e.key).ms);

      return useGrid ? SizedBox(width: halfWidth, child: item) : item;
    }).toList();

    return useGrid
        ? Wrap(spacing: 0, runSpacing: 0, children: items)
        : Column(children: items);
  }
}