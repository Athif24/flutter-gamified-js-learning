import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../../shared/themes/theme_provider.dart';
import '../../../../data/models/course_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CodeBlockItem {
  final String id;
  final String text;
  const CodeBlockItem({required this.id, required this.text});
}

class DragBlocksWidget extends StatefulWidget {
  final List<String> blocks;
  final List<QuizOption> options;
  final BloomTheme t;
  final Function(List<String> orderedIds) onAnswer;

  const DragBlocksWidget({
    super.key,
    required this.blocks,
    required this.options,
    required this.t,
    required this.onAnswer,
  });

  @override
  State<DragBlocksWidget> createState() => DragBlocksWidgetState();
}

class DragBlocksWidgetState extends State<DragBlocksWidget> {
  late List<CodeBlockItem> _orderedBlocks;

  @override
  void initState() {
    super.initState();
    _initBlocks();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onAnswer([]);
    });
  }

  void _initBlocks() {
    if (widget.blocks.isNotEmpty) {
      _orderedBlocks =
          widget.blocks
              .asMap()
              .entries
              .map((e) => CodeBlockItem(id: 'block_${e.key}', text: e.value))
              .toList()
            ..shuffle();
    } else {
      _orderedBlocks =
          widget.options
              .map((o) => CodeBlockItem(id: o.id, text: o.text))
              .toList()
            ..shuffle();
    }
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: (8).w,
              vertical: (4).w,
            ),
            decoration: BoxDecoration(
              color: widget.t.info.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular((6).w),
            ),
            child: Text(
              'JAVASCRIPT',
              style: GoogleFonts.firaCode(
                color: widget.t.info,
                fontSize: (10).sp,
                fontWeight: FontWeight.w800,
                letterSpacing: (1.2).w,
              ),
            ),
          ),
        ],
      ),
      SizedBox(height: (12).w),
      ReorderableListView.builder(
        buildDefaultDragHandles: false,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: _orderedBlocks.length,
        onReorder: (oldIndex, newIndex) {
          setState(() {
            if (newIndex > oldIndex) newIndex--;
            final item = _orderedBlocks.removeAt(oldIndex);
            _orderedBlocks.insert(newIndex, item);
          });
          widget.onAnswer(_orderedBlocks.map((b) => b.id).toList());
        },
        itemBuilder: (_, i) {
          final block = _orderedBlocks[i];
          return Container(
            key: ValueKey(block.id),
            margin: EdgeInsets.only(bottom: (8).w),
            decoration: BoxDecoration(
              color: widget.t.bgSurface2,
              borderRadius: BorderRadius.circular((14).w),
              border: Border.all(color: widget.t.info.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                ReorderableDragStartListener(
                  index: i,
                  child: Container(
                    width: (56).w,
                    height: (50).w,
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.drag_handle_rounded,
                      color: widget.t.mutedText.withValues(alpha: 0.3),
                      size: (28).w,
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      (4).w,
                      (12).w,
                      (12).w,
                      (12).w,
                    ),
                    child: Text(
                      block.text,
                      style: GoogleFonts.firaCode(
                        color: widget.t.info,
                        fontSize: (12).sp,
                        height: 1.6,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}