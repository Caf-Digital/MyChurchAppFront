import 'package:church_app/features/bible/read/widget/bible_selector_app.dart';
import 'package:flutter/material.dart';

class BookSelector extends StatelessWidget {
  final String selectedBook;
  final List<String> books;
  final ValueChanged<String> onChanged;

  const BookSelector({
    super.key,
    required this.selectedBook,
    required this.books,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return BibleSelectorApp<String>(
      value: selectedBook,
      items: books,
      itemLabel: (book) => book,
      onChanged: onChanged,
      width: 180,
    );
  }
}