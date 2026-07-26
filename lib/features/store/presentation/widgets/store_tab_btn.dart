import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../shared/themes/theme_provider.dart';

import '../providers/store_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StoreTabBtn extends ConsumerWidget {
  final BloomTheme t;
  final IconData icon;
  final String label;
  final int idx, cur;
  final WidgetRef ref;

  const StoreTabBtn({
    super.key,
    required this.t,
    required this.icon,
    required this.label,
    required this.idx,
    required this.cur,
    required this.ref,
  });

  @override
  Widget build(BuildContext context, WidgetRef _) {
    final sel = idx == cur;
    return Bounceable(
      onTap: () {
        ref.read(storeTabProvider.notifier).state = idx;
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(
          horizontal: (16).w,
          vertical: (8).w,
        ),
        decoration: BoxDecoration(
          color: sel ? t.primary : t.bgSurface,
          borderRadius: BorderRadius.circular((50).w),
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
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ExcludeSemantics(
              child: Icon(
                icon,
                size: (16).w,
                color: sel ? t.primaryContent : t.textPrimary,
              ),
            ),
            SizedBox(width: (6).w),
            Text(
              label,
              style: GoogleFonts.nunito(
                color: sel ? t.primaryContent : t.textPrimary,
                fontWeight: FontWeight.w800,
                fontSize: (14).sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}