import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../themes/theme_provider.dart';
import '../../features/courses/data/models/gamification_models.dart';
import '../providers/gamification_providers.dart';
import '../services/sound_service.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CelebrationScreen extends ConsumerStatefulWidget {
  final int xpEarned;
  final int jewelsEarned;
  final StreakInfo? streak;
  final LevelUpInfo? levelUp;
  final List<BadgeInfo> badges;
  final VoidCallback? onContinue;
  final String? courseId;
  final String? quizId;

  const CelebrationScreen({
    super.key,
    required this.xpEarned,
    this.jewelsEarned = 0,
    this.streak,
    this.levelUp,
    this.badges = const [],
    this.onContinue,
    this.courseId,
    this.quizId,
  });

  @override
  ConsumerState<CelebrationScreen> createState() => _CelebrationScreenState();
}

class _CelebrationScreenState extends ConsumerState<CelebrationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _confettiController;
  bool _showContent = false;

  bool get _hasLevelUp => widget.levelUp?.leveledUp == true;
  bool get _hasBadges => widget.badges.isNotEmpty;
  bool get _hasStreakMilestone =>
      widget.streak != null && _isStreakMilestone(widget.streak!.currentStreak);
  bool get _isSuperCelebration =>
      _hasLevelUp ||
      widget.badges.length >= 2 ||
      (widget.streak?.currentStreak ?? 0) >= 14 ||
      widget.xpEarned >= 120;

  String get _title {
    if (_hasLevelUp) return 'Naik Level! 🚀';
    if (_isSuperCelebration) return 'Legendary Finish! 🌟';
    if (_hasBadges) return 'Lencana Baru! 🏅';
    return 'Bagus Sekali! 🎉';
  }

  String get _subtitle {
    if (_hasLevelUp) {
      return 'Selamat, kamu naik ke ${widget.levelUp!.newLevelName ?? "level baru"}!';
    }
    if (_isSuperCelebration) {
      return 'Performa kamu lagi panas. Pertahankan momentumnya!';
    }
    return 'Kamu telah menyelesaikan sesi belajar.';
  }

  bool _isStreakMilestone(int n) => [3, 7, 14, 30, 60, 100].contains(n);

  @override
  void initState() {
    super.initState();
    _confettiController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _confettiController.forward();

      final sound = ref.read(soundProvider);
      sound.playReward().catchError(
            (e) => debugPrint('[Celebration] playReward: $e'),
          );
      if (_hasLevelUp) {
        Future.delayed(const Duration(milliseconds: 600), () {
          if (mounted) {
            sound.playLevelUp().catchError(
                  (e) => debugPrint('[Celebration] playLevelUp: $e'),
                );
          }
        });
      }

      Future.delayed(const Duration(milliseconds: 400), () {
        if (mounted) setState(() => _showContent = true);
      });
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = ref.watch(currentThemeProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [t.accent.withAlpha(230), t.bgPrimary],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // ── Confetti canvas ──────────────────────────────────────
              if (_isSuperCelebration)
                RepaintBoundary(
                  child: AnimatedBuilder(
                    animation: _confettiController,
                    builder: (context, _) {
                      final s = MediaQuery.of(context).size;
                      return CustomPaint(
                        painter: _ConfettiPainter(
                          particles: _getParticles(t, s),
                          progress: _confettiController.value,
                        ),
                        size: s,
                      );
                    },
                  ),
                ),

              if (_isSuperCelebration) _buildScreenFlash(t),

              // ── Main content ─────────────────────────────────────────
              if (_showContent)
                Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth:
                          MediaQuery.of(context).size.shortestSide >= 600
                              ? 520
                              : double.infinity,
                    ),
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(horizontal: (24).w),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(height: (12).w),

                          // Hero icon
                          _buildHeroIcon(t),
                          SizedBox(height: (16).w),

                          // Super badge
                          if (_isSuperCelebration) ...[
                            _buildSuperBadge(t),
                            SizedBox(height: (6).w),
                          ],

                          // Title
                          Text(
                            _title,
                            style: GoogleFonts.nunito(
                              color: Colors.white,
                              fontSize: (30).sp,
                              fontWeight: FontWeight.w900,
                            ),
                          ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),

                          SizedBox(height: (6).w),

                          // Subtitle
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              _subtitle,
                              style: GoogleFonts.nunito(
                                color: Colors.white.withAlpha(200),
                                fontSize: (13).sp,
                              ),
                            ),
                          ).animate().fadeIn(delay: 400.ms),

                          SizedBox(height: (28).w),

                          // ── BIG NUMBERS (XP + Jewels) ───────────────
                          if (widget.xpEarned > 0 || widget.jewelsEarned > 0)
                            _buildBigNumberRow(t),

                          if (widget.xpEarned > 0 || widget.jewelsEarned > 0)
                            SizedBox(height: (18).w),

                          // ── COMPACT EXTRAS (Level Up + Streak) ───────
                          _buildCompactExtras(t),

                          if (_hasLevelUp ||
                              (widget.streak != null &&
                                  widget.streak!.currentStreak > 1))
                            SizedBox(height: (18).w),

                          // ── BADGES ───────────────────────────────────
                          if (_hasBadges) ...[
                            _buildBadgesSection(t),
                            SizedBox(height: (18).w),
                          ],

                          SizedBox(height: (28).w),

                          // Continue button
                          _buildContinueButton(t),
                          SizedBox(height: (32).w),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Big Number Row — XP & Jewels as huge counters ─────────────────────
  Widget _buildBigNumberRow(BloomTheme t) {
    final showXp = widget.xpEarned > 0;
    final showJewels = widget.jewelsEarned > 0;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (showXp)
          Expanded(
            child: _BigNumberCard(
              t: t,
              emoji: '⚡',
              label: 'XP',
              targetValue: widget.xpEarned,
              color: t.warning,
              delay: 500,
              isSuper: _isSuperCelebration,
            ),
          ),
        if (showXp && showJewels)
          Container(
            height: (64).w,
            width: (1).w,
            margin: EdgeInsets.symmetric(horizontal: (4).w),
            color: Colors.white.withAlpha(28),
          ),
        if (showJewels)
          Expanded(
            child: _BigNumberCard(
              t: t,
              emoji: '💎',
              label: 'JEWEL',
              targetValue: widget.jewelsEarned,
              color: t.info,
              delay: 620,
              isSuper: _isSuperCelebration,
            ),
          ),
      ],
    );
  }

  // ── Compact Extras — Level Up + Streak as side-by-side chips ──────────
  Widget _buildCompactExtras(BloomTheme t) {
    final chips = <Widget>[];

    // Level Up chip
    if (_hasLevelUp && widget.levelUp != null) {
      final lvl = widget.levelUp!;
      final bonus = lvl.jewelsAwarded > 0 ? '  +${lvl.jewelsAwarded} 💎' : '';
      chips.add(_CompactChip(
        emoji: '🚀',
        line1: 'Level Up!',
        line2: lvl.newLevelName != null
            ? '→ ${lvl.newLevelName}$bonus'
            : 'Kamu naik level!',
        delay: 900,
      ));
    }

    // Streak chip
    if (widget.streak != null && widget.streak!.currentStreak > 1) {
      final s = widget.streak!;
      chips.add(_CompactChip(
        emoji: '🔥',
        line1: _hasStreakMilestone
            ? '${s.currentStreak} hari beruntun!'
            : 'Streak ${s.currentStreak} hari',
        line2: 'Terpanjang: ${s.longestStreak} hari',
        delay: chips.isEmpty ? 900 : 1020,
      ));
    }

    if (chips.isEmpty) return const SizedBox.shrink();

    return Row(
      children: [
        for (int i = 0; i < chips.length; i++) ...[
          if (i > 0) SizedBox(width: (10).w),
          Expanded(child: chips[i]),
        ],
      ],
    );
  }

  // ── Badges section ────────────────────────────────────────────────────
  Widget _buildBadgesSection(BloomTheme t) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Lencana Baru',
          style: GoogleFonts.nunito(
            color: Colors.white.withAlpha(100),
            fontSize: (10).sp,
            fontWeight: FontWeight.w900,
            letterSpacing: (1.5).w,
          ),
        ),
        SizedBox(height: (8).w),
        ...widget.badges.asMap().entries.map(
          (e) => Padding(
            padding: EdgeInsets.only(bottom: (8).w),
            child: Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: (16).w, vertical: (12).w),
                  decoration: BoxDecoration(
                    color: t.info.withAlpha(25),
                    borderRadius: BorderRadius.circular((16).w),
                    border: Border.all(
                        color: t.info.withAlpha(60), width: (1).w),
                    boxShadow: [
                      BoxShadow(
                        color: t.info.withAlpha(25),
                        offset: Offset((4).w, (4).w),
                        blurRadius: 0,
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: (44).w,
                        height: (44).w,
                        decoration: BoxDecoration(
                          color: t.warning.withAlpha(25),
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: t.warning.withAlpha(80), width: (1).w),
                        ),
                        child: Center(
                          child: Text('🏅',
                              style: TextStyle(fontSize: (22).sp)),
                        ),
                      ),
                      SizedBox(width: (12).w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                e.value.name,
                                style: GoogleFonts.nunito(
                                  color: t.info,
                                  fontSize: (14).sp,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                            if (e.value.description != null)
                              Text(
                                e.value.description!,
                                style: GoogleFonts.nunito(
                                  color: Colors.white.withAlpha(130),
                                  fontSize: (11).sp,
                                  fontWeight: FontWeight.w500,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                          ],
                        ),
                      ),
                      if (e.value.jewelsEarned > 0)
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: (8).w, vertical: (4).w),
                          decoration: BoxDecoration(
                            color: t.info.withAlpha(25),
                            borderRadius: BorderRadius.circular((50).w),
                            border: Border.all(
                                color: t.info.withAlpha(80), width: (1).w),
                          ),
                          child: Text(
                            '+${e.value.jewelsEarned}',
                            style: GoogleFonts.nunito(
                              color: t.info,
                              fontSize: (12).sp,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                    ],
                  ),
                )
                .animate()
                .fadeIn(delay: Duration(milliseconds: 950 + e.key * 120))
                .slideX(begin: 0.1),
          ),
        ),
      ],
    );
  }

  // ── Hero icon ─────────────────────────────────────────────────────────
  Widget _buildHeroIcon(BloomTheme t) {
    return Container(
      width: (96).w,
      height: (96).w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: _isSuperCelebration ? t.warning : t.accent,
          width: (4).w,
        ),
        color:
            (_isSuperCelebration ? t.warning : t.accent).withAlpha(25),
        boxShadow: _isSuperCelebration
            ? [
                BoxShadow(
                  color: t.warning.withAlpha(150),
                  blurRadius: (30).w,
                  spreadRadius: (5).w,
                ),
              ]
            : null,
      ),
      child: ExcludeSemantics(
        child: Icon(
          _hasLevelUp
              ? Icons.auto_awesome_rounded
              : Icons.emoji_events_rounded,
          size: (48).w,
          color: _hasLevelUp ? t.warning : t.accent,
        ),
      ),
    ).animate().scale(
          begin: const Offset(0.82, 0.82),
          end: const Offset(1, 1),
          duration: 500.ms,
          curve: Curves.easeInOut,
        );
  }

  // ── Super badge ────────────────────────────────────────────────────────
  Widget _buildSuperBadge(BloomTheme t) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: (12).w, vertical: (4).w),
      decoration: BoxDecoration(
        color: t.warning.withAlpha(40),
        borderRadius: BorderRadius.circular((50).w),
        border: Border.all(color: t.warning.withAlpha(100), width: (1).w),
      ),
      child: Text(
        'SUPER CELEBRATION',
        style: GoogleFonts.nunito(
          color: t.warning,
          fontSize: (10).sp,
          fontWeight: FontWeight.w900,
          letterSpacing: (1.8).w,
        ),
      ),
    ).animate().fadeIn(delay: 220.ms).scale(begin: const Offset(0.8, 0.8));
  }

  // ── Screen flash effect ────────────────────────────────────────────────
  Widget _buildScreenFlash(BloomTheme t) {
    return Stack(
      children: [
        AnimatedOpacity(
          opacity: 1.0,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOut,
          child: Container(color: Colors.white.withAlpha(150))
              .animate()
              .then(delay: 600.ms)
              .fade(begin: 0, end: 1, duration: 400.ms)
              .then(delay: 400.ms)
              .fade(begin: 1, end: 0, duration: 400.ms),
        ),
        Container(color: t.warning.withAlpha(100))
            .animate()
            .then(delay: 1200.ms)
            .fade(begin: 0, end: 0.5, duration: 300.ms)
            .then(delay: 300.ms)
            .fade(begin: 0.5, end: 0, duration: 300.ms),
      ],
    );
  }

  // ── Continue button ────────────────────────────────────────────────────
  Widget _buildContinueButton(BloomTheme t) {
    final isFromQuiz = widget.quizId != null;
    final ctaLabel = isFromQuiz ? 'Lihat Hasil' : 'Lanjutkan';

    return Semantics(
      button: true,
      label: ctaLabel,
      child: Bounceable(
        onTap: () {
          invalidateGamificationProviders(
            ref,
            courseId: widget.courseId,
            quizId: widget.quizId,
          );
          widget.onContinue?.call();
        },
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: (16).w),
          decoration: BoxDecoration(
            color: _isSuperCelebration ? t.warning : t.accent,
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
          child: Text(
            ctaLabel,
            textAlign: TextAlign.center,
            style: GoogleFonts.nunito(
              color: t.bgPrimary,
              fontSize: (16).sp,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ).animate().fadeIn(delay: 1200.ms).slideY(begin: 0.3),
    );
  }

  // ── Confetti helpers ──────────────────────────────────────────────────
  List<_ConfettiParticle>? _particles;
  Size? _lastConfettiSize;

  List<_ConfettiParticle> _getParticles(BloomTheme t, Size s) {
    if (_particles == null || _lastConfettiSize != s) {
      _particles = _generateParticles(t, s);
      _lastConfettiSize = s;
    }
    return _particles!;
  }

  List<_ConfettiParticle> _generateParticles(BloomTheme t, Size s) {
    final rng = Random(42);
    final list = <_ConfettiParticle>[];
    var index = 0;

    void addLayer({
      required int count,
      required double minDelay,
      required double maxDelay,
      required int minDrift,
      required int maxDrift,
      required double minSize,
      required double maxSize,
      required List<Color> colors,
      required double rectWHRatio,
      required double endYFrac,
    }) {
      const emojis = ['⭐', '🎁', '💎', '🔥', '✨'];
      for (int i = 0; i < count; i++) {
        list.add(_ConfettiParticle(
          startX: rng.nextDouble() * s.width,
          delay: minDelay + rng.nextDouble() * (maxDelay - minDelay),
          drift: minDrift + rng.nextDouble() * (maxDrift - minDrift),
          size: minSize + rng.nextDouble() * (maxSize - minSize),
          isEmoji: rng.nextDouble() > 0.5,
          emoji: emojis[rng.nextInt(emojis.length)],
          color: colors[rng.nextInt(colors.length)],
          isRound: rng.nextBool(),
          rectWHRatio: rectWHRatio,
          endYFrac: endYFrac,
          index: index++,
        ));
      }
    }

    addLayer(
      count: 80, minDelay: 0, maxDelay: 0.28,
      minDrift: -22, maxDrift: 22,
      minSize: 5, maxSize: 10,
      colors: [t.accent, t.info, t.warning, t.success],
      rectWHRatio: 1.5, endYFrac: 0.8,
    );
    addLayer(
      count: 72, minDelay: 0, maxDelay: 0.28,
      minDrift: -22, maxDrift: 22,
      minSize: 5, maxSize: 10,
      colors: [t.accent, t.info, t.warning, t.success],
      rectWHRatio: 1.5, endYFrac: 0.8,
    );
    addLayer(
      count: 80, minDelay: 0.3, maxDelay: 0.6,
      minDrift: -30, maxDrift: 30,
      minSize: 6, maxSize: 10,
      colors: [t.warning.withAlpha(200), t.success.withAlpha(200)],
      rectWHRatio: 1.0, endYFrac: 0.85,
    );

    return list;
  }
}

// ── Big Number Card ──────────────────────────────────────────────────────
// Replaces _AnimatedRewardCard with a much larger, impactful number display.
class _BigNumberCard extends StatefulWidget {
  final BloomTheme t;
  final String emoji;
  final String label;
  final int targetValue;
  final Color color;
  final int delay;
  final bool isSuper;

  const _BigNumberCard({
    required this.t,
    required this.emoji,
    required this.label,
    required this.targetValue,
    required this.color,
    required this.delay,
    required this.isSuper,
  });

  @override
  State<_BigNumberCard> createState() => _BigNumberCardState();
}

class _BigNumberCardState extends State<_BigNumberCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<int> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _animation = IntTween(begin: 0, end: widget.targetValue).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Label row
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(widget.emoji, style: TextStyle(fontSize: (20).sp)),
            SizedBox(width: (6).w),
            Text(
              widget.label,
              style: GoogleFonts.nunito(
                color: Colors.white.withAlpha(160),
                fontSize: (12).sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        SizedBox(height: (6).w),
        // Huge animated counter
        AnimatedBuilder(
          animation: _animation,
          builder: (context, _) {
            return FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                '+${_animation.value}',
                style: GoogleFonts.nunito(
                  color: widget.color,
                  fontSize: (52).sp,
                  fontWeight: FontWeight.w900,
                  height: 1.0,
                ),
              ),
            );
          },
        ),
      ],
    )
        .animate()
        .fadeIn(delay: Duration(milliseconds: widget.delay))
        .slideY(begin: 0.15, duration: 450.ms, curve: Curves.easeOutBack);
  }
}

// ── Compact Chip — level up / streak displayed side by side ──────────────
class _CompactChip extends StatelessWidget {
  final String emoji;
  final String line1;
  final String line2;
  final int delay;

  const _CompactChip({
    required this.emoji,
    required this.line1,
    required this.line2,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: (12).w, vertical: (12).w),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(18),
        borderRadius: BorderRadius.circular((14).w),
        border: Border.all(color: Colors.white.withAlpha(25), width: (1).w),
      ),
      child: Row(
        children: [
          Text(emoji, style: TextStyle(fontSize: (20).sp)),
          SizedBox(width: (10).w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    line1,
                    style: GoogleFonts.nunito(
                      color: Colors.white,
                      fontSize: (13).sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Text(
                  line2,
                  style: GoogleFonts.nunito(
                    color: Colors.white.withAlpha(120),
                    fontSize: (10).sp,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: Duration(milliseconds: delay)).slideX(begin: 0.1);
  }
}

// ── Confetti particle data ────────────────────────────────────────────────
class _ConfettiParticle {
  final double startX;
  final double delay;
  final double drift;
  final double size;
  final bool isEmoji;
  final String emoji;
  final Color color;
  final bool isRound;
  final double rectWHRatio;
  final double endYFrac;
  final int index;

  const _ConfettiParticle({
    required this.startX,
    required this.delay,
    required this.drift,
    required this.size,
    required this.isEmoji,
    required this.emoji,
    required this.color,
    required this.isRound,
    required this.rectWHRatio,
    required this.endYFrac,
    required this.index,
  });
}

// ── Confetti painter ──────────────────────────────────────────────────────
class _ConfettiPainter extends CustomPainter {
  final List<_ConfettiParticle> particles;
  final double progress;

  _ConfettiPainter({required this.particles, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in particles) {
      if (progress < p.delay) continue;
      final adj = ((progress - p.delay) / (1 - p.delay)).clamp(0.0, 1.0);
      final endY = size.height * p.endYFrac;
      final y = -50 + (endY + 50) * adj;
      final wobble = sin(adj * 4 * pi + p.index) * p.drift * adj;
      final opacity = (1 - adj).clamp(0.0, 1.0);

      canvas.save();
      canvas.translate(p.startX + wobble, y);
      canvas.rotate(adj * 4 * pi + p.index);

      if (p.isEmoji) {
        _drawEmoji(canvas, p.emoji, p.size, opacity);
      } else {
        final paint = Paint()..color = p.color.withValues(alpha: opacity);
        final rect = Rect.fromCenter(
          center: Offset.zero,
          width: p.size,
          height: p.size * p.rectWHRatio,
        );
        if (p.isRound) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(rect, Radius.circular(p.size / 2)),
            paint,
          );
        } else {
          canvas.drawRect(rect, paint);
        }
      }
      canvas.restore();
    }
  }

  void _drawEmoji(
      Canvas canvas, String emoji, double size, double opacity) {
    final tp = TextPainter(
      text: TextSpan(
        text: emoji,
        style: TextStyle(
            fontSize: size, color: Colors.white.withValues(alpha: opacity)),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset(-tp.width / 2, -tp.height / 2));
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => old.progress != progress;
}
