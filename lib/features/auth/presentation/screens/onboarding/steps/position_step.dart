import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class PositionStep extends ConsumerWidget {
  const PositionStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(currentThemeProvider);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: (24).w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(flex: 2),
          ExcludeSemantics(child: Icon(Icons.celebration_rounded, size: (64).w, color: t.primary)),
          SizedBox(height: (16).w),
          Text(
            'Siap Memulai!',
            style: GoogleFonts.nunito(
              fontSize: (24).sp,
              fontWeight: FontWeight.w900,
              color: t.textPrimary,
            ),
          ),
          SizedBox(height: (8).w),
          Text(
            'Ini posisi awal kamu. Yuk kejar yang terbaik!',
            textAlign: TextAlign.center,
            style: GoogleFonts.nunito(
              fontSize: (13).sp,
              color: t.mutedText,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: (28).w),
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  t: t,
                  icon: Icons.stars_rounded,
                  label: 'XP Awal',
                  value: '0',
                ),
              ),
              SizedBox(width: (12).w),
              Expanded(
                child: _StatCard(
                  t: t,
                  icon: Icons.monitor_heart_rounded,
                  label: 'Level',
                  value: '1',
                ),
              ),
              SizedBox(width: (12).w),
              Expanded(
                child: _StatCard(
                  t: t,
                  icon: Icons.leaderboard_rounded,
                  label: 'Peringkat',
                  value: '-',
                ),
              ),
            ],
          ),
          SizedBox(height: (28).w),
          Container(
            padding: EdgeInsets.all((18).w),
            decoration: BoxDecoration(
              color: t.bgSurface2,
              borderRadius: BorderRadius.circular((16).w),
              border: Border.all(color: t.border),
            ),
            child: Row(
              children: [
                ExcludeSemantics(
                  child: Icon(
                    Icons.format_quote_rounded,
                    color: t.primary,
                    size: (28).w,
                  ),
                ),
                SizedBox(width: (12).w),
                Expanded(
                  child: Text(
                    'Perjalanan sejauh ribuan kilometer dimulai dari satu langkah.',
                    style: GoogleFonts.nunito(
                      fontSize: (12).sp,
                      color: t.textPrimary,
                      fontWeight: FontWeight.w600,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Spacer(flex: 3),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final BloomTheme t;
  final IconData icon;
  final String label;
  final String value;
  const _StatCard({
    required this.t,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: (16).w, horizontal: (4).w),
      decoration: BoxDecoration(
        color: t.bgSurface2,
        borderRadius: BorderRadius.circular((14).w),
        border: Border.all(color: t.border),
      ),
      child: Column(
        children: [
          ExcludeSemantics(child: Icon(icon, color: t.primary, size: (24).w)),
          SizedBox(height: (6).w),
          Text(
            value,
            style: GoogleFonts.nunito(
              fontSize: (18).sp,
              fontWeight: FontWeight.w900,
              color: t.textPrimary,
            ),
          ),
          SizedBox(height: (2).w),
          Text(
            label,
            style: GoogleFonts.nunito(
              fontSize: (10).sp,
              color: t.mutedText,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}