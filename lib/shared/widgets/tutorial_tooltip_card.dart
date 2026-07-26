import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../themes/bloom_theme.dart';
import 'game_3d_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TutorialTooltipCard extends StatelessWidget {
  final BloomTheme t;
  final String title;
  final String description;
  final bool isLast;
  final int step;
  final int total;
  final VoidCallback onNext;
  final VoidCallback onFinish;
  final bool enableStyledText;

  const TutorialTooltipCard({
    super.key,
    required this.t,
    required this.title,
    required this.description,
    required this.isLast,
    required this.step,
    required this.total,
    required this.onNext,
    required this.onFinish,
    this.enableStyledText = false,
  });

  TextSpan _buildStyledText(String text) {
    final spans = <TextSpan>[];
    final boldRegex = RegExp(r'\*\*(.*?)\*\*');
    final italicRegex = RegExp(r'\*(.*?)\*');
    int last = 0;
    for (final m in boldRegex.allMatches(text)) {
      if (m.start > last) {
        spans.addAll(_parseItalic(text.substring(last, m.start), italicRegex));
      }
      spans.add(
        TextSpan(
          text: m.group(1),
          style: const TextStyle(fontWeight: FontWeight.w900),
        ),
      );
      last = m.end;
    }
    if (last < text.length) {
      spans.addAll(_parseItalic(text.substring(last), italicRegex));
    }
    return TextSpan(children: spans);
  }

  List<TextSpan> _parseItalic(String text, RegExp regex) {
    final spans = <TextSpan>[];
    int last = 0;
    for (final m in regex.allMatches(text)) {
      if (m.start > last) {
        spans.add(TextSpan(text: text.substring(last, m.start)));
      }
      spans.add(
        TextSpan(
          text: m.group(1),
          style: const TextStyle(fontStyle: FontStyle.italic),
        ),
      );
      last = m.end;
    }
    if (last < text.length) {
      spans.add(TextSpan(text: text.substring(last)));
    }
    return spans;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all((20).w),
      decoration: BoxDecoration(
        color: t.bgSurface,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: (8).w,
                  vertical: (3).w,
                ),
                decoration: BoxDecoration(
                  color: t.primary,
                  borderRadius: BorderRadius.circular((6).w),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    '${step + 1}/$total',
                    style: GoogleFonts.nunito(
                      fontWeight: FontWeight.w800,
                      fontSize: (11).sp,
                      color: t.primaryContent,
                    ),
                  ),
                ),
              ),
              SizedBox(width: (10).w),
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.nunito(
                    fontWeight: FontWeight.w900,
                    fontSize: (16).sp,
                    color: t.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: (10).w),
          if (enableStyledText)
            Text.rich(
              _buildStyledText(description),
              style: GoogleFonts.nunito(
                fontSize: (13).sp,
                color: t.mutedText,
                fontWeight: FontWeight.w500,
              ),
            )
          else
            Text(
              description,
              style: GoogleFonts.nunito(
                fontSize: (13).sp,
                color: t.mutedText,
                fontWeight: FontWeight.w500,
              ),
            ),
          SizedBox(height: (16).w),
          SizedBox(
            width: double.infinity,
            child: Game3DButton(
              label: isLast ? 'Selesai' : 'Berikutnya',
              color: t.primary,
              shadowColor: t.textPrimary,
              textColor: t.primaryContent,
              horizontalPadding: (16).w,
              onTap: isLast ? onFinish : onNext,
            ),
          ),
        ],
      ),
    );
  }
}
