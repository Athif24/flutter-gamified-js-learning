import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../shared/themes/theme_provider.dart';
import '../../../../../shared/widgets/game_3d_button.dart';
import '../../../../../shared/providers/gamification_providers.dart';
import '../providers/course_provider.dart';
import '../../data/models/course_model.dart';
import '../widgets/quiz/quiz_review_dialog.dart';
import '../widgets/quiz/score_ring.dart';
import '../widgets/quiz/stat_badge.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuizResultScreen extends ConsumerStatefulWidget {
  final QuizResultModel result;
  final BloomTheme t;
  final String? courseId;
  final String quizId;
  final String? lessonId;
  final VoidCallback onRetry;
  final VoidCallback? onBackToMap;

  const QuizResultScreen({
    super.key,
    required this.result,
    required this.t,
    required this.courseId,
    required this.quizId,
    this.lessonId,
    required this.onRetry,
    this.onBackToMap,
  });

  @override
  ConsumerState<QuizResultScreen> createState() => _QuizResultScreenState();
}

class _QuizResultScreenState extends ConsumerState<QuizResultScreen>
    with SingleTickerProviderStateMixin {
  int _displayPct = 0;
  bool _hasInvalidated = false;
  bool _showRingBurst = false;
  late final AnimationController _scoreAnimController;

  bool get _isSuperResult =>
      widget.result.passed &&
      (widget.result.percentage >= 95 ||
          widget.result.score == widget.result.totalPoints);

  // ── Accent color helper ─────────────────────────────────────────────────
  Color get _accentColor {
    if (!widget.result.passed) return widget.t.error;
    return _isSuperResult ? widget.t.warning : widget.t.success;
  }

  @override
  void initState() {
    super.initState();
    _scoreAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _scoreAnimController.addListener(_onScoreTick);
    _scoreAnimController.addStatusListener((status) {
      if (status == AnimationStatus.completed &&
          mounted &&
          widget.result.passed) {
        setState(() => _showRingBurst = true);
      }
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 350), () {
        if (mounted) _scoreAnimController.forward();
      });
      if (_isSuperResult) {
        HapticFeedback.heavyImpact();
      } else if (widget.result.passed) {
        HapticFeedback.mediumImpact();
      } else {
        HapticFeedback.lightImpact();
        Future.delayed(const Duration(milliseconds: 150),
            () => HapticFeedback.lightImpact());
      }
      if (!_hasInvalidated) {
        _hasInvalidated = true;
        invalidateGamificationProviders(
          ref,
          courseId: (widget.courseId?.isNotEmpty ?? false)
              ? widget.courseId!
              : null,
          quizId: widget.quizId,
        );
      }
    });
  }

  void _onScoreTick() {
    final targetPct = widget.result.percentage.round();
    final eased = 1 -
        (1 - _scoreAnimController.value) *
            (1 - _scoreAnimController.value) *
            (1 - _scoreAnimController.value);
    if (mounted) setState(() => _displayPct = (targetPct * eased).round());
  }

  @override
  void dispose() {
    _scoreAnimController.removeListener(_onScoreTick);
    _scoreAnimController.dispose();
    super.dispose();
  }

  // ── Colored gradient header (~44% height) ─────────────────────────────
  Widget _buildHeader(BuildContext context, int passingScore) {
    final isTablet = MediaQuery.of(context).size.shortestSide >= 600;
    final ringSize = isTablet ? (120).w : (86).w;

    final header = Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            _accentColor,
            _accentColor.withValues(alpha: 0.70),
          ],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: (28).w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: (6).w),

              // Legendary badge
              if (_isSuperResult) ...[
                _buildLegendaryBadge(),
                SizedBox(height: (10).w),
              ],

              // Status icon circle
              Semantics(
                label: widget.result.passed ? 'Lulus' : 'Belum lulus',
                child: Container(
                  width: (60).w,
                  height: (60).w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: 0.18),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.55),
                      width: (2.5).w,
                    ),
                  ),
                  child: Icon(
                    widget.result.passed
                        ? Icons.emoji_events_rounded
                        : Icons.close_rounded,
                    size: (30).w,
                    color: Colors.white,
                  ),
                ),
              ).animate().scale(
                    begin: const Offset(0.7, 0.7),
                    duration: 600.ms,
                    curve: Curves.elasticOut,
                  ),

              SizedBox(height: (10).w),

              // Status title
              Text(
                widget.result.passed ? 'Lulus! 🎉' : 'Belum Lulus 😢',
                style: GoogleFonts.nunito(
                  color: Colors.white,
                  fontSize: (22).sp,
                  fontWeight: FontWeight.w900,
                ),
              ).animate().fadeIn(delay: 200.ms),

              SizedBox(height: (4).w),

              // Subtitle
              Text(
                widget.result.passed
                    ? 'Kamu berhasil melewati batas nilai!'
                    : 'Coba lagi, kamu pasti bisa!',
                style: GoogleFonts.nunito(
                  color: Colors.white.withValues(alpha: 0.82),
                  fontSize: (11).sp,
                ),
                textAlign: TextAlign.center,
              ).animate().fadeIn(delay: 300.ms),

              SizedBox(height: (14).w),

              // Score ring + burst
              Stack(
                alignment: Alignment.center,
                children: [
                  ScoreRing(
                    pct: _displayPct,
                    isPassed: widget.result.passed,
                    isSuper: _isSuperResult,
                    t: widget.t,
                    ringBgColor: Colors.white.withValues(alpha: 0.18),
                    size: ringSize,
                  )
                      .animate()
                      .fadeIn(delay: 350.ms)
                      .scale(begin: const Offset(0.8, 0.8)),
                  if (_showRingBurst)
                    SizedBox(width: ringSize, height: ringSize)
                        .animate()
                        .custom(
                          duration: 550.ms,
                          builder: (ctx, value, _) => CustomPaint(
                            painter: _BurstRingPainter(
                              progress: value,
                              color: Colors.white.withValues(alpha: 0.7),
                            ),
                          ),
                        ),
                ],
              ),

              SizedBox(height: (16).w),
            ],
          ),
        ),
      ),
    );

    // Shake animation for failed state
    if (!widget.result.passed) {
      return header
          .animate()
          .then(delay: 200.ms)
          .shake(hz: 3, offset: Offset((5).w, 0), duration: 350.ms);
    }
    return header;
  }

  // ── White bottom card (remaining ~56%) ───────────────────────────────
  Widget _buildBottomCard(BuildContext context, int passingScore) {
    return Container(
          decoration: BoxDecoration(
            color: widget.t.bgPrimary,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular((24).w),
              topRight: Radius.circular((24).w),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.14),
                blurRadius: (14).w,
                offset: Offset(0, -(4).w),
              ),
            ],
          ),
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB((24).w, (6).w, (24).w, (32).w),
            child: Column(
              children: [
                // Drag handle
                Center(
                  child: Container(
                    width: (36).w,
                    height: (4).w,
                    margin: EdgeInsets.symmetric(vertical: (14).w),
                    decoration: BoxDecoration(
                      color: widget.t.textPrimary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                ),

                // Stat badges row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    StatBadge(
                      t: widget.t,
                      emoji: '✅',
                      value:
                          '${widget.result.questionResults.where((q) => q.isCorrect).length}/${widget.result.questionResults.length}',
                      label: 'BENAR',
                      color: widget.t.success,
                      variant: StatBadgeVariant.neoBru,
                    )
                        .animate()
                        .fadeIn(delay: 500.ms, duration: 300.ms)
                        .slideY(begin: 0.4, delay: 500.ms, duration: 450.ms, curve: Curves.easeOutBack)
                        .scale(begin: const Offset(0.8, 0.8), delay: 500.ms, duration: 450.ms, curve: Curves.easeOutBack),
                    if (widget.result.xpEarned > 0)
                      StatBadge(
                        t: widget.t,
                        emoji: '⚡',
                        value: '+${widget.result.xpEarned}',
                        label: 'XP',
                        color: widget.t.warning,
                        variant: StatBadgeVariant.neoBru,
                      )
                          .animate()
                          .fadeIn(delay: 650.ms, duration: 300.ms)
                          .slideY(begin: 0.4, delay: 650.ms, duration: 450.ms, curve: Curves.easeOutBack)
                          .scale(begin: const Offset(0.8, 0.8), delay: 650.ms, duration: 450.ms, curve: Curves.easeOutBack),
                    if (widget.result.jewelsEarned > 0)
                      StatBadge(
                        t: widget.t,
                        emoji: '💎',
                        value: '+${widget.result.jewelsEarned}',
                        label: 'JEWEL',
                        color: widget.t.info,
                        variant: StatBadgeVariant.neoBru,
                      )
                          .animate()
                          .fadeIn(delay: 800.ms, duration: 300.ms)
                          .slideY(begin: 0.4, delay: 800.ms, duration: 450.ms, curve: Curves.easeOutBack)
                          .scale(begin: const Offset(0.8, 0.8), delay: 800.ms, duration: 450.ms, curve: Curves.easeOutBack),
                  ],
                ),

                SizedBox(height: (20).w),

                // Animated progress bar comparison
                _buildProgressBar(context, passingScore)
                    .animate()
                    .fadeIn(delay: 900.ms)
                    .slideY(begin: 0.12),

                SizedBox(height: (18).w),

                // Lesson completion note
                if (widget.result.passed) ...[
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                        horizontal: (14).w, vertical: (10).w),
                    decoration: BoxDecoration(
                      color: widget.t.success.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular((10).w),
                      border: Border.all(
                        color: widget.t.success.withValues(alpha: 0.22),
                        width: (1).w,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.check_circle_outline_rounded,
                            color: widget.t.success, size: (16).w),
                        SizedBox(width: (8).w),
                        Expanded(
                          child: Text(
                            'Lesson selesai! Kamu bisa lanjut ke lesson berikutnya.',
                            style: GoogleFonts.nunito(
                              color: widget.t.success,
                              fontSize: (12).sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 1000.ms),
                  SizedBox(height: (16).w),
                ],

                // Lihat Jawaban button
                if (widget.result.questionResults.isNotEmpty) ...[
                  Semantics(
                    button: true,
                    label: 'Lihat Jawaban',
                    child: SizedBox(
                      width: double.infinity,
                      child: Game3DButton(
                        color: widget.t.bgSurface2,
                        shadowColor: widget.t.textPrimary,
                        textColor: widget.t.primary,
                        horizontalPadding: (20).w,
                        verticalPadding: (13).w,
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (_) => ReviewDialog(
                              questionResults: widget.result.questionResults,
                              questions:
                                  ref.read(quizProvider).quiz?.questions ?? [],
                              t: widget.t,
                            ),
                          );
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.assignment_turned_in_rounded,
                                color: widget.t.primary, size: (18).w),
                            SizedBox(width: (8).w),
                            Text(
                              'Lihat Jawaban',
                              style: GoogleFonts.nunito(
                                color: widget.t.primary,
                                fontWeight: FontWeight.w800,
                                fontSize: (14).sp,
                              ),
                            ),
                          ],
                        ),
                      ).animate().fadeIn(delay: 1100.ms),
                    ),
                  ),
                  SizedBox(height: (12).w),
                ],

                // Kembali ke Peta Belajar button
                Semantics(
                  button: true,
                  label: 'Kembali ke Peta Belajar',
                  child: SizedBox(
                    width: double.infinity,
                    child: Game3DButton(
                      color: _accentColor,
                      shadowColor: widget.t.textPrimary,
                      textColor: Colors.white,
                      horizontalPadding: (20).w,
                      verticalPadding: (15).w,
                      onTap: () {
                        ref.read(quizProvider.notifier).reset();
                        if (widget.courseId != null) {
                          context.go('/course/${widget.courseId}');
                        } else if (widget.onBackToMap != null) {
                          widget.onBackToMap!();
                        } else {
                          while (context.canPop()) {
                            context.pop();
                          }
                        }
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.map_outlined,
                              color: Colors.white, size: (18).w),
                          SizedBox(width: (8).w),
                          Text(
                            'Kembali ke Peta Belajar',
                            style: GoogleFonts.nunito(
                              fontWeight: FontWeight.w800,
                              fontSize: (15).sp,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ).animate().fadeIn(delay: 1200.ms),
                  ),
                ),

                SizedBox(height: (32).w),
              ],
            ),
          ),
        )
        .animate()
        .slideY(begin: 0.1, duration: 550.ms, curve: Curves.easeOutCubic)
        .fadeIn(duration: 380.ms);
  }

  // ── Animated progress comparison bar ─────────────────────────────────
  Widget _buildProgressBar(BuildContext context, int passingScore) {
    final userPct = widget.result.percentage.clamp(0.0, 100.0);
    final minPct = passingScore.clamp(0, 100).toDouble();

    return Container(
      padding: EdgeInsets.all((14).w),
      decoration: BoxDecoration(
        color: widget.t.bgSurface2,
        borderRadius: BorderRadius.circular((12).w),
        border: Border.all(
          color: widget.t.textPrimary.withValues(alpha: 0.07),
          width: (1).w,
        ),
      ),
      child: Column(
        children: [
          // Top label row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Nilai minimum',
                style: GoogleFonts.nunito(
                  color: widget.t.textSecondary,
                  fontSize: (11).sp,
                ),
              ),
              Text(
                '$passingScore%',
                style: GoogleFonts.nunito(
                  color: widget.t.textSecondary,
                  fontSize: (11).sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),

          SizedBox(height: (8).w),

          // Progress track with animated fill
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: SizedBox(
              height: (8).w,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Track background
                  Container(
                    color: widget.t.textPrimary.withValues(alpha: 0.06),
                  ),
                  // Minimum threshold shade
                  Align(
                    alignment: Alignment.centerLeft,
                    child: FractionallySizedBox(
                      widthFactor: (minPct / 100).clamp(0.0, 1.0),
                      child: Container(
                        color: widget.t.textPrimary.withValues(alpha: 0.13),
                      ),
                    ),
                  ),
                  // Animated user score fill (synced with score ring)
                  AnimatedBuilder(
                    animation: _scoreAnimController,
                    builder: (context, _) {
                      final eased = 1 -
                          (1 - _scoreAnimController.value) *
                              (1 - _scoreAnimController.value) *
                              (1 - _scoreAnimController.value);
                      return Align(
                        alignment: Alignment.centerLeft,
                        child: FractionallySizedBox(
                          widthFactor:
                              ((userPct / 100) * eased).clamp(0.0, 1.0),
                          child: Container(color: _accentColor),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: (8).w),

          // Bottom label row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Nilai kamu',
                style: GoogleFonts.nunito(
                  color: widget.t.textSecondary,
                  fontSize: (11).sp,
                ),
              ),
              Text(
                '${widget.result.percentage.round()}%${widget.result.passed ? " 🎯" : ""}',
                style: GoogleFonts.nunito(
                  color: _accentColor,
                  fontSize: (11).sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Build ─────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final previewAsync = ref.watch(quizPreviewProvider(widget.quizId));
    final actualPassingScore = previewAsync.valueOrNull?.passingScore ?? widget.result.passingScore;

    return Scaffold(
      backgroundColor: widget.t.bgPrimary,
      body: Stack(
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              return Column(
                children: [
                  // Colored header — 44% of screen height
                  SizedBox(
                    height: constraints.maxHeight * 0.44,
                    child: _buildHeader(context, actualPassingScore),
                  ),
                  // White bottom card — remaining 56%
                  Expanded(child: _buildBottomCard(context, actualPassingScore)),
                ],
              );
            },
          ),
          if (_isSuperResult) ..._buildMiniConfetti(widget.t),
        ],
      ),
    );
  }

  // ── Mini confetti (super result only) ─────────────────────────────────
  List<Widget> _buildMiniConfetti(BloomTheme t) {
    final size = MediaQuery.of(context).size;
    final colors = [t.warning, t.info, t.success, t.primary];
    return List.generate(8, (i) {
      final random = Random(i * 7);
      final startX = random.nextDouble() * size.width;
      final color = colors[i % colors.length];
      return Positioned(
        left: startX,
        top: -(10).w,
        child: Container(
              width: (6).w,
              height: (6).w,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.45),
                shape: BoxShape.circle,
              ),
            )
            .animate()
            .fadeIn(delay: Duration(milliseconds: 200 + i * 100))
            .slideY(begin: 0, end: 1.2, duration: 2000.ms)
            .fade(begin: 0.6, end: 0, duration: 2000.ms),
      );
    });
  }

  // ── Legendary badge — white style (lives on colored header) ───────────
  Widget _buildLegendaryBadge() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: (14).w, vertical: (5).w),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular((6).w),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.42),
          width: (1.5).w,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('⚡', style: TextStyle(fontSize: (12).sp)),
          SizedBox(width: (6).w),
          Text(
            'LEGENDARY SCORE',
            style: GoogleFonts.nunito(
              color: Colors.white,
              fontSize: (10).sp,
              fontWeight: FontWeight.w900,
              letterSpacing: (1.8).w,
            ),
          ),
          SizedBox(width: (6).w),
          Text('⚡', style: TextStyle(fontSize: (12).sp)),
        ],
      ),
    )
        .animate(onPlay: (c) => c.repeat())
        .shimmer(
            duration: 2200.ms,
            color: Colors.white.withValues(alpha: 0.35),
            angle: 0.3)
        .animate()
        .fadeIn(delay: 160.ms)
        .scale(begin: const Offset(0.8, 0.8));
  }
}

// ── Burst ring painter ────────────────────────────────────────────────────
class _BurstRingPainter extends CustomPainter {
  final double progress;
  final Color color;
  const _BurstRingPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: (1 - progress) * 0.85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    final r = (size.width / 2) * (1 + progress * 0.55);
    canvas.drawCircle(size.center(Offset.zero), r, paint);
  }

  @override
  bool shouldRepaint(_BurstRingPainter old) => old.progress != progress;
}
