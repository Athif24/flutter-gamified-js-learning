import 'package:flutter/material.dart';
import '../themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoadingCircle extends StatelessWidget {
  final BloomTheme t;

  const LoadingCircle({super.key, required this.t});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: (40).w,
        height: (40).w,
        child: CircularProgressIndicator(
          color: t.accent,
          strokeWidth: (3).w,
        ),
      ),
    );
  }
}
