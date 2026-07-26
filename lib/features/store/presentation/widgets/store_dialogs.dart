import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../shared/themes/theme_provider.dart';
import '../../../../shared/widgets/game_3d_button.dart';
import '../../../../shared/widgets/info_row.dart';
import '../../../../shared/providers/gamification_providers.dart';
import '../../../../core/utils/accessibility.dart';
import '../../../../core/utils/color_parser.dart';
import '../../../../core/utils/error_helper.dart';
import '../../../../core/utils/number_formatter.dart';
import '../../../../core/constants/app_strings.dart';
import '../../data/models/store_model.dart';
import '../../data/models/reward_pool_model.dart';
import '../providers/store_provider.dart';
import '../providers/reward_pool_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StoreBuyDialog extends ConsumerStatefulWidget {
  final StoreItem item;
  final BloomTheme t;
  final int balance;
  final VoidCallback onDismiss;

  const StoreBuyDialog({
    super.key,
    required this.item,
    required this.t,
    required this.balance,
    required this.onDismiss,
  });

  @override
  ConsumerState<StoreBuyDialog> createState() => _StoreBuyDialogState();
}

class _StoreBuyDialogState extends ConsumerState<StoreBuyDialog> {
  final ValueNotifier<bool> _isBuying = ValueNotifier(false);

  @override
  void dispose() {
    _isBuying.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.t;
    final item = widget.item;
    final balance = widget.balance;
    final onDismiss = widget.onDismiss;
    final remaining = balance - item.price;

    return StatefulBuilder(
      builder: (_, setLocalState) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          constraints: BoxConstraints(maxWidth: (400).w),
          decoration: BoxDecoration(
            color: t.bgSurface,
            borderRadius: BorderRadius.circular((20).w),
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
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(
                  (24).w,
                  (24).w,
                  (24).w,
                  (16).w,
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    'Konfirmasi Pembelian',
                    style: GoogleFonts.nunito(
                      color: t.textPrimary,
                      fontWeight: FontWeight.w900,
                      fontSize: (18).sp,
                    ),
                  ),
                ),
              ),
              Flexible(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: (24).w,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Pastikan kamu yakin dengan pembelian ini. Jewels tidak bisa dikembalikan.',
                        style: GoogleFonts.nunito(
                          color: t.mutedText,
                          fontSize: (13).sp,
                        ),
                      ),
                      SizedBox(height: (16).w),
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all((16).w),
                        decoration: BoxDecoration(
                          color: t.bgPrimary,
                          borderRadius:
                              BorderRadius.circular((12).w),
                          border: Border.all(
                            color: t.textPrimary,
                            width: (1.5).w,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: t.textPrimary,
                              offset: Offset(
                                (2).w,
                                (2).w,
                              ),
                              blurRadius: 0,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: (48).w,
                                  height: (48).w,
                                  decoration: BoxDecoration(
                                    color: t.bgSurface,
                                    borderRadius:
                                        BorderRadius.circular((10).w),
                                    border: Border.all(
                                      color: t.textPrimary,
                                      width: (1.5).w,
                                    ),
                                  ),
                                  child: Center(
                                    child: item.icon.startsWith('http')
                                        ? CachedNetworkImage(
                                            imageUrl: item.icon,
                                            width: (28).w,
                                            height: (28).w,
                                            fit: BoxFit.contain,
                                            placeholder: (_, __) => ExcludeSemantics(
                                              child: Icon(
                                                Icons.inventory_2_rounded,
                                                size: (24).w,
                                                color: t.mutedText,
                                              ),
                                            ),
                                            errorWidget: (_, __, ___) => ExcludeSemantics(
                                              child: Icon(
                                                Icons.inventory_2_rounded,
                                                size: (24).w,
                                                color: t.mutedText,
                                              ),
                                            ),
                                          )
                                        : Text(
                                            item.icon,
                                            style: TextStyle(
                                              fontSize: (24).sp,
                                            ),
                                          ),
                                  ),
                                ),
                                SizedBox(width: (12).w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.name,
                                        style: GoogleFonts.nunito(
                                          color: t.textPrimary,
                                          fontWeight: FontWeight.w800,
                                          fontSize: (14).sp,
                                        ),
                                      ),
                                      SizedBox(height: (2).w),
                                      Text(
                                        itemTypeLabels[item.type] ?? item.type,
                                        style: GoogleFonts.nunito(
                                          color: t.mutedText,
                                          fontSize: (12).sp,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: (14).w),
                            _infoRow(
                              'Harga',
                              Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    ExcludeSemantics(
                                      child: Icon(
                                        Icons.diamond,
                                        size: (14).w,
                                        color: t.info,
                                      ),
                                    ),
                                    SizedBox(width: (4).w),
                                    Text(
                                      '-${formatNumber(item.price)}',
                                    style: GoogleFonts.nunito(
                                      color: t.textPrimary,
                                      fontWeight: FontWeight.w800,
                                      fontSize: (13).sp,
                                    ),
                                  ),
                                ],
                              ),
                              context,
                            ),
                            SizedBox(height: (8).w),
                            _infoRow(
                              'Balance saat ini',
                              Text(
                                formatNumber(balance),
                                style: GoogleFonts.nunito(
                                  color: t.textPrimary,
                                  fontWeight: FontWeight.w800,
                                  fontSize: (13).sp,
                                ),
                              ),
                              context,
                            ),
                            Divider(
                              height: (20).w,
                              color: t.textPrimary.withValues(alpha: 0.1),
                            ),
                            _infoRow(
                              'Sisa balance',
                              Text(
                                formatNumber(remaining),
                                style: GoogleFonts.nunito(
                                  color: remaining >= 0 ? t.info : t.error,
                                  fontWeight: FontWeight.w800,
                                  fontSize: (14).sp,
                                ),
                              ),
                              context,
                            ),
                          ],
                        ),
                      ),
                      if (item.description != null &&
                          item.description!.isNotEmpty) ...[
                        SizedBox(height: (10).w),
                        Text(
                          item.description!,
                          style: GoogleFonts.nunito(
                            color: t.mutedText,
                            fontSize: (13).sp,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              SizedBox(height: (16).w),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  (24).w,
                  0,
                  (24).w,
                  (24).w,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Game3DButton(
                        label: 'Batal',
                        color: t.bgSurface2,
                        shadowColor: t.textPrimary,
                        textColor: t.textPrimary,
                        horizontalPadding: (14).w,
                        verticalPadding: (10).w,
                        onTap: onDismiss,
                      ),
                    ),
                    SizedBox(width: (12).w),
                    Expanded(
                      child: Game3DButton(
                        label: remaining >= 0
                            ? AppStrings.buyNow
                            : AppStrings.insufficientBalance,
                        color: remaining >= 0 ? t.primary : t.bgSurface2,
                        shadowColor: t.textPrimary,
                        textColor: remaining >= 0
                            ? t.primaryContent
                            : t.mutedText,
                        horizontalPadding: (14).w,
                        verticalPadding: (10).w,
                        isLoading: _isBuying.value,
                        onTap: remaining < 0 || _isBuying.value
                            ? null
                            : () async {
                                setLocalState(() => _isBuying.value = true);
                                try {
                                  await ref
                                      .read(storeDsProvider)
                                      .buyItem(item.id);
                                  invalidateGamificationProviders(ref);
                                  ref.invalidate(storeItemsProvider);
                                  ref.invalidate(inventoryProvider);
                                  ref.invalidate(jewelBalanceProvider);
                                  ref.invalidate(jewelHistoryProvider);
                                  if (context.mounted) {
                                    final messenger = ScaffoldMessenger.of(
                                      context,
                                    );
                                    Navigator.of(context).pop();
                                    messenger.showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Berhasil membeli ${item.name}!',
                                          style: GoogleFonts.nunito(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        backgroundColor: t.success,
                                        behavior: SnackBarBehavior.floating,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            (12).w,
                                          ),
                                        ),
                                      ),
                                    );
                                  }
                                } catch (e) {
                                  if (context.mounted) {
                                    final messenger = ScaffoldMessenger.of(
                                      context,
                                    );
                                    Navigator.of(context).pop();
                                    messenger.showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          sanitizeErrorMessage(e),
                                          style: GoogleFonts.nunito(
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        backgroundColor: t.error,
                                        behavior: SnackBarBehavior.floating,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            (12).w,
                                          ),
                                        ),
                                      ),
                                    );
                                  }
                                } finally {
                                  setLocalState(() => _isBuying.value = false);
                                }
                              },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(String label, Widget value, BuildContext c) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            style: GoogleFonts.nunito(
              color: widget.t.mutedText,
              fontWeight: FontWeight.w600,
              fontSize: (13).sp,
            ),
          ),
        ),
        SizedBox(width: (8).w),
        Flexible(child: value),
      ],
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════

class StoreUseDialog extends ConsumerStatefulWidget {
  final InventoryItem invItem;
  final StoreItem storeItem;
  final BloomTheme t;

  const StoreUseDialog({
    super.key,
    required this.invItem,
    required this.storeItem,
    required this.t,
  });

  @override
  ConsumerState<StoreUseDialog> createState() => _StoreUseDialogState();
}

class _StoreUseDialogState extends ConsumerState<StoreUseDialog> {
  final ValueNotifier<bool> _isUsing = ValueNotifier(false);

  @override
  void dispose() {
    _isUsing.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.t;
    final storeItem = widget.storeItem;
    final invItem = widget.invItem;
    final remaining = invItem.quantity - 1;

    return StatefulBuilder(
      builder: (_, setLocalState) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          constraints: BoxConstraints(maxWidth: (400).w),
          decoration: BoxDecoration(
            color: t.bgSurface,
            borderRadius: BorderRadius.circular((20).w),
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
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(
                  (24).w,
                  (24).w,
                  (24).w,
                  (16).w,
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    'Gunakan Item?',
                    style: GoogleFonts.nunito(
                      color: t.textPrimary,
                      fontWeight: FontWeight.w900,
                      fontSize: (18).sp,
                    ),
                  ),
                ),
              ),
              Flexible(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: (24).w,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Item ini akan digunakan dan quantity akan berkurang 1.',
                        style: GoogleFonts.nunito(
                          color: t.mutedText,
                          fontSize: (13).sp,
                        ),
                      ),
                      SizedBox(height: (16).w),
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all((16).w),
                        decoration: BoxDecoration(
                          color: t.bgPrimary,
                          borderRadius:
                              BorderRadius.circular((12).w),
                          border: Border.all(
                            color: t.textPrimary,
                            width: (1.5).w,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: t.textPrimary,
                              offset: Offset(
                                (2).w,
                                (2).w,
                              ),
                              blurRadius: 0,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: (48).w,
                                  height: (48).w,
                                  decoration: BoxDecoration(
                                    color: t.bgSurface,
                                    borderRadius:
                                        BorderRadius.circular((10).w),
                                    border: Border.all(
                                      color: t.textPrimary,
                                      width: (1.5).w,
                                    ),
                                  ),
                                  child: Center(
                                    child: storeItem.icon.startsWith('http')
                                        ? CachedNetworkImage(
                                            imageUrl: storeItem.icon,
                                            width: (28).w,
                                            height: (28).w,
                                            fit: BoxFit.contain,
                                            placeholder: (_, __) => ExcludeSemantics(
                                              child: Icon(
                                                Icons.inventory_2_rounded,
                                                size: (24).w,
                                                color: t.mutedText,
                                              ),
                                            ),
                                            errorWidget: (_, __, ___) => ExcludeSemantics(
                                              child: Icon(
                                                Icons.inventory_2_rounded,
                                                size: (24).w,
                                                color: t.mutedText,
                                              ),
                                            ),
                                          )
                                        : Text(
                                            storeItem.icon,
                                            style: TextStyle(
                                              fontSize: (24).sp,
                                            ),
                                          ),
                                  ),
                                ),
                                SizedBox(width: (12).w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        storeItem.name,
                                        style: GoogleFonts.nunito(
                                          color: t.textPrimary,
                                          fontWeight: FontWeight.w800,
                                          fontSize: (14).sp,
                                        ),
                                      ),
                                      SizedBox(height: (2).w),
                                      Text(
                                        itemTypeLabels[storeItem.type] ??
                                            storeItem.type,
                                        style: GoogleFonts.nunito(
                                          color: t.mutedText,
                                          fontSize: (12).sp,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: (14).w),
                            _infoRow(
                              'Efek',
                              Text(
                                _useEffectDesc(),
                                textAlign: TextAlign.right,
                                style: GoogleFonts.nunito(
                                  color: t.textPrimary,
                                  fontWeight: FontWeight.w600,
                                  fontSize: (13).sp,
                                ),
                              ),
                              context,
                            ),
                            Divider(
                              height: (20).w,
                              color: t.textPrimary.withValues(alpha: 0.1),
                            ),
                            _infoRow(
                              'Quantity setelah pakai',
                              Text(
                                '${invItem.quantity - 1}',
                                style: GoogleFonts.nunito(
                                  color: remaining >= 0
                                      ? t.textPrimary
                                      : t.error,
                                  fontWeight: FontWeight.w800,
                                  fontSize: (14).sp,
                                ),
                              ),
                              context,
                            ),
                          ],
                        ),
                      ),
                      if (storeItem.description != null &&
                          storeItem.description!.isNotEmpty) ...[
                        SizedBox(height: (10).w),
                        Text(
                          storeItem.description!,
                          style: GoogleFonts.nunito(
                            color: t.mutedText,
                            fontSize: (13).sp,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              SizedBox(height: (16).w),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  (24).w,
                  0,
                  (24).w,
                  (24).w,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Game3DButton(
                        label: 'Batal',
                        color: t.bgSurface2,
                        shadowColor: t.textPrimary,
                        textColor: t.textPrimary,
                        horizontalPadding: (14).w,
                        verticalPadding: (10).w,
                        onTap: _isUsing.value
                            ? null
                            : () => Navigator.of(context).pop(),
                      ),
                    ),
                    SizedBox(width: (12).w),
                    if (remaining >= 0)
                      Expanded(
                        child: Game3DButton(
                          label: 'Gunakan',
                          color: t.primary,
                          shadowColor: t.textPrimary,
                          textColor: t.primaryContent,
                          horizontalPadding: (14).w,
                          verticalPadding: (10).w,
                          isLoading: _isUsing.value,
                          onTap: _isUsing.value
                              ? null
                              : () async {
                                  setLocalState(() => _isUsing.value = true);
                                  try {
                                    await ref
                                        .read(storeDsProvider)
                                        .useItem(invItem.itemId.toString());
                                    ref.invalidate(inventoryProvider);
                                    ref.invalidate(jewelBalanceProvider);
                                    ref.invalidate(storeItemsProvider);
                                    if (context.mounted) {
                                      final messenger = ScaffoldMessenger.of(
                                        context,
                                      );
                                      Navigator.of(context).pop();
                                      messenger.showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Berhasil menggunakan ${storeItem.name}!',
                                            style: GoogleFonts.nunito(
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          backgroundColor: t.success,
                                          behavior: SnackBarBehavior.floating,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              (12).w,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                  } catch (e) {
                                    if (context.mounted) {
                                      final messenger = ScaffoldMessenger.of(
                                        context,
                                      );
                                      Navigator.of(context).pop();
                                      messenger.showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            sanitizeErrorMessage(e),
                                            style: GoogleFonts.nunito(
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          backgroundColor: t.error,
                                          behavior: SnackBarBehavior.floating,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              (12).w,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                  } finally {
                                    setLocalState(() => _isUsing.value = false);
                                  }
                                },
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _useEffectDesc() {
    if (widget.storeItem.description != null && widget.storeItem.description!.isNotEmpty) {
      return widget.storeItem.description!;
    }
    final base = itemTypeDescriptions[widget.storeItem.type] ?? '';
    if (widget.storeItem.effectValue != null && widget.storeItem.effectValue! > 0) {
      return '$base (+${widget.storeItem.effectValue})';
    }
    return base;
  }

  Widget _infoRow(String label, Widget value, BuildContext c) {
    return Row(
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            style: GoogleFonts.nunito(
              color: widget.t.mutedText,
              fontWeight: FontWeight.w600,
              fontSize: (13).sp,
            ),
          ),
        ),
        SizedBox(width: (8).w),
        Expanded(
          child: Align(alignment: Alignment.centerRight, child: value),
        ),
      ],
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════

class MysteryBoxBuyDialog extends ConsumerStatefulWidget {
  final RewardPool pool;
  final int balance;
  final BloomTheme t;

  const MysteryBoxBuyDialog({
    super.key,
    required this.pool,
    required this.balance,
    required this.t,
  });

  @override
  ConsumerState<MysteryBoxBuyDialog> createState() => _MysteryBoxBuyDialogState();
}

class _MysteryBoxBuyDialogState extends ConsumerState<MysteryBoxBuyDialog> {
  final ValueNotifier<bool> isPending = ValueNotifier(false);

  @override
  void dispose() {
    isPending.dispose();
    super.dispose();
  }

  String get _icon {
    if (widget.pool.icon != null && widget.pool.icon!.isNotEmpty) return widget.pool.icon!;
    if (widget.pool.name.toLowerCase().contains('legendary')) return '👑';
    if (widget.pool.name.toLowerCase().contains('premium')) return '🎀';
    return '🎁';
  }

  Color? _parseColor(String? hex) => parseColor(hex);

  @override
  Widget build(BuildContext context) {
    final t = widget.t;
    final pool = widget.pool;
    final balance = widget.balance;
    final remaining = balance - pool.jewelCost;

    return StatefulBuilder(
      builder: (_, setLocalState) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          constraints: BoxConstraints(maxWidth: (400).w),
          decoration: BoxDecoration(
            color: t.bgSurface,
            borderRadius: BorderRadius.circular((20).w),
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
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(
                  (24).w,
                  (24).w,
                  (24).w,
                  (16).w,
                ),
                child: Row(
                  children: [
                    Container(
                          width: (36).w,
                          height: (36).w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              (8).w,
                            ),
                            border: Border.all(
                              color: t.textPrimary,
                              width: (1.5).w,
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(
                              (6).w,
                            ),
                            child: _icon.startsWith('http')
                                ? CachedNetworkImage(
                                    imageUrl: _icon,
                                    width: (36).w,
                                    height: (36).w,
                                    fit: BoxFit.contain,
                                    placeholder: (_, __) => Container(
                                      color: t.bgSurface2,
                                      child: ExcludeSemantics(
                                        child: Icon(
                                          Icons.card_giftcard,
                                          size: (20).w,
                                          color: t.mutedText,
                                        ),
                                      ),
                                    ),
                                    errorWidget: (_, __, ___) => Container(
                                      color: t.bgSurface2,
                                      child: ExcludeSemantics(
                                        child: Icon(
                                          Icons.card_giftcard,
                                          size: (20).w,
                                          color: t.mutedText,
                                        ),
                                      ),
                                    ),
                                  )
                                : Container(
                                    color: t.bgSurface2,
                                    alignment: Alignment.center,
                                    child: Text(
                                      _icon,
                                      style: TextStyle(
                                        fontSize: (20).sp,
                                      ),
                                    ),
                                  ),
                          ),
                        )
                        .animate(
                          onPlay: (controller) => a11yReduceMotion(context)
                              ? null
                              : controller.repeat(),
                        )
                        .shimmer(
                          duration: 1200.ms,
                          color: t.primary.withValues(alpha: 0.15),
                        )
                        .scale(
                          begin: const Offset(1.0, 1.0),
                          end: const Offset(1.12, 1.12),
                          duration: 1200.ms,
                          curve: Curves.easeInOut,
                        )
                        .then()
                        .scale(
                          begin: const Offset(1.12, 1.12),
                          end: const Offset(1.0, 1.0),
                          duration: 1200.ms,
                          curve: Curves.easeInOut,
                        ),
                    SizedBox(width: (8).w),
                    Expanded(
                      child: Text(
                        'Beli ${pool.name}?',
                        style: GoogleFonts.nunito(
                          color: t.textPrimary,
                          fontWeight: FontWeight.w900,
                          fontSize: (18).sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: (24).w,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hadiah yang didapat bersifat acak. Jewels tidak bisa dikembalikan setelah pembelian.',
                        style: GoogleFonts.nunito(
                          color: t.mutedText,
                          fontSize: (13).sp,
                        ),
                      ),
                      SizedBox(height: (16).w),
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all((16).w),
                        decoration: BoxDecoration(
                          color: t.bgPrimary,
                          borderRadius:
                              BorderRadius.circular((12).w),
                          border: Border.all(
                            color: t.textPrimary,
                            width: (1.5).w,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: t.textPrimary,
                              offset: Offset(
                                (2).w,
                                (2).w,
                              ),
                              blurRadius: 0,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            InfoRow(
                              label: 'Harga',
                              t: t,
                              value: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  ExcludeSemantics(
                                    child: Icon(
                                      Icons.diamond,
                                      size: (14).w,
                                      color: t.info,
                                    ),
                                  ),
                                  SizedBox(width: (4).w),
                                  Text(
                                    '-${formatNumber(pool.jewelCost)}',
                                    style: GoogleFonts.nunito(
                                      color: t.textPrimary,
                                      fontWeight: FontWeight.w800,
                                      fontSize: (13).sp,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: (8).w),
                            InfoRow(
                              label: 'Balance saat ini',
                              t: t,
                              value: Text(
                                formatNumber(balance),
                                style: GoogleFonts.nunito(
                                  color: t.textPrimary,
                                  fontWeight: FontWeight.w800,
                                  fontSize: (13).sp,
                                ),
                              ),
                            ),
                            Divider(
                              height: (20).w,
                              color: t.textPrimary.withValues(alpha: 0.1),
                            ),
                            InfoRow(
                              label: 'Sisa balance',
                              t: t,
                              value: Text(
                                formatNumber(remaining),
                                style: GoogleFonts.nunito(
                                  color: remaining >= 0 ? t.info : t.error,
                                  fontWeight: FontWeight.w800,
                                  fontSize: (14).sp,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: (16).w),
                      Text(
                        'Kemungkinan Hadiah',
                        style: GoogleFonts.nunito(
                          color: t.mutedText,
                          fontSize: (10).sp,
                          fontWeight: FontWeight.w800,
                          letterSpacing: (1).w,
                        ),
                      ),
                      SizedBox(height: (8).w),
                      ...pool.rewards.map((reward) {
                        final color = _parseColor(reward.color);
                        return Padding(
                          padding: EdgeInsets.only(bottom: (6).w),
                          child: Row(
                            children: [
                              Container(
                                width: (8).w,
                                height: (8).w,
                                decoration: BoxDecoration(
                                  color: color ?? t.mutedText,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              SizedBox(width: (8).w),
                              Expanded(
                                child: Text(
                                  reward.displayLabel,
                                  style: GoogleFonts.nunito(
                                    color: t.textPrimary,
                                    fontWeight: FontWeight.w600,
                                    fontSize: (13).sp,
                                  ),
                                ),
                              ),
                              Text(
                                '${reward.percentage}%',
                                style: GoogleFonts.nunito(
                                  color: t.mutedText,
                                  fontWeight: FontWeight.w700,
                                  fontSize: (12).sp,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
              SizedBox(height: (16).w),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  (24).w,
                  0,
                  (24).w,
                  (24).w,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Game3DButton(
                        label: 'Batal',
                        color: t.bgSurface2,
                        shadowColor: t.textPrimary,
                        textColor: t.textPrimary,
                        horizontalPadding: (14).w,
                        verticalPadding: (10).w,
                        onTap: isPending.value
                            ? null
                            : () => Navigator.of(context).pop(),
                      ),
                    ),
                    SizedBox(width: (12).w),
                    Expanded(
                      child: Game3DButton(
                        label: remaining >= 0
                            ? AppStrings.buyNow
                            : 'Saldo Tidak Cukup',
                        color: remaining >= 0 ? t.primary : t.bgSurface2,
                        shadowColor: t.textPrimary,
                        textColor: remaining >= 0
                            ? t.primaryContent
                            : t.mutedText,
                        horizontalPadding: (14).w,
                        verticalPadding: (10).w,
                        isLoading: isPending.value,
                        onTap: remaining < 0 || isPending.value
                            ? null
                            : () async {
                                setLocalState(() => isPending.value = true);
                                try {
                                  await ref
                                      .read(rewardPoolDsProvider)
                                      .buyPool(pool.id);
                                  invalidateGamificationProviders(ref);
                                  ref.invalidate(storeItemsProvider);
                                  ref.invalidate(inventoryProvider);
                                  ref.invalidate(rewardPoolsProvider);
                                  ref.invalidate(jewelBalanceProvider);
                                  ref.invalidate(jewelHistoryProvider);
                                  if (context.mounted) {
                                    Navigator.of(context).pop();
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Berhasil membeli ${pool.name}!',
                                          style: GoogleFonts.nunito(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        backgroundColor: t.success,
                                        behavior: SnackBarBehavior.floating,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            (12).w,
                                          ),
                                        ),
                                      ),
                                    );
                                  }
                                } catch (e) {
                                  if (context.mounted) {
                                    setLocalState(
                                      () => isPending.value = false,
                                    );
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          sanitizeErrorMessage(e),
                                          style: GoogleFonts.nunito(
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        backgroundColor: t.error,
                                        behavior: SnackBarBehavior.floating,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            (12).w,
                                          ),
                                        ),
                                      ),
                                    );
                                  }
                                }
                              },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}