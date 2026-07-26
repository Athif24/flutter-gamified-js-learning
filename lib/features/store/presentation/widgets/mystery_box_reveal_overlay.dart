import 'dart:math';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../shared/themes/theme_provider.dart';
import '../../../../core/utils/accessibility.dart';import '../../data/models/reward_pool_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum _RevealPhase { box, reveal }

class MysteryBoxRevealOverlay extends StatefulWidget {
  final MysteryBoxResult result;
  final String poolName;
  final String? poolIcon;
  final VoidCallback onDismiss;
  final VoidCallback onOpenAgain;
  final bool canOpenAgain;
  final BloomTheme t;

  const MysteryBoxRevealOverlay({
    super.key,
    required this.result,
    required this.poolName,
    this.poolIcon,
    required this.onDismiss,
    required this.onOpenAgain,
    required this.canOpenAgain,
    required this.t,
  });

  @override
  State<MysteryBoxRevealOverlay> createState() =>
      _MysteryBoxRevealOverlayState();
}

class _MysteryBoxRevealOverlayState extends State<MysteryBoxRevealOverlay>
    with SingleTickerProviderStateMixin {
  _RevealPhase _phase = _RevealPhase.box;
  bool _showFlash = false;
  late AnimationController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    // Timeline: box (0-1400ms) -> flash (1400-1800ms) -> reveal (1800ms+)
    Future.delayed(const Duration(milliseconds: 1400), () {
      if (mounted) setState(() => _showFlash = true);
    });
    Future.delayed(const Duration(milliseconds: 1800), () {
      if (mounted) {
        setState(() => _phase = _RevealPhase.reveal);
        _confettiController.forward();
      }
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  String get _boxIcon {
    if (widget.poolIcon != null && widget.poolIcon!.isNotEmpty) {
      return widget.poolIcon!;
    }
    if (widget.poolName.toLowerCase().contains('legendary')) return '👑';
    if (widget.poolName.toLowerCase().contains('premium')) return '🎀';
    return '🎁';
  }

  Color get _rewardColor {
    switch (widget.result.rewardType) {
      case 'xp':
        return widget.t.success;
      case 'jewels':
        return widget.t.info;
      case 'item':
        return widget.t.accent;
      default:
        return widget.t.primary;
    }
  }

  IconData get _rewardIcon {
    switch (widget.result.rewardType) {
      case 'xp':
        return Icons.bolt_rounded;
      case 'jewels':
        return Icons.diamond_rounded;
      case 'item':
        return Icons.card_giftcard_rounded;
      default:
        return Icons.star_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              widget.t.bgPrimary,
              widget.t.bgSurface,
              widget.t.bgSurface2,
            ],
          ),
        ),
        child: Stack(
          children: [
            // Confetti particles (skipped if reduced motion)
                if (_phase == _RevealPhase.reveal &&
                    widget.result.isGoodReward &&
                    !a11yReduceMotion(context))
                  ...List.generate(
                    20,
                    (i) => _ConfettiParticle(
                      controller: _confettiController,
                      index: i,
                      isGoodReward: widget.result.isGoodReward,
                      color: [
                        widget.t.primary,
                        widget.t.secondary,
                        widget.t.accent,
                        widget.t.success,
                        widget.t.info,
                      ][i % 5],
                    ),
                  ),

            // Main content
            Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: (24).w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Box phase
                    if (_phase == _RevealPhase.box)
                      Column(
                        children: [
                          _boxIcon.startsWith('http')
                              ? CachedNetworkImage(
                                  imageUrl: _boxIcon,
                                  width: (128).w,
                                  height: (128).w,
                                  fit: BoxFit.contain,
                                  placeholder: (_, __) => Text(
                                    _boxIcon,
                                    style: TextStyle(
                                      fontSize: (128).sp,
                                    ),
                                  ),
                                  errorWidget: (_, __, ___) => Text(
                                    _boxIcon,
                                    style: TextStyle(
                                      fontSize: (128).sp,
                                    ),
                                  ),
                                )
                              : Text(
                                      _boxIcon,
                                      style: TextStyle(
                                        fontSize: (128).sp,
                                      ),
                                    )
                                    .animate(
                                      onPlay: (c) => a11yReduceMotion(context)
                                          ? null
                                          : c.repeat(),
                                    )
                                    .shake(
                                      duration: const Duration(
                                        milliseconds: 600,
                                      ),
                                      hz: 3,
                                      rotation: 0.15,
                                      curve: Curves.easeInOut,
                                    ),
                          SizedBox(height: (16).w),
                          Text(
                            widget.poolName,
                            style: GoogleFonts.nunito(
                              color: widget.t.textPrimary.withValues(
                                alpha: 0.8,
                              ),
                              fontSize: (18).sp,
                              fontWeight: FontWeight.w800,
                            ),
                          ).animate().fadeIn(delay: 300.ms),
                        ],
                      ),

                    // Flash
                    if (_showFlash)
                      Container(color: widget.t.primary.withValues(alpha: 0.3))
                          .animate(
                            onComplete: (c) {
                              if (mounted) {
                                setState(() => _showFlash = false);
                              }
                            },
                          )
                          .fadeIn(duration: 100.ms)
                          .fadeOut(
                            duration: 300.ms,
                            delay: const Duration(milliseconds: 100),
                          ),

                    // Reveal phase
                    if (_phase == _RevealPhase.reveal)
                      _RewardReveal(
                        result: widget.result,
                        rewardColor: _rewardColor,
                        rewardIcon: _rewardIcon,
                        onDismiss: widget.onDismiss,
                        onOpenAgain: widget.onOpenAgain,
                        canOpenAgain: widget.canOpenAgain,
                        t: widget.t,
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RewardReveal extends StatefulWidget {
  final MysteryBoxResult result;
  final Color rewardColor;
  final IconData rewardIcon;
  final VoidCallback onDismiss;
  final VoidCallback onOpenAgain;
  final bool canOpenAgain;
  final BloomTheme t;

  const _RewardReveal({
    required this.result,
    required this.rewardColor,
    required this.rewardIcon,
    required this.onDismiss,
    required this.onOpenAgain,
    required this.canOpenAgain,
    required this.t,
  });

  @override
  State<_RewardReveal> createState() => _RewardRevealState();
}

class _RewardRevealState extends State<_RewardReveal> {
  int _displayAmount = 0;
  bool _counterDone = false;

  @override
  void initState() {
    super.initState();
    _animateCounter();
  }

  Future<void> _animateCounter() async {
    const duration = Duration(milliseconds: 1200);
    const steps = 60;
    final stepDuration = duration.inMilliseconds ~/ steps;

    for (int i = 0; i <= steps; i++) {
      if (!mounted) return;
      final progress = i / steps;
      final eased = 1 - pow(1 - progress, 3);
      setState(() {
        _displayAmount = (widget.result.amount * eased).round();
      });
      await Future.delayed(Duration(milliseconds: stepDuration));
    }
    if (mounted) setState(() => _counterDone = true);
  }

  bool get _isGoodReward => widget.result.isGoodReward;

  Widget _buildRewardIcon() {
    final size = (_isGoodReward ? 96 : 78).w;
    final icon = widget.result.rewardType == 'item' && widget.result.itemIcon != null
        ? CachedNetworkImage(
            imageUrl: widget.result.itemIcon!,
            width: (_isGoodReward ? 60 : 50).w,
            height: (_isGoodReward ? 60 : 50).w,
            fit: BoxFit.contain,
            placeholder: (_, __) => ExcludeSemantics(
              child: Icon(widget.rewardIcon, size: (_isGoodReward ? 46 : 38).w, color: widget.rewardColor),
            ),
            errorWidget: (_, __, ___) => ExcludeSemantics(
              child: Icon(widget.rewardIcon, size: (_isGoodReward ? 46 : 38).w, color: widget.rewardColor),
            ),
          )
        : ExcludeSemantics(
            child: Icon(widget.rewardIcon, size: (_isGoodReward ? 46 : 38).w, color: widget.rewardColor),
          );

    final container = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: widget.rewardColor.withValues(alpha: 0.12),
        shape: BoxShape.circle,
        border: Border.all(
          color: _isGoodReward ? widget.t.textPrimary : widget.rewardColor,
          width: (_isGoodReward ? 3 : 2).w,
        ),
        boxShadow: _isGoodReward
            ? [
                BoxShadow(
                  color: widget.t.textPrimary,
                  offset: Offset((5).w, (5).w),
                  blurRadius: 0,
                ),
                BoxShadow(
                  color: widget.rewardColor.withValues(alpha: 0.35),
                  blurRadius: (28).w,
                  spreadRadius: (6).w,
                ),
              ]
            : [
                BoxShadow(
                  color: widget.rewardColor.withValues(alpha: 0.25),
                  blurRadius: (16).w,
                ),
              ],
      ),
      child: Center(child: icon),
    );

    if (_isGoodReward) {
      return container
          .animate()
          .scale(begin: const Offset(0, 0), duration: 800.ms, curve: Curves.elasticOut)
          .fadeIn(duration: 200.ms)
          .then(delay: 300.ms)
          .shimmer(duration: 1400.ms, color: Colors.white.withValues(alpha: 0.6))
          .then()
          .animate(onPlay: (c) => c.repeat(reverse: true))
          .scale(begin: const Offset(1, 1), end: const Offset(1.04, 1.04), duration: 900.ms, curve: Curves.easeInOut);
    }
    return container
        .animate()
        .scale(begin: const Offset(0.3, 0.3), duration: 500.ms, curve: Curves.easeOutBack)
        .fadeIn(duration: 300.ms);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Emoji
        Text('🎉', style: TextStyle(fontSize: (48).sp))
            .animate()
            .scale(delay: 200.ms, duration: 600.ms, curve: Curves.elasticOut),
        SizedBox(height: (24).w),

        // Reward icon circle
        _buildRewardIcon(),

        SizedBox(height: (16).w),

        // "Kamu mendapatkan"
        Text(
          'Kamu mendapatkan',
          style: GoogleFonts.nunito(
            color: widget.t.mutedText,
            fontSize: (12).sp,
            fontWeight: FontWeight.w700,
            letterSpacing: (1).w,
          ),
        ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2),

        SizedBox(height: (4).w),

        // Reward display label
        Text(
          widget.result.displayLabel,
          style: GoogleFonts.nunito(
            color: widget.rewardColor,
            fontSize: (28).sp,
            fontWeight: FontWeight.w900,
          ),
          textAlign: TextAlign.center,
        ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2),

        SizedBox(height: (8).w),

        // Animated counter
        if (_isGoodReward && _counterDone)
          Text(
            '+$_displayAmount ${widget.result.rewardLabel}',
            style: GoogleFonts.nunito(
              color: widget.rewardColor,
              fontSize: (22).sp,
              fontWeight: FontWeight.w800,
            ),
          ).animate().scale(
            begin: const Offset(0.8, 0.8),
            duration: 300.ms,
            curve: Curves.easeOutBack,
          ).fadeIn(duration: 200.ms)
        else
          Text(
            '+$_displayAmount ${widget.result.rewardLabel}',
            style: GoogleFonts.nunito(
              color: widget.t.textSecondary,
              fontSize: (18).sp,
              fontWeight: FontWeight.w800,
            ),
          ).animate().fadeIn(delay: 800.ms),

        SizedBox(height: (32).w),

        // Buttons
        if (widget.canOpenAgain) ...[
          Bounceable(
            onTap: () {
              Navigator.of(context).pop();
              widget.onOpenAgain();
            },
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: (16).w),
              decoration: BoxDecoration(
                color: widget.t.primary,
                borderRadius: BorderRadius.circular((10).w),
                border: Border.all(
                  color: widget.t.primary.withValues(alpha: 0.5),
                  width: (2).w,
                ),
                boxShadow: [
                  BoxShadow(
                    color: widget.t.textPrimary.withValues(alpha: 0.3),
                    offset: Offset(
                      (2).w,
                      (2).w,
                    ),
                    blurRadius: 0,
                  ),
                ],
              ),
              child: Text(
                'Buka Lagi',
                textAlign: TextAlign.center,
                style: GoogleFonts.nunito(
                  color: widget.t.primaryContent,
                  fontSize: (16).sp,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ).animate().fadeIn(delay: 1000.ms).slideY(begin: 0.3),
          SizedBox(height: (12).w),
        ],

        // Button TUTUP
        Bounceable(
              onTap: () {
                widget.onDismiss();
              },
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: (16).w),
                decoration: BoxDecoration(
                  color: widget.t.bgSurface2,
                  borderRadius: BorderRadius.circular((10).w),
                border: Border.all(
                  color: widget.t.primary.withValues(alpha: 0.5),
                  width: (2).w,
                ),
                boxShadow: [
                  BoxShadow(
                    color: widget.t.textPrimary.withValues(alpha: 0.3),
                    offset: Offset(
                      (2).w,
                      (2).w,
                    ),
                    blurRadius: 0,
                  ),
                ],
                ),
                child: Text(
                  'Tutup',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.nunito(
                    color: widget.t.primaryContent,
                    fontSize: (14).sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            )
            .animate()
            .fadeIn(delay: widget.canOpenAgain ? 1100.ms : 1000.ms)
            .slideY(begin: 0.3),

        SizedBox(height: (24).w),
      ],
    );
  }
}

// ── Confetti particle ──────────────────────────────────────────────────

class _ConfettiParticle extends StatelessWidget {
  final AnimationController controller;
  final int index;
  final bool isGoodReward;
  final Color color;

  const _ConfettiParticle({
    required this.controller,
    required this.index,
    required this.isGoodReward,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final random = Random(index * 7);
    final startX = random.nextDouble() * MediaQuery.of(context).size.width;
    final size = isGoodReward
        ? (9 + (index % 3) * 3.0).w
        : (6.0).w;
    final isCircle = isGoodReward ? index.isEven : random.nextBool();

    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) {
        final progress = controller.value;
        final endY = isGoodReward
            ? MediaQuery.of(context).size.height * 0.9
            : MediaQuery.of(context).size.height * 0.8;
        final currentY = -50 + (endY + 50) * progress;
        final wobble = sin(progress * 4 * pi + index);
        final opacity = (1 - progress).clamp(0.0, 1.0);

        return Positioned(
          left: startX + wobble * 20,
          top: currentY,
          child: Opacity(
            opacity: opacity,
            child: Transform.rotate(
              angle: progress * 4 * pi + index,
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  color: color,
                  shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
                  borderRadius: isCircle ? null : BorderRadius.circular((2).w),
                  border: isGoodReward
                      ? Border.all(color: color.withValues(alpha: 0.6), width: 1)
                      : null,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}