import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class EssayQuestion extends StatefulWidget {
  final BloomTheme t;
  final Function(String) onChanged;

  const EssayQuestion({super.key, required this.t, required this.onChanged});

  @override
  State<EssayQuestion> createState() => _EssayQuestionState();
}

class _EssayQuestionState extends State<EssayQuestion> {
  final _controller = TextEditingController();
  static const _maxChars = 500;
  int _charCount = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        padding: EdgeInsets.symmetric(
          horizontal: (14).w,
          vertical: (8).w,
        ),
        decoration: BoxDecoration(
          color: widget.t.info.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular((12).w),
        ),
        child: Row(
          children: [
            Icon(Icons.edit_rounded, color: widget.t.info, size: (16).w),
            SizedBox(width: (8).w),
            Expanded(
              child: Text(
                'Tulis jawabanmu dengan jelas dan lengkap',
                style: GoogleFonts.nunito(
                  color: widget.t.info,
                  fontSize: (12).sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
      SizedBox(height: (12).w),
      Container(
        decoration: BoxDecoration(
          color: widget.t.bgSurface,
          borderRadius: BorderRadius.circular((16).w),
          border: Border.all(color: widget.t.border),
        ),
        child: TextField(
          controller: _controller,
          minLines: 4,
          maxLines: MediaQuery.of(context).orientation == Orientation.landscape
              ? 5
              : 8,
          maxLength: _maxChars,
          buildCounter:
              (_, {required currentLength, required isFocused, maxLength}) =>
                  null,
          onChanged: (v) {
            setState(() {
              _charCount = v.length;
            });
            widget.onChanged(v);
          },
          style: GoogleFonts.nunito(
            fontSize: (14).sp,
            color: widget.t.textPrimary,
            height: 1.6,
          ),
          decoration: InputDecoration(
            hintText:
                'Tulis jawaban essay di sini...\n\nContoh: var dapat di-reassign dan di-redeclare, sedangkan let hanya bisa di-reassign...',
            hintStyle: GoogleFonts.nunito(
              color: widget.t.mutedText,
              fontSize: (13).sp,
              height: 1.6,
            ),
            border: InputBorder.none,
            contentPadding: EdgeInsets.all((16).w),
            counterText: '',
          ),
        ),
      ),
      Padding(
        padding: EdgeInsets.only(
          top: (8).w,
          left: (4).w,
        ),
        child: Text(
          '$_charCount/$_maxChars',
          style: GoogleFonts.nunito(
            color: _charCount > _maxChars * 0.9
                ? widget.t.error
                : widget.t.mutedText,
            fontSize: (11).sp,
          ),
        ),
      ),
    ],
  );
}