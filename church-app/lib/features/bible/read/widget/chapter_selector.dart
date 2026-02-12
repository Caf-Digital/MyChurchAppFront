import 'package:church_app/features/bible/read/widget/bible_selector_app.dart';
import 'package:flutter/material.dart';

class ChapterSelector extends StatelessWidget {
  final int selectedChapter;
  final int maxChapters;
  final ValueChanged<int> onChanged;

  const ChapterSelector({
    super.key,
    required this.selectedChapter,
    required this.maxChapters,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final chapters = List.generate(maxChapters, (index) => index + 1);

    return BibleSelectorApp<int>(
      value: selectedChapter.toString(),
      items: chapters,
      itemLabel: (chapter) => chapter.toString(),
      onChanged: onChanged,
      width: 76,
    );
  }
}