import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';import '../../../../core/utils/number_formatter.dart';
import '../../../../shared/themes/theme_provider.dart';
import '../../../../shared/widgets/main_screen.dart';
import '../../../profile/presentation/providers/profile_provider.dart';
import '../providers/store_provider.dart';
import '../providers/reward_pool_provider.dart';
import '../widgets/store_tab_btn.dart';
import '../widgets/store_skeleton.dart';
import '../widgets/store_shop_tab.dart';
import '../widgets/store_inventory_tab.dart';
import '../widgets/store_history_tab.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// ════════════════════════════════════════════════════════════════════════════
// MAIN STORE SCREEN
// ════════════════════════════════════════════════════════════════════════════

class StoreScreen extends ConsumerStatefulWidget {
  const StoreScreen({super.key});

  @override
  ConsumerState<StoreScreen> createState() => _StoreScreenState();
}

class _StoreScreenState extends ConsumerState<StoreScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ref.listenManual<int>(navIndexProvider, (prev, next) {
      if (prev != null && prev != 3 && next == 3) {
        ref.read(storeTabProvider.notifier).state = 0;
        ref.invalidate(storeItemsProvider);
        ref.invalidate(inventoryProvider);
        ref.invalidate(jewelBalanceProvider);
        ref.invalidate(jewelHistoryProvider);
        ref.invalidate(rewardPoolsProvider);
      }
    });

    final t = ref.watch(currentThemeProvider);
    final tabIdx = ref.watch(storeTabProvider);
    final jewelsAsync = ref.watch(jewelBalanceProvider);
    final profileAsync = ref.watch(profileProvider);
    final maxJewels = profileAsync.maybeWhen(
      data: (p) => p.maxJewels,
      orElse: () => 0,
    );

    return Scaffold(
      backgroundColor: t.bgPrimary,
      body: SafeArea(
        child: Column(
          children: [
            // ── Header ────────────────────────────────────────────────────
            if (jewelsAsync.isLoading)
              StoreHeaderSkeleton(t: t)
            else
              Container(
                padding: EdgeInsets.fromLTRB(
                  (20).w,
                  (16).w,
                  (20).w,
                  0,
                ),
                color: t.bgPrimary,
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all((24).w),
                      decoration: BoxDecoration(
                        color: t.primary,
                        borderRadius: BorderRadius.circular(
                          (24).w,
                        ),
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
                        children: [
                          Row(
                            children: [
                              ExcludeSemantics(
                                child: Icon(
                                  Icons.shopping_cart_rounded,
                                  size: (24).w,
                                  color: t.primaryContent,
                                ),
                              ),
                              SizedBox(width: (10).w),
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  'Store',
                                  style: GoogleFonts.nunito(
                                    color: t.primaryContent,
                                    fontSize: (24).sp,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ).animate().fadeIn(),
                              ),
                            ],
                          ),
                          SizedBox(height: (4).w),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Tukarkan jewels kamu dengan item-item berguna!',
                              style: GoogleFonts.nunito(
                                color: t.primaryContent.withValues(alpha: 0.8),
                                fontSize: (14).sp,
                              ),
                            ).animate().fadeIn(delay: 150.ms),
                          ),
                          SizedBox(height: (14).w),
                          jewelsAsync.when(
                            loading: () => Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: (20).w,
                                vertical: (12).w,
                              ),
                              decoration: BoxDecoration(
                                color: t.primaryContent.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(
                                  (16).w,
                                ),
                                border: Border.all(
                                  color: t.primaryContent.withValues(
                                    alpha: 0.5,
                                  ),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  ExcludeSemantics(
                                    child: Icon(
                                      Icons.diamond,
                                      size: (24).w,
                                      color: t.info,
                                    ),
                                  ),
                                  SizedBox(width: (8).w),
                                  Container(
                                    width: (60).w,
                                    height: (24).w,
                                    decoration: BoxDecoration(
                                      color: t.primaryContent.withValues(
                                        alpha: 0.3,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        (6).w,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            error: (_, __) => Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: (20).w,
                                vertical: (12).w,
                              ),
                              decoration: BoxDecoration(
                                color: t.primaryContent.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(
                                  (16).w,
                                ),
                                border: Border.all(
                                  color: t.primaryContent.withValues(
                                    alpha: 0.5,
                                  ),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  ExcludeSemantics(
                                    child: Icon(
                                      Icons.diamond,
                                      size: (24).w,
                                      color: t.info,
                                    ),
                                  ),
                                  SizedBox(width: (8).w),
                                  Text(
                                    '-',
                                    style: GoogleFonts.nunito(
                                      color: t.primaryContent,
                                      fontWeight: FontWeight.w900,
                                      fontSize: (24).sp,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            data: (j) => Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: (20).w,
                                vertical: (12).w,
                              ),
                              decoration: BoxDecoration(
                                color: t.primaryContent.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(
                                  (16).w,
                                ),
                                border: Border.all(
                                  color: t.primaryContent.withValues(
                                    alpha: 0.5,
                                  ),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  ExcludeSemantics(
                                    child: Icon(
                                      Icons.diamond,
                                      size: (24).w,
                                      color: t.info,
                                    ),
                                  ),
                                  SizedBox(width: (8).w),
                                  Flexible(
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        formatNumber(j.balance),
                                        style: GoogleFonts.nunito(
                                          color: t.primaryContent,
                                          fontWeight: FontWeight.w900,
                                          fontSize: (24).sp,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: (4).w),
                                  if (maxJewels > 0) ...[
                                    Text(
                                      '/ ${formatNumber(maxJewels)}',
                                      style: GoogleFonts.nunito(
                                        color: t.primaryContent.withValues(
                                          alpha: 0.7,
                                        ),
                                        fontWeight: FontWeight.w700,
                                        fontSize: (12).sp,
                                      ),
                                    ),
                                    SizedBox(width: (8).w),
                                  ],
                                  Text(
                                    'JEWELS',
                                    style: GoogleFonts.nunito(
                                      color: t.primaryContent.withValues(
                                        alpha: 0.6,
                                      ),
                                      fontWeight: FontWeight.w800,
                                      fontSize: (12).sp,
                                      letterSpacing: (1.2).w,
                                    ),
                                  ),
                                ],
                              ),
                            ).animate().fadeIn(delay: 100.ms),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: (14).w),

                    // Tabs
                    SizedBox(
                      height: (40).w,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: 3,
                        separatorBuilder: (_, __) =>
                            SizedBox(width: (8).w),
                        itemBuilder: (_, i) {
                          final icons = [
                            Icons.shopping_cart_rounded,
                            Icons.inventory_2_rounded,
                            Icons.history_rounded,
                          ];
                          final labels = ['Shop', 'Inventory', 'Jewel History'];
                          return StoreTabBtn(
                            t: t,
                            icon: icons[i],
                            label: labels[i],
                            idx: i,
                            cur: tabIdx,
                            ref: ref,
                          );
                        },
                      ),
                    ),
                    SizedBox(height: (10).w),
                    Container(
                      height: (2).w,
                      decoration: BoxDecoration(
                        color: t.border.withValues(alpha: 80 / 255),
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
                    ),
                    SizedBox(height: (14).w),
                  ],
                ),
              ),

            // ── Content ────────────────────────────────────────────────────
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  ref.invalidate(storeItemsProvider);
                  ref.invalidate(inventoryProvider);
                  ref.invalidate(jewelBalanceProvider);
                  ref.invalidate(jewelHistoryProvider);
                  ref.invalidate(rewardPoolsProvider);
                  await Future.wait([
                    ref.read(storeItemsProvider.future),
                    ref.read(inventoryProvider.future),
                    ref.read(jewelBalanceProvider.future),
                    ref.read(jewelHistoryProvider.future),
                    ref.read(rewardPoolsProvider.future),
                  ]);
                },
                child: switch (tabIdx) {
                  1 => const StoreInventoryTab(),
                  2 => const StoreHistoryTab(),
                  _ => const StoreShopTab(),
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}