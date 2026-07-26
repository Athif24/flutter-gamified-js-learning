import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../../shared/services/sound_service.dart';
import '../../../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class SoundStep extends ConsumerStatefulWidget {
  const SoundStep({super.key});
  @override
  ConsumerState<SoundStep> createState() => _SoundStepState();
}

class _SoundStepState extends ConsumerState<SoundStep> {
  @override
  Widget build(BuildContext context) {
    final t = ref.watch(currentThemeProvider);
    final sound = ref.watch(soundProvider);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: (24).w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(flex: 2),
          ExcludeSemantics(
            child: Icon(
              sound.isMuted ? Icons.volume_off_rounded : Icons.volume_up_rounded,
              size: (56).w,
              color: sound.isMuted ? t.mutedText : t.primary,
            ),
          ),
          SizedBox(height: (16).w),
          Text(
            'Atur Suara',
            style: GoogleFonts.nunito(
              fontSize: (22).sp,
              fontWeight: FontWeight.w900,
              color: t.textPrimary,
            ),
          ),
          SizedBox(height: (8).w),
          Text(
            'Dengar feedback suara saat jawab quiz',
            textAlign: TextAlign.center,
            style: GoogleFonts.nunito(
              fontSize: (13).sp,
              color: t.mutedText,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: (32).w),
          Container(
            padding: EdgeInsets.all((20).w),
            decoration: BoxDecoration(
              color: t.bgSurface2,
              borderRadius: BorderRadius.circular((16).w),
              border: Border.all(color: t.border),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    ExcludeSemantics(
                      child: Icon(
                        Icons.notifications_active_rounded,
                        color: t.primary,
                        size: (20).w,
                      ),
                    ),
                    SizedBox(width: (12).w),
                    Text(
                      'Suara Efek',
                      style: GoogleFonts.nunito(
                        fontWeight: FontWeight.w700,
                        fontSize: (14).sp,
                        color: t.textPrimary,
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        final s = ref.read(soundProvider);
                        if (s.isMuted) {
                        }
                        s.setMuted(!s.isMuted);
                      },
                      child: Container(
                        width: (48).w,
                        height: (26).w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular((13).w),
                          color: sound.isMuted ? t.border : t.primary,
                        ),
                        child: AnimatedAlign(
                          duration: const Duration(milliseconds: 200),
                          alignment: sound.isMuted
                              ? Alignment.centerLeft
                              : Alignment.centerRight,
                          child: Container(
                            width: (22).w,
                            height: (22).w,
                            margin: EdgeInsets.all((2).w),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: t.bgPrimary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: (16).w),
                Row(
                  children: [
                    ExcludeSemantics(
                      child: Icon(
                        Icons.volume_down_rounded,
                        color: t.mutedText,
                        size: (18).w,
                      ),
                    ),
                    Expanded(
                      child: Slider(
                        value: sound.volume,
                        min: 0,
                        max: 1,
                        activeColor: t.primary,
                        inactiveColor: t.border,
                        onChanged: sound.isMuted
                            ? null
                            : (v) {
                                ref.read(soundProvider).setVolume(v);
                              },
                      ),
                    ),
                    ExcludeSemantics(
                      child: Icon(
                        Icons.volume_up_rounded,
                        color: t.mutedText,
                        size: (18).w,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: (20).w),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _PreviewButton(
                t: t,
                label: 'Benar',
                color: t.success,
                onTap: () => ref.read(soundProvider).playCorrect(),
              ),
              SizedBox(width: (16).w),
              _PreviewButton(
                t: t,
                label: 'Reward',
                color: t.warning,
                onTap: () => ref.read(soundProvider).playReward(),
              ),
            ],
          ),
          SizedBox(height: (8).w),
          Text(
            'Tap tombol di atas untuk preview suara',
            style: GoogleFonts.nunito(
              fontSize: (11).sp,
              color: t.mutedText,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(flex: 3),
        ],
      ),
    );
  }
}

class _PreviewButton extends StatelessWidget {
  final BloomTheme t;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _PreviewButton({
    required this.t,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: (20).w, vertical: (10).w),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular((10).w),
          border: Border.all(color: t.textPrimary, width: (2).w),
          boxShadow: [
            BoxShadow(
              color: t.textPrimary,
              offset: Offset((2).w, (2).w),
              blurRadius: 0,
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.play_arrow_rounded, color: t.bgPrimary, size: (18).w),
            SizedBox(width: (6).w),
            Text(
              label,
              style: GoogleFonts.nunito(
                fontWeight: FontWeight.w800,
                fontSize: (12).sp,
                color: t.bgPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
