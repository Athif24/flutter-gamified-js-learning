import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class WelcomeStep extends ConsumerWidget {
  const WelcomeStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(currentThemeProvider);

    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: (24).w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ExcludeSemantics(
                  child: Icon(
                    Icons.auto_awesome_rounded,
                    size: (56).w,
                    color: t.primary,
                  ),
                ),
                SizedBox(height: (12).w),
                Text(
                  'Selamat Datang, Developer Baru!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.nunito(
                    fontSize: (22).sp,
                    fontWeight: FontWeight.w900,
                    color: t.textPrimary,
                  ),
                ),
                SizedBox(height: (6).w),
                Text(
                  'Siap-siap jadi master JavaScript bareng Bloom',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.nunito(
                    fontSize: (16).sp,
                    color: t.mutedText,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: (20).w),
                ..._benefits.map(
                  (b) => _BenefitCard(
                    t: t,
                    icon: b.icon,
                    title: b.title,
                    desc: b.desc,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BenefitData {
  final IconData icon;
  final String title;
  final String desc;
  const _BenefitData(this.icon, this.title, this.desc);
}

const _benefits = [
  _BenefitData(
    Icons.code_rounded,
    'Belajar Interaktif',
    'Materi step-by-step dengan quiz seru dan tantangan coding',
  ),
  _BenefitData(
    Icons.military_tech_rounded,
    'Naik Level & Dapat Badge',
    'Kumpulkan XP, streaks, dan badge keren setiap progres',
  ),
  _BenefitData(
    Icons.diamond_rounded,
    'Tantangan Harian',
    'Jaga streak harian buat unlock reward spesial',
  ),
  _BenefitData(
    Icons.groups_rounded,
    'Komunitas Developer',
    'Bersaing di leaderboard dan belajar bareng teman',
  ),
];

class _BenefitCard extends StatelessWidget {
  final BloomTheme t;
  final IconData icon;
  final String title;
  final String desc;
  const _BenefitCard({
    required this.t,
    required this.icon,
    required this.title,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: (12).w),
      child: Row(
        children: [
          Container(
            width: (44).w,
            height: (44).w,
            decoration: BoxDecoration(
              color: t.bgSurface2,
              borderRadius: BorderRadius.circular((12).w),
            ),
            child: ExcludeSemantics(child: Icon(icon, color: t.primary, size: (22).w)),
          ),
          SizedBox(width: (14).w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.nunito(
                    fontWeight: FontWeight.w700,
                    fontSize: (14).sp,
                    color: t.textPrimary,
                  ),
                ),
                SizedBox(height: (2).w),
                Text(
                  desc,
                  style: GoogleFonts.nunito(
                    fontSize: (12).sp,
                    color: t.mutedText,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}