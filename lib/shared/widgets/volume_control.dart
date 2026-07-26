import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../themes/theme_provider.dart';
import '../services/sound_service.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VolumeButton extends ConsumerWidget {
  final BloomTheme t;
  const VolumeButton({super.key, required this.t});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sound = ref.watch(soundProvider);
    final muted = sound.isMuted;
    return Semantics(
      button: true,
      label: muted ? 'Aktifkan suara' : 'Nonaktifkan suara',
      child: GestureDetector(
        onTap: () {
          _showVolumePopover(context, t);
        },
        child: Container(
          width: (34).w,
          height: (34).w,
          decoration: BoxDecoration(
            color: t.bgSurface2,
            shape: BoxShape.circle,
            border: Border.all(color: t.textPrimary, width: (2).w),
          ),
          child: Icon(
            muted ? Icons.volume_off_rounded : Icons.volume_up_rounded,
            color: muted ? t.mutedText : t.primary,
            size: (15).w,
          ),
        ),
      ),
    );
  }
}

void _showVolumePopover(BuildContext context, BloomTheme t) {
  showModalBottomSheet(
    context: context,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular((20).w)),
    ),
    builder: (ctx) {
      return Consumer(
        builder: (_, ref, __) {
          final s = ref.watch(soundProvider);
          return Padding(
            padding: EdgeInsets.fromLTRB(
              (24).w,
              (8).w,
              (24).w,
              (32).w,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: (40).w,
                  height: (4).w,
                  decoration: BoxDecoration(
                    color: t.border,
                    borderRadius: BorderRadius.circular((2).w),
                  ),
                ),
                SizedBox(height: (20).w),
                Row(
                  children: [
                    ExcludeSemantics(child: Icon(Icons.volume_up_rounded, color: t.primary, size: (20).w)),
                    SizedBox(width: (12).w),
                    Text(
                      'Volume Suara',
                      style: GoogleFonts.nunito(
                        fontWeight: FontWeight.w700,
                        fontSize: (14).sp,
                        color: t.textPrimary,
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        try {
                          s.setMuted(!s.isMuted);
                        } catch (_) {
                          debugPrint('[Volume] setMuted gagal');
                        }
                      },
                      child: Container(
                        width: (48).w,
                        height: (26).w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular((13).w),
                          color: s.isMuted ? t.border : t.primary,
                        ),
                        child: AnimatedAlign(
                          duration: const Duration(milliseconds: 200),
                          alignment: s.isMuted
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
                SizedBox(height: (12).w),
                Row(
                  children: [
                    ExcludeSemantics(child: Icon(Icons.volume_down_rounded, color: t.mutedText, size: (18).w)),
                    Expanded(
                      child: Slider(
                        value: s.volume,
                        min: 0,
                        max: 1,
                        activeColor: t.primary,
                        inactiveColor: t.border,
                        onChanged: s.isMuted ? null : (v) {
                          try {
                            s.setVolume(v);
                          } catch (_) {
                            debugPrint('[Volume] setVolume gagal');
                          }
                        },
                      ),
                    ),
                    ExcludeSemantics(child: Icon(Icons.volume_up_rounded, color: t.mutedText, size: (18).w)),
                  ],
                ),
              ],
            ),
          );
        },
      );
    },
  );
}
