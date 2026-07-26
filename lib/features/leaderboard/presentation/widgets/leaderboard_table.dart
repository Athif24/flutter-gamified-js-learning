import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../shared/themes/theme_provider.dart';
import '../../data/models/leaderboard_model.dart';
import 'leaderboard_helpers.dart';
import 'leaderboard_rank_badge.dart';
import 'leaderboard_separator.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LeaderboardTable extends StatelessWidget {
  final BloomTheme t;
  final List<LeaderboardEntry> entries;
  final bool isSearchActive;
  final int? currentUserRank;
  final int? currentUserXp;
  final String? currentUserName;
  final String? currentUserAvatar;
  final int topXp;
  const LeaderboardTable({
    super.key,
    required this.t,
    required this.entries,
    this.isSearchActive = false,
    this.currentUserRank,
    this.currentUserXp,
    this.currentUserName,
    this.currentUserAvatar,
    required this.topXp,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all((16).w),
      decoration: BoxDecoration(
        color: t.bgSurface,
        borderRadius: BorderRadius.circular((24).w),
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
          Row(
            children: [
              ExcludeSemantics(
                child: Icon(Icons.emoji_events_rounded, size: (28).w, color: t.warning),
              ),
              SizedBox(width: (8).w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Leaderboard',
                    style: GoogleFonts.nunito(
                      color: t.textPrimary,
                      fontWeight: FontWeight.w900,
                      fontSize: (20).sp,
                    ),
                  ),
                  Text(
                    'Ranking pemain berdasarkan total XP',
                    style: GoogleFonts.nunito(
                      color: t.mutedText,
                      fontSize: (12).sp,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: (16).w),
          if (entries.isEmpty && !isSearchActive)
            Padding(
              padding: EdgeInsets.symmetric(vertical: (32).w),
              child: Text(
                'Belum ada data',
                style: GoogleFonts.nunito(
                  color: t.mutedText,
                  fontSize: (15).sp,
                ),
              ),
            )
          else if (entries.isEmpty && isSearchActive)
            Padding(
              padding: EdgeInsets.symmetric(vertical: (32).w),
              child: Text(
                'Tidak ada pemain dengan nama tersebut',
                style: GoogleFonts.nunito(
                  color: t.mutedText,
                  fontSize: (15).sp,
                ),
              ),
            )
          else
            Column(
              children: [
                ...entries.take(5).map((e) => Padding(
                  padding: EdgeInsets.only(bottom: (8).w),
                  child: LeaderboardRow(
                    entry: e,
                    isCurrentUser: e.rank == currentUserRank,
                    t: t,
                  ),
                )),
                if (!isSearchActive && currentUserRank != null) ...[
                  SizedBox(height: (8).w),
                  Separator(t: t),
                if (currentUserRank! > 5) ...[
                  SizedBox(height: (8).w),
                  _buildCurrentUserRow(context),
                ],
                ],
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildCurrentUserRow(BuildContext context) {
    final entry = entries.where((e) => e.rank == currentUserRank).firstOrNull;
    if (entry != null) {
      return LeaderboardRow(entry: entry, isCurrentUser: true, t: t);
    }
    if (currentUserName != null && currentUserXp != null) {
      return LeaderboardRow(
        entry: LeaderboardEntry(
          rank: currentUserRank!,
          userId: 0,
          name: currentUserName!,
          avatar: currentUserAvatar,
          xpTotal: currentUserXp!,
        ),
        isCurrentUser: true,
        t: t,
      );
    }
    return const SizedBox.shrink();
  }
}

class LeaderboardRow extends StatelessWidget {
  final LeaderboardEntry entry;
  final bool isCurrentUser;
  final BloomTheme t;
  const LeaderboardRow({
    super.key,
    required this.entry,
    required this.isCurrentUser,
    required this.t,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: (12).w,
        vertical: (8).w,
      ),
      decoration: BoxDecoration(
        color: isCurrentUser ? t.accent.withValues(alpha: 25 / 255) : Colors.transparent,
        borderRadius: BorderRadius.circular((10).w),
      ),
      child: Row(
        children: [
          RankBadgeSmall(rank: entry.rank, t: t),
          SizedBox(width: (12).w),
          Container(
            width: (36).w,
            height: (36).w,
            decoration: BoxDecoration(
              color: t.bgSurface2,
              borderRadius: BorderRadius.circular((8).w),
              border: Border.all(
                color: t.textPrimary,
                width: (1.5).w,
              ),
            ),
            child: Center(
              child: entry.avatar != null && entry.avatar!.isNotEmpty
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular((7).w),
                      child: CachedNetworkImage(
                        imageUrl: entry.avatar!,
                        width: (32).w,
                        height: (32).w,
                        fit: BoxFit.cover,
                        placeholder: (_, __) => Text(
                          entry.name.isNotEmpty ? entry.name[0].toUpperCase() : '?',
                          style: GoogleFonts.nunito(
                            color: t.mutedText,
                            fontWeight: FontWeight.w800,
                            fontSize: (12).sp,
                          ),
                        ),
                        errorWidget: (_, __, ___) => Text(
                          entry.name.isNotEmpty ? entry.name[0].toUpperCase() : '?',
                          style: GoogleFonts.nunito(
                            color: t.mutedText,
                            fontWeight: FontWeight.w800,
                            fontSize: (12).sp,
                          ),
                        ),
                      ),
                    )
                  : Text(
                      entry.name.isNotEmpty ? entry.name[0].toUpperCase() : '?',
                      style: GoogleFonts.nunito(
                        color: t.mutedText,
                        fontWeight: FontWeight.w800,
                        fontSize: (12).sp,
                      ),
                    ),
            ),
          ),
          SizedBox(width: (8).w),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isCurrentUser ? 'Anda' : entry.name,
                    style: GoogleFonts.nunito(
                      color: isCurrentUser ? t.primary : t.textPrimary,
                      fontWeight: FontWeight.w800,
                      fontSize: (13).sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: (8).w),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              '${fmtCompact(entry.xpTotal)} XP',
              style: GoogleFonts.nunito(
                color: t.textPrimary,
                fontWeight: FontWeight.w900,
                fontSize: (13).sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
