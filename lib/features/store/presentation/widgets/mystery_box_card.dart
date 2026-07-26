import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../shared/themes/theme_provider.dart';
import '../../../../shared/widgets/game_3d_button.dart';
import '../../../../core/utils/accessibility.dart';
import '../../../../core/utils/color_parser.dart';
import '../../../../core/utils/number_formatter.dart';import '../../data/models/reward_pool_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MysteryBoxCard extends StatelessWidget {
  final RewardPool pool;
  final int balance;
  final bool isPending;
  final VoidCallback onBuy;
  final BloomTheme t;

  const MysteryBoxCard({
    super.key,
    required this.pool,
    required this.balance,
    this.isPending = false,
    required this.onBuy,
    required this.t,
  });

  bool get canAfford => balance >= pool.jewelCost;

  String get _icon {
    if (pool.icon != null && pool.icon!.isNotEmpty) return pool.icon!;
    if (pool.name.toLowerCase().contains('legendary')) return '👑';
    if (pool.name.toLowerCase().contains('premium')) return '🎀';
    return '🎁';
  }

  Color? get _bgColor {
    final c = pool.color;
    if (c == null || c.isEmpty) return null;
    try {
      return Color(int.parse(c.replaceFirst('#', '0xFF')));
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bgCol = _bgColor;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular((18).w),
        border: Border.all(color: t.textPrimary, width: (2).w),
        boxShadow: [
          BoxShadow(
            color: t.textPrimary,
            offset: Offset((3).w, (3).w),
            blurRadius: 0,
          ),
        ],
        gradient: bgCol != null
            ? LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.alphaBlend(bgCol.withValues(alpha: 0.18), t.bgSurface),
                  Color.alphaBlend(bgCol.withValues(alpha: 0.08), t.bgSurface),
                ],
              )
            : LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.alphaBlend(
                    t.primary.withValues(alpha: 0.1),
                    t.bgSurface,
                  ),
                  Color.alphaBlend(t.info.withValues(alpha: 0.1), t.bgSurface),
                ],
              ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular((16).w),
        child: Stack(
          children: [
            // Shimmer overlay
            Positioned.fill(
              child:
                  Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              t.primary.withValues(alpha: 0.06),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      )
                      .animate(
                        onPlay: (controller) => a11yReduceMotion(context)
                            ? null
                            : controller.repeat(),
                      )
                      .slideX(
                        begin: -1,
                        end: 3,
                        duration: const Duration(seconds: 3),
                        curve: Curves.linear,
                      ),
            ),

            // Content
            Padding(
              padding: EdgeInsets.fromLTRB(
                (16).w,
                (16).w,
                (16).w,
                (16).w,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── GRUP ATAS ──
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header: Icon + Badge
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Icon
                          Container(
                                width: (40).w,
                                height: (40).w,
                                decoration: BoxDecoration(
                                  color: t.bgSurface.withValues(alpha: 0.8),
                                  borderRadius: BorderRadius.circular(
                                    (10).w,
                                  ),
                                  border: Border.all(
                                    color: t.textPrimary,
                                    width: (1.5).w,
                                  ),
                                ),
                                child: Center(
                                  child: _icon.startsWith('http')
                                      ? CachedNetworkImage(
                                          imageUrl: _icon,
                                          width: (24).w,
                                          height: (24).w,
                                          fit: BoxFit.contain,
                                          placeholder: (_, __) =>
                                              ExcludeSemantics(
                                                child: Icon(
                                                  Icons.card_giftcard,
                                                  size: (24).w,
                                                  color: t.mutedText,
                                                ),
                                              ),
                                          errorWidget: (_, __, ___) =>
                                              ExcludeSemantics(
                                                child: Icon(
                                                  Icons.card_giftcard,
                                                  size: (24).w,
                                                  color: t.mutedText,
                                                ),
                                              ),
                                        )
                                      : SizedBox(
                                          width: (24).w,
                                          height: (24).w,
                                          child: Center(
                                            child: Text(
                                              _icon,
                                              style: TextStyle(
                                                fontSize: (20).sp,
                                              ),
                                            ),
                                          ),
                                        ),
                                ),
                              )
                              .animate(
                                onPlay: (controller) =>
                                    a11yReduceMotion(context)
                                    ? null
                                    : controller.repeat(),
                              )
                              .scale(
                                begin: const Offset(1.0, 1.0),
                                end: const Offset(1.06, 1.06),
                                duration: const Duration(milliseconds: 1200),
                                curve: Curves.easeInOut,
                              )
                              .then()
                              .scale(
                                begin: const Offset(1.06, 1.06),
                                end: const Offset(1.0, 1.0),
                                duration: const Duration(milliseconds: 1200),
                                curve: Curves.easeInOut,
                              ),
                          const Spacer(),
                          // Tier badge
                          if (pool.badgeLabel != null &&
                              pool.badgeLabel!.isNotEmpty)
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: (7).w,
                                vertical: (2).w,
                              ),
                              decoration: BoxDecoration(
                                color: t.bgSurface.withValues(alpha: 0.3),
                                borderRadius: BorderRadius.circular(
                                  (5).w,
                                ),
                                border: Border.all(
                                  color: t.textPrimary.withValues(alpha: 0.35),
                                ),
                              ),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  pool.badgeLabel!,
                                  style: GoogleFonts.nunito(
                                    color: t.textPrimary,
                                    fontSize: (10).sp,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                      SizedBox(height: (8).w),
                      // Name + description
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          pool.name,
                          style: GoogleFonts.nunito(
                            color: t.textPrimary,
                            fontWeight: FontWeight.w800,
                            fontSize: (14).sp,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(height: (3).w),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'Buka untuk mendapatkan hadiah acak!',
                          style: GoogleFonts.nunito(
                            color: t.mutedText,
                            fontSize: (11).sp,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),

                  // ── GRUP TENGAH (conditional) ──
                  if (pool.rewards.isNotEmpty) ...[
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            'Kemungkinan Hadiah',
                            style: GoogleFonts.nunito(
                              color: t.mutedText,
                              fontSize: (9).sp,
                              fontWeight: FontWeight.w800,
                              letterSpacing: (1).w,
                            ),
                          ),
                        ),
                        SizedBox(height: (4).w),
                        Wrap(
                          spacing: (4).w,
                          runSpacing: (4).w,
                          children: pool.rewards.map((reward) {
                            final color = _parseColor(reward.color);
                            return Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: (6).w,
                                vertical: (2).w,
                              ),
                              decoration: BoxDecoration(
                                color: color != null
                                    ? color.withValues(alpha: 0.15)
                                    : t.bgSurface2,
                                borderRadius: BorderRadius.circular(
                                  (4).w,
                                ),
                                border: Border.all(
                                  color: color != null
                                      ? color.withValues(alpha: 0.35)
                                      : t.mutedText.withValues(alpha: 0.3),
                                ),
                              ),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  '${reward.displayLabel} ${reward.percentage}%',
                                  style: GoogleFonts.nunito(
                                    color: color ?? t.textPrimary,
                                    fontSize: (9).sp,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ],

                  // ── GRUP BAWAH ──
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Divider(
                        height: (1).w,
                        color: t.textPrimary.withValues(alpha: 0.1),
                      ),
                      SizedBox(height: (6).w),
                      // Footer: Price + Buy button
                      Row(
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ExcludeSemantics(
                                child: Icon(
                                  Icons.diamond,
                                  size: (16).w,
                                  color: t.info,
                                ),
                              ),
                              SizedBox(width: (4).w),
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  formatNumber(pool.jewelCost),
                                  style: GoogleFonts.nunito(
                                    color: t.textPrimary,
                                    fontWeight: FontWeight.w800,
                                    fontSize: (14).sp,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          _BuyButton(
                            canAfford: canAfford,
                            isPending: isPending,
                            onTap: canAfford && !isPending ? onBuy : null,
                            t: t,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color? _parseColor(String? hex) => parseColor(hex);
}

class _BuyButton extends StatelessWidget {
  final bool canAfford;
  final bool isPending;
  final VoidCallback? onTap;
  final BloomTheme t;

  const _BuyButton({
    required this.canAfford,
    this.isPending = false,
    required this.onTap,
    required this.t,
  });

  @override
  Widget build(BuildContext context) {
    final isLoading = isPending && canAfford;
    return Semantics(
      label: isLoading
          ? 'Memproses...'
          : canAfford
          ? 'Beli Mystery Box'
          : 'Saldo Tidak Cukup',
      child: Game3DButton(
        label: isLoading ? '' : 'Beli',
        color: t.primary,
        shadowColor: t.textPrimary,
        textColor: t.primaryContent,
        horizontalPadding: (14).w,
        verticalPadding: (6).w,
        isLoading: isLoading,
        onTap: canAfford && !isPending ? onTap : null,
        child: isLoading
            ? null
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.card_giftcard,
                    size: (14).w,
                    color: canAfford ? t.primaryContent : t.mutedText,
                  ),
                  SizedBox(width: (4).w),
                  Text(
                    'Beli',
                    style: GoogleFonts.nunito(
                      color: t.primaryContent,
                      fontWeight: FontWeight.w800,
                      fontSize: (12).sp,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}