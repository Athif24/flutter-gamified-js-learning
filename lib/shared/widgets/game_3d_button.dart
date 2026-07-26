import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class Game3DButton extends ConsumerStatefulWidget {
  final String? label;
  final Widget? child;
  final Color color;
  final Color shadowColor;
  final Color textColor;
  final VoidCallback? onTap;
  final bool isLoading;
  final double horizontalPadding;
  final double verticalPadding;

  const Game3DButton({
    super.key,
    this.label,
    this.child,
    required this.color,
    required this.shadowColor,
    required this.textColor,
    this.onTap,
    this.isLoading = false,
    this.horizontalPadding = 0,
    this.verticalPadding = 0,
  }) : assert(
         label != null || child != null,
         'Either label or child must be provided',
       );

  @override
  ConsumerState<Game3DButton> createState() => _Game3DButtonState();
}

class _Game3DButtonState extends ConsumerState<Game3DButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final isDisabled = widget.onTap == null && !widget.isLoading;
    final hPad = widget.horizontalPadding > 0
        ? widget.horizontalPadding
        : (16).w;
    final vPad = widget.verticalPadding > 0
        ? widget.verticalPadding
        : (8).w;
    final faceColor = isDisabled ? const Color(0xFFE5E5E5) : widget.color;
    final shadow = isDisabled ? const Color(0xFFC0C0C0) : widget.shadowColor;
    final txtColor = isDisabled ? const Color(0xFF666666) : widget.textColor;

    return Semantics(
      button: true,
      label: widget.label ?? 'Tombol',
      enabled: !isDisabled,
      onTap: widget.onTap,
      child: GestureDetector(
        onTapDown: widget.onTap != null
            ? (_) {
                if (mounted) setState(() => _pressed = true);
              }
            : null,
        onTapUp: widget.onTap != null
            ? (_) {
                if (mounted) setState(() => _pressed = false);
                widget.onTap?.call();
              }
            : null,
        onTapCancel: () {
          if (mounted) setState(() => _pressed = false);
        },
        child: AnimatedContainer(
        duration: const Duration(milliseconds: 80),
        transform: Matrix4.translationValues(0, _pressed ? (2.0).w : 0.0, 0),
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(
          horizontal: hPad,
          vertical: vPad,
        ),
        decoration: BoxDecoration(
          color: faceColor,
          borderRadius: BorderRadius.circular((10).w),
          border: Border.all(
            color: _pressed ? Colors.transparent : shadow,
            width: (2).w,
          ),
          boxShadow: _pressed
              ? null
              : [
                  BoxShadow(
                    color: shadow,
                    offset: Offset((3).w, (3).w),
                    blurRadius: 0,
                  ),
                ],
        ),
        child: widget.isLoading
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: (20).w,
                    height: (20).w,
                    child: CircularProgressIndicator(
                      strokeWidth: (2.5).w,
                      color: txtColor,
                    ),
                  ),
                  SizedBox(width: (10).w),
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        widget.label ?? '',
                        style: GoogleFonts.nunito(
                          fontWeight: FontWeight.w800,
                          fontSize: (14).sp,
                          color: txtColor,
                          letterSpacing: (0.5).w,
                        ),
                      ),
                    ),
                  ),
                ],
              )
            : (widget.child != null
                ? FittedBox(
                    fit: BoxFit.scaleDown,
                    child: widget.child!,
                  )
                : FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      widget.label!,
                      style: GoogleFonts.nunito(
                        fontWeight: FontWeight.w800,
                        fontSize: (14).sp,
                        color: txtColor,
                        letterSpacing: (0.5).w,
                      ),
                    ),
                  )),
        ),
      ),
    );
  }
}
