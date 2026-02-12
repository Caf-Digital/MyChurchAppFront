import 'package:church_app/features/bible/read/widget/bible_selector_app.dart';
import 'package:flutter/material.dart';

class VersionSelector extends StatelessWidget {
  final String selectedVersion;
  final List<String> versions;
  final ValueChanged<String> onChanged;

  const VersionSelector({
    super.key,
    required this.selectedVersion,
    required this.versions,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return BibleSelectorApp<String>(
      value: selectedVersion,
      items: versions,
      itemLabel: (version) => version,
      onChanged: onChanged,
      width: 112,
    );
  }
}