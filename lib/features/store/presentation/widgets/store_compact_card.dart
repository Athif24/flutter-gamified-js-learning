import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../shared/themes/theme_provider.dart';

import '../../../../shared/widgets/game_3d_button.dart';
import '../../../../core/utils/number_formatter.dart';
import '../../data/models/store_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

const _typeBadgeColors = <String, Color>{
  'life_refill': Color(0xFFEF4444),
  'full_lives': Color(0xFFEF4444),
  'xp_boost': Color(0xFFF59E0B),
  'streak_freeze': Color(0xFF3B82F6),
  'double_xp': Color(0xFF8B5CF6),
  'mystery_box': Color(0xFFA855F7),
};

class StoreCompactCard extends ConsumerWidget {
  final StoreItem item;
  final BloomTheme t;
  final WidgetRef ref;
  final int balance;
  final void Function(StoreItem) onBuy;

  const StoreCompactCard({
    super.key,
    required this.item,
    required this.t,
    required this.ref,
    required this.balance,
    required this.onBuy,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canAfford = balance >= item.price;

    return Container(
      padding: EdgeInsets.all((14).w),
      decoration: BoxDecoration(
        color: t.bgSurface,
        borderRadius: BorderRadius.circular((16).w),
        border: Border.all(
          color: t.textPrimary,
          width: (2).w,
        ),
        boxShadow: [
          BoxShadow(
            color: t.textPrimary,
            offset: Offset(
              (3).w,
              (3).w,
            ),
            blurRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: (44).w,
                height: (44).w,
                decoration: BoxDecoration(
                  color: t.bgSurface2,
                  borderRadius: BorderRadius.circular((10).w),
                  border: Border.all(
                    color: t.textPrimary,
                    width: (1.5).w,
                  ),
                ),
                child: Center(
                  child: item.icon.startsWith('http')
                      ? CachedNetworkImage(
                          imageUrl: item.icon,
                          width: (26).w,
                          height: (26).w,
                          fit: BoxFit.contain,
                          placeholder: (_, __) => ExcludeSemantics(
                            child: Icon(
                              Icons.inventory_2_rounded,
                              size: (22).w,
                              color: t.mutedText,
                            ),
                          ),
                          errorWidget: (_, __, ___) => ExcludeSemantics(
                            child: Icon(
                              Icons.inventory_2_rounded,
                              size: (22).w,
                              color: t.mutedText,
                            ),
                          ),
                        )
                      : Text(
                          item.icon,
                          style: TextStyle(fontSize: (22).sp),
                        ),
                ),
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: (5).w,
                  vertical: (2).w,
                ),
                decoration: BoxDecoration(
                  color: (_typeBadgeColors[item.type] ?? t.mutedText)
                      .withValues(alpha: 0.15),
                  borderRadius:
                      BorderRadius.circular((4).w),
                  border: Border.all(
                    color: (_typeBadgeColors[item.type] ?? t.mutedText)
                        .withValues(alpha: 0.5),
                  ),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    itemTypeLabels[item.type] ?? item.type,
                    style: GoogleFonts.nunito(
                      color: _typeBadgeColors[item.type] ?? t.mutedText,
                      fontSize: (9).sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: (10).w),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              item.name,
              style: GoogleFonts.nunito(
                color: t.textPrimary,
                fontWeight: FontWeight.w800,
                fontSize: (13).sp,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(height: (3).w),
          if (item.description != null && item.description!.isNotEmpty)
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                item.description!,
                style: GoogleFonts.nunito(
                  color: t.mutedText,
                  fontSize: (10).sp,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            )
          else
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                itemTypeDescriptions[item.type] ?? '',
                style: GoogleFonts.nunito(
                  color: t.mutedText,
                  fontSize: (10).sp,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          const Spacer(),
          Row(
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ExcludeSemantics(
                    child: Icon(
                      Icons.diamond,
                      size: (12).w,
                      color: t.info,
                    ),
                  ),
                  SizedBox(width: (3).w),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      formatNumber(item.price),
                      style: GoogleFonts.nunito(
                        color: t.textPrimary,
                        fontWeight: FontWeight.w800,
                        fontSize: (12).sp,
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Semantics(
                label: canAfford ? 'Beli ${item.name}' : 'Saldo Tidak Cukup',
                child: Game3DButton(
                  label: 'Beli',
                  color: t.primary,
                  shadowColor: t.textPrimary,
                  textColor: t.primaryContent,
                  horizontalPadding: (10).w,
                  verticalPadding: (6).w,
                  onTap: canAfford
                      ? () {
                          onBuy(item);
                        }
                      : null,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}