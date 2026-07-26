import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchCard extends StatelessWidget {
  final BloomTheme t;
  final ValueChanged<String> onChanged;
  const SearchCard({
    super.key,
    required this.t,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all((16).w),
      decoration: BoxDecoration(
        color: t.bgSurface,
        borderRadius: BorderRadius.circular((18).w),
        border: Border.all(
          color: t.textPrimary,
          width: (2).w,
        ),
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
          Text(
            'Cari Pemain',
            style: GoogleFonts.nunito(
              color: t.textPrimary,
              fontWeight: FontWeight.w700,
              fontSize: (12).sp,
            ),
          ),
          SizedBox(height: (8).w),
          Container(
            decoration: BoxDecoration(
              color: t.bgPrimary,
              borderRadius: BorderRadius.circular((10).w),
              border: Border.all(color: t.textPrimary.withValues(alpha: 0.3), width: (1).w),
            ),
            child: Semantics(
              label: 'Cari pemain',
              child: TextField(
                onChanged: onChanged,
                style: GoogleFonts.nunito(
                  color: t.textPrimary,
                  fontSize: (13).sp,
                ),
                decoration: InputDecoration(
                  hintText: 'Ketik nama pemain...',
                  hintStyle: GoogleFonts.nunito(
                    color: t.mutedText,
                    fontSize: (13).sp,
                  ),
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: t.mutedText,
                    size: (20).w,
                  ),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: (12).w,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
