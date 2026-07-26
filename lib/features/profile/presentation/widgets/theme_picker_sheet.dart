import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
void showThemePicker(BuildContext context, WidgetRef ref) {
  final t = ref.read(currentThemeProvider);
  final currentId = t.id;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _ThemePickerSheet(currentThemeId: currentId),
  );
}

class _ThemePickerSheet extends ConsumerStatefulWidget {
  final String currentThemeId;
  const _ThemePickerSheet({required this.currentThemeId});

  @override
  ConsumerState<_ThemePickerSheet> createState() => _ThemePickerSheetState();
}

class _ThemePickerSheetState extends ConsumerState<_ThemePickerSheet> {
  late bool _showLight;

  @override
  void initState() {
    super.initState();
    final current = ref.read(currentThemeProvider);
    _showLight = current.isLight;
  }

  @override
  Widget build(BuildContext context) {
    final t = ref.watch(currentThemeProvider);
    final allThemes = bloomThemeList;
    final themes = allThemes.where((t) => t.isLight == _showLight).toList();

    return DraggableScrollableSheet(
      initialChildSize: 0.55,
      minChildSize: 0.55,
      maxChildSize: 0.85,
      expand: false,
      snap: true,
      snapSizes: const [0.55, 0.85],
      builder: (_, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: t.bgSurface,
            borderRadius: BorderRadius.vertical(top: Radius.circular((24).w)),
            border: Border.all(color: t.textPrimary, width: (2).w),
          ),
          child: Column(
            children: [
              Container(
                height: (48).w,
                alignment: Alignment.center,
                child: Container(
                  width: (48).w,
                  height: (6).w,
                  decoration: BoxDecoration(
                    color: t.mutedText,
                    borderRadius: BorderRadius.circular((3).w),
                    boxShadow: [
                      BoxShadow(
                        color: t.mutedText.withValues(alpha: 0.3),
                        blurRadius: (4).w,
                        offset: Offset(0, (2).w),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: (8).w),
              _TabBar(
                isLight: _showLight,
                onToggle: (v) => setState(() => _showLight = v),
              ),
              SizedBox(height: (12).w),
              Expanded(
                child: GridView.builder(
                  controller: scrollController,
                  padding: EdgeInsets.fromLTRB((16).w, (8).w, (16).w, (24).w),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: MediaQuery.of(context).size.shortestSide >= 600 ? 5 : 4,
                    mainAxisSpacing: (12).w,
                    crossAxisSpacing: (12).w,
                    childAspectRatio: MediaQuery.of(context).size.shortestSide >= 600 ? 0.9 : 0.85,
                  ),
                  itemCount: themes.length,
                  itemBuilder: (_, i) => _CirclePreview(
                    theme: themes[i],
                    isActive: themes[i].id == widget.currentThemeId,
                    onTap: () {
                      ref.read(themeProvider.notifier).setTheme(themes[i].id);
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _TabBar extends ConsumerWidget {
  final bool isLight;
  final ValueChanged<bool> onToggle;

  const _TabBar({required this.isLight, required this.onToggle});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(currentThemeProvider);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: (16).w),
      decoration: BoxDecoration(
        color: t.bgSurface2,
        borderRadius: BorderRadius.circular((12).w),
        border: Border.all(color: t.textPrimary, width: (2).w),
      ),
      child: Row(
        children: [
          Expanded(
            child: _TabButton(
              label: '☀️  Light',
              selected: isLight,
              onTap: () {
                onToggle(true);
              },
            ),
          ),
          Expanded(
            child: _TabButton(
              label: '🌚  Dark',
              selected: !isLight,
              onTap: () {
                onToggle(false);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _TabButton extends ConsumerWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _TabButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(currentThemeProvider);

    return Bounceable(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: (10).w),
        decoration: BoxDecoration(
          color: selected ? t.primary : Colors.transparent,
          borderRadius: BorderRadius.circular((10).w),
          border: selected ? Border.all(color: t.textPrimary, width: (2).w) : null,
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: t.textPrimary,
                    offset: Offset((2).w, (2).w),
                    blurRadius: 0,
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: GoogleFonts.nunito(
            color: selected ? t.primaryContent : t.mutedText,
            fontWeight: FontWeight.w800,
            fontSize: (14).sp,
          ),
        ),
      ),
    );
  }
}

class _CirclePreview extends ConsumerWidget {
  final BloomTheme theme;
  final bool isActive;
  final VoidCallback onTap;

  const _CirclePreview({
    required this.theme,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(currentThemeProvider);

    return Bounceable(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: (56).w,
            height: (56).w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [theme.primary, theme.secondary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              border: isActive
                  ? Border.all(
                      color: t.textPrimary,
                      width: (2.5).w,
                    )
                  : null,
            ),
          ),
          SizedBox(height: (6).w),
          Text(
            theme.name,
            style: GoogleFonts.nunito(
              color: t.mutedText,
              fontSize: (11).sp,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
