import 'package:flutter/material.dart';
import '../../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Separator extends StatelessWidget {
  final BloomTheme t;
  const Separator({
    super.key,
    required this.t,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: (4).w),
      child: Row(
        children: [
          Expanded(
            child: CustomPaint(
              painter: DashedLinePainter(
                color: t.mutedText,
                strokeWidth: (1.5).w,
                dash: (6).w,
                gap: (4).w,
              ),
              child: SizedBox(height: (2).w),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: (8).w),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(3, (i) => Padding(
                padding: EdgeInsets.symmetric(horizontal: (2).w),
                child: Transform.rotate(
                  angle: 0.785,
                  child: Container(
                    width: (6).w,
                    height: (6).w,
                    color: t.mutedText,
                  ),
                ),
              )),
            ),
          ),
          Expanded(
            child: CustomPaint(
              painter: DashedLinePainter(
                color: t.mutedText,
                strokeWidth: (1.5).w,
                dash: (6).w,
                gap: (4).w,
              ),
              child: SizedBox(height: (2).w),
            ),
          ),
        ],
      ),
    );
  }
}

class DashedLinePainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dash;
  final double gap;
  const DashedLinePainter({
    required this.color,
    this.strokeWidth = 1.5,
    this.dash = 6.0,
    this.gap = 4.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;
    double x = 0;
    while (x < size.width) {
      final end = (x + dash).clamp(0, size.width).toDouble();
      canvas.drawLine(Offset(x, size.height / 2), Offset(end, size.height / 2), paint);
      x += dash + gap;
    }
  }

  @override
  bool shouldRepaint(DashedLinePainter oldDelegate) => color != oldDelegate.color;
}
