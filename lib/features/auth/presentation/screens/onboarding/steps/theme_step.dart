import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../../shared/themes/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class ThemeStep extends ConsumerStatefulWidget {
  const ThemeStep({super.key});
  @override
  ConsumerState<ThemeStep> createState() => _ThemeStepState();
}

class _ThemeStepState extends ConsumerState<ThemeStep> {
  bool _showLight = true;

  @override
  Widget build(BuildContext context) {
    final t = ref.watch(currentThemeProvider);
    final currentId = ref.watch(themeProvider).themeId;
    final allThemes = bloomThemeList;
    final themes = allThemes.where((x) => x.isLight == _showLight).toList();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: (24).w).copyWith(bottom: (16).w),
      child: Column(
        children: [
          SizedBox(height: (64).w),
          ExcludeSemantics(child: Icon(Icons.palette_rounded, size: (48).w, color: t.primary)),
          SizedBox(height: (12).w),
          Text(
            'Pilih Tema Favorit',
            style: GoogleFonts.nunito(
              fontSize: (22).sp,
              fontWeight: FontWeight.w900,
              color: t.textPrimary,
            ),
          ),
          SizedBox(height: (6).w),
          Text(
            '${allThemes.length} tema tersedia',
            style: GoogleFonts.nunito(
              fontSize: (12).sp,
              color: t.mutedText,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: (16).w),
          _TabBar(
            t: t,
            isLight: _showLight,
            onToggle: (v) {
              setState(() => _showLight = v);
            },
          ),
          SizedBox(height: (16).w),
          Expanded(
            child: GridView.builder(
              physics: const BouncingScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: MediaQuery.of(context).size.shortestSide >= 600 ? 5 : 4,
                mainAxisSpacing: (12).w,
                crossAxisSpacing: (12).w,
                childAspectRatio: MediaQuery.of(context).size.shortestSide >= 600 ? 0.9 : 0.85,
              ),
              itemCount: themes.length,
              itemBuilder: (_, i) {
                final theme = themes[i];
                final selected = theme.id == currentId;
                return _CircleThemePreview(
                  t: t,
                  theme: theme,
                  selected: selected,
                  onTap: () {
                    ref.read(themeProvider.notifier).setTheme(theme.id);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _TabBar extends StatelessWidget {
  final BloomTheme t;
  final bool isLight;
  final ValueChanged<bool> onToggle;
  const _TabBar({
    required this.t,
    required this.isLight,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: t.bgSurface2,
        borderRadius: BorderRadius.circular((12).w),
        border: Border.all(color: t.textPrimary, width: (2).w),
      ),
      child: Row(
        children: [
          Expanded(
            child: _TabButton(
              t: t,
              label: '☀️  Light',
              selected: isLight,
              onTap: () => onToggle(true),
            ),
          ),
          Expanded(
            child: _TabButton(
              t: t,
              label: '🌚  Dark',
              selected: !isLight,
              onTap: () => onToggle(false),
            ),
          ),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final BloomTheme t;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _TabButton({
    required this.t,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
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

class _CircleThemePreview extends StatelessWidget {
  final BloomTheme t;
  final BloomTheme theme;
  final bool selected;
  final VoidCallback onTap;
  const _CircleThemePreview({
    required this.t,
    required this.theme,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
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
              border: selected
                  ? Border.all(
                      color: t.textPrimary.withValues(alpha: 0.7),
                      width: (2).w,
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
