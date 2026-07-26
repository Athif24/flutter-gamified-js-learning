import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../shared/themes/theme_provider.dart';
import '../../../../core/constants/app_strings.dart';
import 'iframe_widget.dart';
import 'video_node_widget.dart';
import 'youtube_player_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProseMirrorRenderer extends StatelessWidget {
  final String content;
  final BloomTheme t;
  const ProseMirrorRenderer({super.key, required this.content, required this.t});

  @override
  Widget build(BuildContext context) {
    Map<String, dynamic> doc;
    try {
      doc = jsonDecode(content) as Map<String, dynamic>;
    } catch (e) {
      if (!kReleaseMode) debugPrint('[ProseMirrorRenderer] jsonDecode failed: $e');
      return Text(content, style: GoogleFonts.nunito(
          color: t.textPrimary, fontSize: (14).sp, height: 1.7));
    }
    final nodes = doc['content'] as List? ?? [];
    final children = <Widget>[];
    for (final n in nodes) {
      try {
        if (n is Map<String, dynamic>) {
          children.add(_buildNode(n, context));
        }
      } catch (e) {
        if (!kReleaseMode) debugPrint('[ProseMirrorRenderer] _buildNode error: $e');
      }
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );
  }

  Widget _buildNode(Map<String, dynamic> node, BuildContext context) {
    final type = node['type'] as String? ?? '';
    final content = node['content'] as List? ?? [];
    final attrs = node['attrs'] as Map<String, dynamic>? ?? {};

    switch (type) {
      case 'heading':
        final level = (attrs['level'] ?? 1) as int;
        final size = switch (level) { 1 => (20).sp, 2 => (17).sp, _ => (15).sp };
        return Padding(
          padding: EdgeInsets.only(top: (20).w, bottom: (8).w),
          child: Text(_extractText(content),
              style: GoogleFonts.nunito(
                  color: t.textPrimary, fontSize: size,
                  fontWeight: FontWeight.w800)),
        );

      case 'paragraph':
        if (content.isEmpty) return SizedBox(height: (8).w);
        return Padding(
          padding: EdgeInsets.only(bottom: (10).w),
          child: _buildRichText(content, context),
        );

      case 'bulletList':
        return Padding(
          padding: EdgeInsets.only(bottom: (10).w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: content.map<Widget>((item) {
              final ic = (item as Map)['content'] as List? ?? [];
              if (ic.isEmpty) return const SizedBox.shrink();
              final itemChildren = <Widget>[];
              for (var i = 0; i < ic.length; i++) {
                final child = ic[i] as Map<String, dynamic>;
                if (i == 0) {
                  itemChildren.add(
                    Padding(
                      padding: EdgeInsets.only(bottom: (4).w),
                      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Container(
                          margin: EdgeInsets.only(top: (7).w, right: (10).w),
                          width: (6).w, height: (6).w,
                          decoration: BoxDecoration(
                              color: t.primary, shape: BoxShape.circle),
                        ),
                        Expanded(
                          child: child['type'] == 'paragraph'
                              ? _buildRichText(child['content'] as List? ?? [], context)
                              : _buildNode(child, context),
                        ),
                      ]),
                    ),
                  );
                } else {
                  itemChildren.add(
                    Padding(
                      padding: EdgeInsets.only(left: (16).w, bottom: (4).w),
                      child: _buildNode(child, context),
                    ),
                  );
                }
              }
              return Column(crossAxisAlignment: CrossAxisAlignment.start, children: itemChildren);
            }).toList(),
          ),
        );

      case 'orderedList':
        return Padding(
          padding: EdgeInsets.only(bottom: (10).w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: content.asMap().entries.map<Widget>((e) {
              final ic = (e.value as Map)['content'] as List? ?? [];
              if (ic.isEmpty) return const SizedBox.shrink();
              final itemChildren = <Widget>[];
              for (var i = 0; i < ic.length; i++) {
                final child = ic[i] as Map<String, dynamic>;
                if (i == 0) {
                  itemChildren.add(
                    Padding(
                      padding: EdgeInsets.only(bottom: (4).w),
                      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Container(
                          margin: EdgeInsets.only(top: (2).w, right: (10).w),
                          width: (22).w, height: (22).w,
                          decoration: BoxDecoration(
                              color: t.primary.withValues(alpha: 0.15),
                              shape: BoxShape.circle),
                          child: Center(child: Text('${e.key + 1}',
                              style: GoogleFonts.nunito(
                                  color: t.primary, fontSize: (11).sp,
                                  fontWeight: FontWeight.w800))),
                        ),
                        Expanded(
                          child: child['type'] == 'paragraph'
                              ? _buildRichText(child['content'] as List? ?? [], context)
                              : _buildNode(child, context),
                        ),
                      ]),
                    ),
                  );
                } else {
                  itemChildren.add(
                    Padding(
                      padding: EdgeInsets.only(left: (26).w, bottom: (4).w),
                      child: _buildNode(child, context),
                    ),
                  );
                }
              }
              return Column(crossAxisAlignment: CrossAxisAlignment.start, children: itemChildren);
            }).toList(),
          ),
        );

      case 'taskList':
        return Padding(
          padding: EdgeInsets.only(bottom: (10).w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: content.map<Widget>((item) {
              final iAttrs = (item as Map)['attrs'] as Map? ?? {};
              final checked = iAttrs['checked'] as bool? ?? false;
              final ic = item['content'] as List? ?? [];
              if (ic.isEmpty) return const SizedBox.shrink();
              final itemChildren = <Widget>[];
              for (var i = 0; i < ic.length; i++) {
                final child = ic[i] as Map<String, dynamic>;
                if (i == 0) {
                  itemChildren.add(
                    Padding(
                      padding: EdgeInsets.only(bottom: (4).w),
                      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Padding(
                          padding: EdgeInsets.only(top: (2).w, right: (10).w),
                          child: Icon(
                            checked
                                ? Icons.check_box_rounded
                                : Icons.check_box_outline_blank_rounded,
                            color: checked ? t.primary : t.mutedText,
                            size: (22).w,
                          ),
                        ),
                        Expanded(
                          child: child['type'] == 'paragraph'
                              ? _buildRichText(child['content'] as List? ?? [], context)
                              : _buildNode(child, context),
                        ),
                      ]),
                    ),
                  );
                } else {
                  itemChildren.add(
                    Padding(
                      padding: EdgeInsets.only(left: (32).w, bottom: (4).w),
                      child: _buildNode(child, context),
                    ),
                  );
                }
              }
              return Column(crossAxisAlignment: CrossAxisAlignment.start, children: itemChildren);
            }).toList(),
          ),
        );

      case 'codeBlock':
        final code = attrs['code'] as String? ?? _extractText(content);
        final lang = attrs['language'] as String? ?? 'js';
        return CodeBlock(code: code.trim(), language: lang, t: t);

      case 'horizontalRule':
        return Padding(
          padding: EdgeInsets.symmetric(vertical: (16).w),
          child: Divider(color: t.border, thickness: (1).w),
        );

      case 'blockquote':
        return Container(
          margin: EdgeInsets.only(bottom: (12).w),
          padding: EdgeInsets.fromLTRB((14).w, (10).w, (14).w, (10).w),
          decoration: BoxDecoration(
            color: t.primary.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular((8).w),
            border: Border(left: BorderSide(color: t.primary, width: (3).w)),
          ),
          child: RichText(
            text: TextSpan(
              style: GoogleFonts.nunito(
                  color: t.mutedText, fontSize: (14).sp,
                  fontStyle: FontStyle.italic, height: 1.6),
              children: content.isNotEmpty
                  ? _buildSpans((content[0] as Map)['content'] as List? ?? [], context)
                  : [],
            ),
          ),
        );

      case 'image':
        final src = attrs['src'] as String? ?? '';
        final alt = attrs['alt'] as String? ?? '';
        if (src.isEmpty) return const SizedBox.shrink();
        return Padding(
          padding: EdgeInsets.symmetric(vertical: (10).w),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
            ClipRRect(
              borderRadius: BorderRadius.circular((12).w),
              child: CachedNetworkImage(
                imageUrl: src,
                fit: BoxFit.contain,
                width: double.infinity,
                placeholder: (_, __) => Container(
                    height: (200).w,
                    decoration: BoxDecoration(
                      color: t.bgSurface2,
                      borderRadius: BorderRadius.circular((12).w),
                    ),
                    child: Center(
                        child: CircularProgressIndicator(
                            color: t.primary))),
                errorWidget: (_, __, ___) => Container(
                  height: (150).w,
                  decoration: BoxDecoration(
                    color: t.bgSurface2,
                    borderRadius: BorderRadius.circular((12).w),
                  ),
                  child: Center(child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.broken_image_rounded,
                          color: t.mutedText, size: (32).w),
                      SizedBox(height: (6).w),
                      Text(AppStrings.errLoadImage,
                          style: GoogleFonts.nunito(
                              color: t.mutedText, fontSize: (12).sp)),
                    ],
                  )),
                ),
              ),
            ),
            if (alt.isNotEmpty)
              Padding(
                padding: EdgeInsets.only(top: (6).w),
                child: Text(alt, style: GoogleFonts.nunito(
                    color: t.mutedText, fontSize: (12).sp,
                    fontStyle: FontStyle.italic)),
              ),
          ]),
        );

      case 'iframe':
        final src = attrs['src'] as String? ?? '';
        if (src.isEmpty) return const SizedBox.shrink();
        final isYoutube = src.contains('youtube.com') || src.contains('youtu.be');
        return Padding(
          padding: EdgeInsets.symmetric(vertical: (10).w),
          child: ClipRRect(
            borderRadius: BorderRadius.circular((12).w),
            child: isYoutube
                ? YoutubePlayerWidget(src: src, t: t,
                    title: attrs['title'] as String?)
                : SizedBox(
                    height: (attrs['height'] as num?)?.toDouble() ?? (200).w,
                    child: IframeWidget(src: src, t: t),
                  ),
          ),
        );

      case 'video':
        final src = attrs['src'] as String? ?? '';
        if (src.isEmpty) return const SizedBox.shrink();
        final isYoutube = src.contains('youtube.com') || src.contains('youtu.be');
        return Padding(
          padding: EdgeInsets.symmetric(vertical: (10).w),
          child: ClipRRect(
            borderRadius: BorderRadius.circular((12).w),
            child: isYoutube
                ? YoutubePlayerWidget(src: src, t: t,
                    title: attrs['title'] as String?)
                : VideoNodeWidget(src: src, t: t),
          ),
        );

      case 'table':
        final rows = content.map<TableRow>((row) {
          final cells = (row as Map)['content'] as List? ?? [];
          return TableRow(
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: t.border, width: (1).w)),
            ),
            children: cells.map((cell) {
              final cellContent = (cell as Map)['content'] as List? ?? [];
              return Padding(
                padding: EdgeInsets.all((10).w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: cellContent.map((child) {
                    if (child is Map<String, dynamic> && child['type'] == 'paragraph') {
                      return _buildRichText(child['content'] as List? ?? [], context);
                    }
                    if (child is Map<String, dynamic>) {
                      return _buildNode(child, context);
                    }
                    return const SizedBox.shrink();
                  }).toList(),
                ),
              );
            }).toList(),
          );
        }).toList();

        if (rows.isEmpty) return const SizedBox.shrink();

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Container(
            margin: EdgeInsets.symmetric(vertical: (10).w),
            decoration: BoxDecoration(
              border: Border.all(color: t.border),
              borderRadius: BorderRadius.circular((8).w),
            ),
            child: Table(
              border: TableBorder(
                horizontalInside: BorderSide(color: t.border, width: (1).w),
                verticalInside: BorderSide(color: t.border, width: (1).w),
              ),
              defaultColumnWidth: const IntrinsicColumnWidth(),
              children: rows,
            ),
          ),
        );

      case 'callout':
        final calloutType = attrs['type'] as String? ?? 'info';
        final Color calloutColor = switch (calloutType) {
          'warning' => const Color(0xFFFFA726),
          'error'   => const Color(0xFFEF5350),
          'success' => const Color(0xFF66BB6A),
          _         => t.primary,
        };
        return Container(
          margin: EdgeInsets.only(bottom: (12).w),
          padding: EdgeInsets.all((14).w),
          decoration: BoxDecoration(
            color: calloutColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular((10).w),
            border: Border(left: BorderSide(color: calloutColor, width: (4).w)),
          ),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
            Icon(
              switch (calloutType) {
                'warning' => Icons.warning_amber_rounded,
                'error'   => Icons.error_rounded,
                'success' => Icons.check_circle_rounded,
                _         => Icons.info_rounded,
              },
              color: calloutColor, size: (20).w,
            ),
            SizedBox(width: (10).w),
            Expanded(child: _buildRichText(content, context)),
          ]),
        );

      default:
        return const SizedBox.shrink();
    }
  }

  List<InlineSpan> _buildSpans(List content, BuildContext context) {
    final spans = <InlineSpan>[];
    for (final inline in content) {
      final node = inline as Map<String, dynamic>;
      final itype = node['type'] as String? ?? '';
      if (itype == 'hardBreak') {
        spans.add(const TextSpan(text: '\n'));
        continue;
      }

      final text = node['text'] as String? ?? '';
      final marks = node['marks'] as List? ?? [];
      bool bold = false, italic = false, isCode = false, strike = false, underline = false;
      String? linkHref;

      for (final m in marks) {
        final mt = (m as Map)['type'] as String? ?? '';
        if (mt == 'bold') bold = true;
        if (mt == 'italic') italic = true;
        if (mt == 'code') isCode = true;
        if (mt == 'strike') strike = true;
        if (mt == 'underline') underline = true;
        if (mt == 'link') {
          linkHref = m['attrs']?['href'] as String?;
        }
      }

      if (isCode) {
        spans.add(WidgetSpan(
          baseline: TextBaseline.alphabetic,
          alignment: PlaceholderAlignment.baseline,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: (6).w, vertical: (1).w),
            decoration: BoxDecoration(
              color: t.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular((4).w),
              border: Border.all(color: t.primary.withValues(alpha: 0.2)),
            ),
            child: Text(text, style: GoogleFonts.firaCode(
                color: t.textPrimary, fontSize: (12).sp)),
          ),
        ));
      } else {
        final style = GoogleFonts.nunito(
          color: linkHref != null ? Colors.blue : t.textPrimary,
          fontSize: (14).sp,
          height: 1.7,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
          fontStyle: italic ? FontStyle.italic : FontStyle.normal,
          decoration: strike
              ? TextDecoration.lineThrough
              : underline
                  ? TextDecoration.underline
                  : linkHref != null
                      ? TextDecoration.underline
                      : null,
        );

        if (linkHref != null) {
          spans.add(WidgetSpan(
            baseline: TextBaseline.alphabetic,
            alignment: PlaceholderAlignment.baseline,
            child: Semantics(
              link: true,
              label: 'Buka tautan $linkHref',
              child: GestureDetector(
                onTap: () => launchUrl(Uri.parse(linkHref!)),
                child: Text(text, style: style),
              ),
            ),
          ));
        } else {
          spans.add(TextSpan(text: text, style: style));
        }
      }
    }
    return spans;
  }

  Widget _buildRichText(List content, BuildContext context) =>
      RichText(text: TextSpan(children: _buildSpans(content, context)));

  String _extractText(List nodes) {
    final buf = StringBuffer();
    for (final n in nodes) {
      if (n is! Map<String, dynamic>) continue;
      if (n['type'] == 'text') buf.write(n['text'] ?? '');
      if (n['type'] == 'hardBreak') buf.write('\n');
      final sub = n['content'] as List?;
      if (sub != null) buf.write(_extractText(sub));
    }
    return buf.toString();
  }

  static List<TextSpan> _highlightSyntax(String code, {double fontSize = 13}) {
    const keywords = {
      'const', 'let', 'var', 'function', 'return', 'if', 'else',
      'for', 'while', 'do', 'switch', 'case', 'break', 'continue',
      'class', 'extends', 'import', 'export', 'default', 'from',
      'new', 'this', 'super', 'delete', 'typeof', 'instanceof',
      'void', 'try', 'catch', 'finally', 'throw', 'async', 'await',
      'true', 'false', 'null', 'undefined', 'NaN', 'in', 'of',
      'console', 'document', 'window', 'Array', 'Object', 'String',
      'Number', 'Boolean', 'Promise', 'Map', 'Set',
    };

    final spans = <TextSpan>[];
    final pattern = RegExp(
      r"""("(?:[^"\\]|\\.)*"|'(?:[^'\\]|\\.)*'|`(?:[^`\\]|\\.)*`|"""
      r"""//[^\n]*|/\*[\s\S]*?\*/|"""
      r"""\b\d+\.?\d*\b|"""
      r"""\b[a-zA-Z_$][\w$]*\b|"""
      r"""[+\-*/%=!<>&||^~?:;,.(){}\[\]])""",
    );

    int lastEnd = 0;
    for (final match in pattern.allMatches(code)) {
      if (match.start > lastEnd) {
        spans.add(TextSpan(text: code.substring(lastEnd, match.start)));
      }

      final raw = match.group(1) ?? '';
      final trimmed = raw.trim();

      Color color;
      if (raw.startsWith('"') || raw.startsWith("'") || raw.startsWith('`')) {
        color = const Color(0xFFA5D6FF);
      } else if (raw.startsWith('//') || raw.startsWith('/*')) {
        color = const Color(0xFF8B949E);
      } else if (keywords.contains(trimmed)) {
        color = const Color(0xFFFF7B72);
      } else if (RegExp(r'^\d+\.?\d*$').hasMatch(trimmed)) {
        color = const Color(0xFF79C0FF);
      } else if (RegExp(r'^[(){}\[\];,.]$').hasMatch(trimmed)) {
        color = const Color(0xFFE6EDF3);
      } else if (RegExp(r'^[+\-*/%=!<>&|^~?:]+$').hasMatch(trimmed)) {
        color = const Color(0xFF79C0FF);
      } else {
        color = const Color(0xFF4ECDC4);
      }

      spans.add(TextSpan(
        text: raw,
        style: TextStyle(color: color, fontSize: fontSize),
      ));

      lastEnd = match.end;
    }

    if (lastEnd < code.length) {
      spans.add(TextSpan(text: code.substring(lastEnd)));
    }

    return spans;
  }
}

// ── Code Block ────────────────────────────────────────────────────────────────

class CodeBlock extends StatelessWidget {
  final String code, language;
  final BloomTheme t;
  const CodeBlock({super.key, required this.code, required this.language, required this.t});

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    margin: EdgeInsets.symmetric(vertical: (10).w),
    decoration: BoxDecoration(
      color: const Color(0xFF1A1D23),
      borderRadius: BorderRadius.circular((14).w),
      border: Border.all(color: t.primary.withValues(alpha: 0.2)),
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(
        padding: EdgeInsets.fromLTRB((14).w, (10).w, (14).w, (6).w),
        child: Row(children: [
          _Dot(t.error), SizedBox(width: (5).w),
          _Dot(t.primary), SizedBox(width: (5).w),
          _Dot(t.success),
          const Spacer(),
          Text(language.toUpperCase(), style: GoogleFonts.firaCode(
              color: Colors.white30, fontSize: (10).sp)),
        ]),
      ),
      Divider(color: Colors.white12, height: (1).w),
      Padding(
        padding: EdgeInsets.all((14).w),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SelectableText.rich(
            TextSpan(
              style: GoogleFonts.firaCode(fontSize: (13).sp, height: 1.6),
              children: ProseMirrorRenderer._highlightSyntax(code, fontSize: (13).sp),
            ),
          ),
        ),
      ),
    ]),
  );
}

// ── Dot Helper ────────────────────────────────────────────────────────────────

class _Dot extends StatelessWidget {
  final Color color;
  const _Dot(this.color);
  @override
  Widget build(BuildContext context) => Container(
      width: (10).w, height: (10).w,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle));
}
