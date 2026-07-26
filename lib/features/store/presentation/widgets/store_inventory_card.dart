import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../shared/themes/theme_provider.dart';
import '../../../../shared/widgets/game_3d_button.dart';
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

class StoreInventoryCard extends ConsumerWidget {
  final InventoryItem item;
  final BloomTheme t;
  final WidgetRef ref;
  final void Function(InventoryItem, StoreItem) onUse;
  final void Function(InventoryItem, StoreItem) onOpenMysteryBox;

  const StoreInventoryCard({
    super.key,
    required this.item,
    required this.t,
    required this.ref,
    required this.onUse,
    required this.onOpenMysteryBox,
  });

  void _onUse(BuildContext context) {
    final storeItem = item.item;
    if (storeItem == null) return;
    onUse(item, storeItem);
  }

  void _onOpenMysteryBox(BuildContext context) {
    final storeItem = item.item;
    if (storeItem == null) return;
    onOpenMysteryBox(item, storeItem);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final storeItem = item.item;
    if (storeItem == null) return const SizedBox.shrink();

    final isMysteryBox = storeItem.type == 'mystery_box';
    final canUse = storeItem.isConsumable && item.quantity > 0;
    final typeColor = _typeBadgeColors[storeItem.type] ?? t.mutedText;

    return Container(
      padding: EdgeInsets.all((20).w),
      decoration: BoxDecoration(
        color: isMysteryBox ? null : t.bgSurface,
        gradient: isMysteryBox
            ? LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.alphaBlend(
                    const Color(0xFFA855F7).withValues(alpha: 0.05),
                    t.bgSurface,
                  ),
                  Color.alphaBlend(
                    const Color(0xFFEC4899).withValues(alpha: 0.05),
                    t.bgSurface,
                  ),
                ],
              )
            : null,
        borderRadius: BorderRadius.circular((18).w),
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
                width: (56).w,
                height: (56).w,
                decoration: BoxDecoration(
                  color: t.bgSurface2,
                  borderRadius:
                      BorderRadius.circular((12).w),
                  border: Border.all(
                    color: t.textPrimary,
                    width: (1.5).w,
                  ),
                ),
                child: Center(
                  child: storeItem.icon.startsWith('http')
                      ? CachedNetworkImage(
                          imageUrl: storeItem.icon,
                          width: (32).w,
                          height: (32).w,
                          fit: BoxFit.contain,
                          placeholder: (_, __) => ExcludeSemantics(
                            child: Icon(
                              Icons.inventory_2_rounded,
                              size: (28).w,
                              color: t.mutedText,
                            ),
                          ),
                          errorWidget: (_, __, ___) => ExcludeSemantics(
                            child: Icon(
                              Icons.inventory_2_rounded,
                              size: (28).w,
                              color: t.mutedText,
                            ),
                          ),
                        )
                      : Text(
                          storeItem.icon,
                          style: TextStyle(fontSize: (28).sp),
                        ),
                ),
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: (8).w,
                      vertical: (3).w,
                    ),
                    decoration: BoxDecoration(
                      color: typeColor.withValues(alpha: 0.15),
                      borderRadius:
                          BorderRadius.circular((6).w),
                      border: Border.all(
                        color: typeColor.withValues(alpha: 0.5),
                      ),
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        itemTypeLabels[storeItem.type] ?? storeItem.type,
                        style: GoogleFonts.nunito(
                          color: typeColor,
                          fontSize: (11).sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: (6).w),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: (8).w,
                      vertical: (2).w,
                    ),
                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular((6).w),
                      border: Border.all(
                        color: t.textPrimary.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Text(
                      'x${item.quantity}',
                      style: GoogleFonts.nunito(
                        color: t.textPrimary,
                        fontWeight: FontWeight.w800,
                        fontSize: (13).sp,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: (12).w),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              storeItem.name,
              style: GoogleFonts.nunito(
                color: t.textPrimary,
                fontWeight: FontWeight.w800,
                fontSize: (16).sp,
              ),
            ),
          ),
          SizedBox(height: (4).w),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              _itemEffectDesc(storeItem),
              style: GoogleFonts.nunito(
                color: t.mutedText,
                fontSize: (12).sp,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(height: (12).w),
          Divider(
            height: (1).w,
            color: t.textPrimary.withValues(alpha: 0.1),
          ),
          SizedBox(height: (10).w),
          Row(
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  'Diperoleh: ${formatDate(item.acquiredAt ?? '')}',
                  style: GoogleFonts.nunito(
                    color: t.mutedText,
                    fontSize: (10).sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const Spacer(),
              if (canUse)
                Semantics(
                  label: isMysteryBox
                      ? 'Buka Mystery Box'
                      : 'Gunakan ${storeItem.name}',
                  child: Game3DButton(
                    label: isMysteryBox ? 'Buka' : 'Gunakan',
                    color: t.primary,
                    shadowColor: t.textPrimary,
                    textColor: t.primaryContent,
                    horizontalPadding: (14).w,
                    verticalPadding: (6).w,
                    onTap: () => isMysteryBox
                        ? _onOpenMysteryBox(context)
                        : _onUse(context),
                  ),
                )
              else
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: (14).w,
                    vertical: (7).w,
                  ),
                  decoration: BoxDecoration(
                    color: t.bgSurface2,
                    borderRadius:
                        BorderRadius.circular((10).w),
                    border: Border.all(
                      color: t.textPrimary,
                      width: (2).w,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ExcludeSemantics(
                        child: Icon(
                          Icons.block_rounded,
                          size: (14).w,
                          color: t.mutedText,
                        ),
                      ),
                      SizedBox(width: (4).w),
                      Text(
                        storeItem.isConsumable
                            ? 'Habis'
                            : 'Tidak bisa digunakan',
                        style: GoogleFonts.nunito(
                          color: t.mutedText,
                          fontWeight: FontWeight.w800,
                          fontSize: (11).sp,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  String _itemEffectDesc(StoreItem si) {
    if (si.description != null && si.description!.isNotEmpty) {
      return si.description!;
    }
    final base = itemTypeDescriptions[si.type] ?? '';
    if (si.effectValue != null && si.effectValue! > 0) {
      return '$base (+${si.effectValue})';
    }
    return base;
  }
}