import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';
import '../themes/theme_provider.dart';
import 'offline_banner.dart';
import 'tutorial_tooltip_card.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../core/providers/connectivity_provider.dart';
import '../../features/courses/presentation/providers/course_provider.dart';
import '../../features/courses/presentation/screens/course_list_screen.dart';
import '../../features/achievement/presentation/screens/achievement_screen.dart';
import '../../features/leaderboard/presentation/providers/leaderboard_provider.dart';
import '../../features/leaderboard/presentation/screens/leaderboard_screen.dart';
import '../../features/store/presentation/providers/store_provider.dart';
import '../../features/store/presentation/screens/store_screen.dart';
import '../../features/profile/presentation/providers/profile_provider.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../providers/fetch_state_providers.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

final navIndexProvider = StateProvider<int>((_) => 0);

class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key});
  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  static const _navCount = 5;
  bool _tutorialShown = false;
  final _bottomNavKey = GlobalKey();

  static const _titles = [
    'Halaman Utama — Courses',
    'Achievement',
    'Leaderboard',
    'Store',
    'Profile',
  ];

  static const _descriptions = [
    'Jelajahi kursus JavaScript yang tersedia. Pilih kursus dan mulai perjalanan belajarmu!',
    'Pantau XP, streak, dan badge prestasimu. Semakin rajin belajar, semakin banyak pencapaianmu!',
    'Lihat peringkat dan bersaing dengan developer lain. Bisa jadi kamu yang teratas!',
    'Tukarkan jewel dengan item keren dari store. Lengkapi koleksimu dan tampil beda!',
    'Atur profil, avatar, dan pengaturan akun di sini. Pastikan data selalu terbarui!',
  ];

  @override
  void initState() {
    super.initState();
    _checkAndShowTutorial();
  }

  void _checkAndShowTutorial() {
    final auth = ref.read(authProvider);
    if (!auth.isLoggedIn || auth.user == null) return;
    if (!auth.wizardCompleted || auth.user!.onboardingCompleted) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _tutorialShown) return;
      _showTutorial();
    });
  }

  void _showTutorial() {
    _tutorialShown = true;
    final t = ref.read(currentThemeProvider);

    final renderBox = _bottomNavKey.currentContext?.findRenderObject() as RenderBox?;
    final navPos = renderBox?.localToGlobal(Offset.zero) ?? Offset.zero;
    final navSize = renderBox?.size ?? Size.zero;
    final tabWidth = _navCount > 0 ? navSize.width / _navCount : 0.0;

    late TutorialCoachMark tutorial;

    final targets = List<TargetFocus>.generate(_navCount, (i) {
      return TargetFocus(
        identify: 'nav_$i',
        targetPosition: TargetPosition(
          Size(tabWidth, navSize.height),
          Offset(navPos.dx + i * tabWidth, navPos.dy),
        ),
        shape: ShapeLightFocus.RRect,
        radius: 12.w,
        contents: [
          TargetContent(
            align: ContentAlign.top,
            child: TutorialTooltipCard(
              t: t,
              step: i,
              total: _navCount,
              title: _titles[i],
              description: _descriptions[i],
              isLast: i == _navCount - 1,
              onNext: () {
                ref.read(navIndexProvider.notifier).state = i + 1;
                tutorial.next();
              },
              onFinish: () {
                ref
                    .read(authProvider.notifier)
                    .completeOnboarding()
                    .catchError(
                      (e) =>
                          debugPrint('[MainScreen] completeOnboarding error: $e'),
                    );
                ref.read(navIndexProvider.notifier).state = 0;
                tutorial.finish();
              },
            ),
          ),
        ],
      );
    });

    tutorial = TutorialCoachMark(
      targets: targets,
      colorShadow: Colors.black,
      opacityShadow: 0.6,
      useSafeArea: true,
      hideSkip: true,
      paddingFocus: 12.w,
    );

    tutorial.show(context: context);
  }

  late final List<Widget> _screens = [
    CourseListScreen(),
    AchievementScreen(),
    LeaderboardScreen(),
    StoreScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    ref.listen(authProvider, (prev, next) {
      if (prev?.user?.onboardingCompleted != next.user?.onboardingCompleted ||
          prev?.wizardCompleted != next.wizardCompleted) {
        _checkAndShowTutorial();
      }
    });

    ref.listen(connectivityProvider, (prev, next) {
      final wasOffline = prev?.valueOrNull == false;
      final nowOnline = next.valueOrNull == true;
      if (wasOffline && nowOnline) {
        ref.invalidate(coursesProvider);
        ref.invalidate(achievementFetchProvider);
        ref.invalidate(leaderboardProvider);
        ref.invalidate(storeItemsProvider);
        ref.invalidate(jewelBalanceProvider);
        ref.invalidate(inventoryProvider);
        ref.invalidate(profileProvider);
      }
    });

    final t = ref.watch(currentThemeProvider);
    final index = ref.watch(navIndexProvider);

    return Scaffold(
      backgroundColor: t.bgPrimary,
      body: Column(
        children: [
          const OfflineBanner(),
          Expanded(
            child: IndexedStack(index: index, children: _screens),
          ),
        ],
      ),
      bottomNavigationBar: _BottomNav(current: index, t: t, bottomNavKey: _bottomNavKey),
    );
  }
}

class _BottomNav extends ConsumerWidget {
  final int current;
  final BloomTheme t;
  final GlobalKey bottomNavKey;
  const _BottomNav({
    required this.current,
    required this.t,
    required this.bottomNavKey,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = [
      (Icons.menu_book_rounded, Icons.menu_book_outlined, 'Courses'),
      (Icons.emoji_events_rounded, Icons.emoji_events_outlined, 'Achievement'),
      (Icons.leaderboard_rounded, Icons.leaderboard_outlined, 'Leaderboard'),
      (Icons.storefront_rounded, Icons.storefront_outlined, 'Store'),
      (Icons.person_rounded, Icons.person_outline_rounded, 'Profile'),
    ];

    return Container(
      key: bottomNavKey,
      decoration: BoxDecoration(
        color: t.bgSurface,
        border: Border(top: BorderSide(color: t.border)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: (16).w,
            offset: Offset(0, (-2).w),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: (64).w,
          child: Row(
            children: items.asMap().entries.map((e) {
              final i = e.key;
              final sel = i == current;
              final (activeI, inactiveI, label) = e.value;

              return Expanded(
                child: Semantics(
                  button: true,
                  container: true,
                  child: Bounceable(
                    onTap: () {
                      ref.read(navIndexProvider.notifier).state = i;
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: EdgeInsets.symmetric(
                            horizontal: (12).w,
                            vertical: (4).w,
                          ),
                          decoration: BoxDecoration(
                            color: sel
                                ? t.accent.withValues(alpha: 0.15)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(
                              (50).w,
                            ),
                          ),
                          child: ExcludeSemantics(
                            child: Icon(
                              sel ? activeI : inactiveI,
                              size: (22).w,
                              color: sel ? t.accent : t.mutedText,
                            ),
                          ),
                        ),
                        SizedBox(height: (2).w),
                        Text(
                          label,
                          style: GoogleFonts.nunito(
                            fontSize: (9).sp,
                            fontWeight: FontWeight.w700,
                            color: sel ? t.accent : t.mutedText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
