import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../shared/themes/theme_provider.dart';
import '../../data/models/leaderboard_model.dart';
import 'leaderboard_helpers.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Podium extends StatelessWidget {
  final BloomTheme t;
  final List<LeaderboardEntry> entries;
  const Podium({
    super.key,
    required this.t,
    required this.entries,
  });

  @override
  Widget build(BuildContext context) {
    if (entries.length < 3) return const SizedBox.shrink();
    return Semantics(
      label: 'Top 3 pemain terbaik',
      child: Column(
        children: [
          Row(
            children: [
              ExcludeSemantics(
                child: Icon(Icons.emoji_events_rounded, size: (22).w, color: t.warning),
              ),
              SizedBox(width: (8).w),
              Text(
                'Top 3 Pemain Terbaik',
                style: GoogleFonts.nunito(
                  color: t.textPrimary,
                  fontSize: (16).sp,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          SizedBox(height: (16).w),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: PodiumUser(
                  entry: entries[1],
                  rank: 2,
                  t: t,
                  baseH: (48).w,
                ),
              ),
              SizedBox(width: (8).w),
              Expanded(
                child: PodiumUser(
                  entry: entries[0],
                  rank: 1,
                  t: t,
                  baseH: (80).w,
                ),
              ),
              SizedBox(width: (8).w),
              Expanded(
                child: PodiumUser(
                  entry: entries[2],
                  rank: 3,
                  t: t,
                  baseH: (40).w,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class PodiumUser extends StatelessWidget {
  final LeaderboardEntry entry;
  final int rank;
  final BloomTheme t;
  final double baseH;
  const PodiumUser({
    super.key,
    required this.entry,
    required this.rank,
    required this.t,
    required this.baseH,
  });

  Color get _color {
    if (rank == 1) return const Color(0xFFFFD700);
    if (rank == 2) return const Color(0xFF94A3B8);
    return const Color(0xFFCD7F32);
  }

  String _initial() =>
      entry.name.isNotEmpty ? entry.name[0].toUpperCase() : '?';

  @override
  Widget build(BuildContext context) {
    return Column(
    children: [
      if (rank == 1)
        ExcludeSemantics(
          child: Icon(Icons.emoji_events_rounded, size: (28).w, color: t.warning),
        ),
      if (rank == 2)
        ExcludeSemantics(
          child: Icon(Icons.emoji_events_rounded, size: (24).w, color: t.info),
        ),
      if (rank == 3)
        ExcludeSemantics(
          child: Icon(Icons.emoji_events_rounded, size: (24).w, color: t.accent),
        ),
      SizedBox(height: (8).w),
      Container(
            width: rank == 1 ? (56).w : (44).w,
            height: rank == 1 ? (56).w : (44).w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: _color,
                width: (rank == 1 ? 3 : 2).w,
              ),
              color: _color.withValues(alpha: 0.2),
            ),
            child: Center(
              child: entry.avatar != null && entry.avatar!.isNotEmpty
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(
                        (50).w,
                      ),
                      child: CachedNetworkImage(
                        imageUrl: entry.avatar!,
                        width: rank == 1 ? (50).w : (38).w,
                        height: rank == 1 ? (50).w : (38).w,
                        fit: BoxFit.cover,
                        placeholder: (_, __) => Text(
                          _initial(),
                          style: GoogleFonts.nunito(
                            color: _color,
                            fontWeight: FontWeight.w900,
                            fontSize: rank == 1 ? (20).sp : (16).sp,
                          ),
                        ),
                        errorWidget: (_, __, ___) => Text(
                          _initial(),
                          style: GoogleFonts.nunito(
                            color: _color,
                            fontWeight: FontWeight.w900,
                            fontSize: rank == 1 ? (20).sp : (16).sp,
                          ),
                        ),
                      ),
                    )
                  : Text(
                      _initial(),
                      style: GoogleFonts.nunito(
                        color: _color,
                        fontWeight: FontWeight.w900,
                        fontSize: rank == 1 ? (20).sp : (16).sp,
                      ),
                    ),
            ),
          )
          .animate(onPlay: (c) => c.repeat(reverse: true))
          .moveY(begin: 0, end: -4, duration: 1200.ms),
      SizedBox(height: (8).w),
      FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          entry.name,
          style: GoogleFonts.nunito(
            color: t.textPrimary,
            fontWeight: FontWeight.w800,
            fontSize: rank == 1 ? (12).sp : (11).sp,
          ),
          textAlign: TextAlign.center,
        ),
      ),
      SizedBox(height: (2).w),
      Text(
        '#${entry.rank}',
        style: GoogleFonts.nunito(
          color: _color,
          fontWeight: FontWeight.w800,
          fontSize: (11).sp,
        ),
      ),
      SizedBox(height: (4).w),
      FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          '${fmtCompact(entry.xpTotal)} XP',
          style: GoogleFonts.nunito(
            color: t.mutedText,
            fontWeight: FontWeight.w700,
            fontSize: (10).sp,
          ),
        ),
      ),
      if (entry.levelName != null)
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            entry.levelName!,
            style: GoogleFonts.nunito(
              color: t.mutedText.withValues(alpha: 0.7),
              fontSize: (9).sp,
            ),
          ),
        ),
      SizedBox(height: (4).w),
      Container(
        height: baseH,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [_color, _color.withValues(alpha: 0.7)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular((12).w),
          ),
          border: Border.all(
            color: _color,
            width: (3).w,
          ),
        ),
        child: Center(
          child: Text(
            '$rank',
            style: GoogleFonts.nunito(
              color: rank == 1
                  ? const Color(0xFF78350F)
                  : rank == 2
                  ? const Color(0xFF475569)
                  : const Color(0xFF7C2D12),
              fontWeight: FontWeight.w900,
              fontSize: rank == 1 ? (28).sp : (22).sp,
            ),
          ),
        ),
      ),
    ],
  );
  }
}
