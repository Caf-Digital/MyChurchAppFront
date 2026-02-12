import 'package:church_app/core/widgets/text_item/semi_light_text.dart';
import 'package:church_app/models/topbar_item.dart';
import 'package:flutter/material.dart';

class MenuBarApp extends StatefulWidget implements PreferredSizeWidget {
  final List<TopbarItem> items;
  final ValueChanged<int>? onIndexChanged;
  final bool isUnderlineOnSelected;

  const MenuBarApp({
    super.key,
    required this.items,
    this.onIndexChanged, this.isUnderlineOnSelected = false,
  });

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  State<MenuBarApp> createState() => _MenuBarAppState();
}

class _MenuBarAppState extends State<MenuBarApp> {
  int selectedIndex = 0;

  @override

  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurface;
    return Material(
      color: Colors.transparent,
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 30,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(widget.items.length, (index) {
              return GestureDetector(
                onTap: () {
                  setState(() => selectedIndex = index);
                  widget.onIndexChanged?.call(index);
                },
                child: SemiLightText(
                  text:  widget.items[index].label, size: 16,
                  color: selectedIndex == index
                      ? color
                      : color.withValues(alpha: 0.5),
                  underline: selectedIndex == index && widget.isUnderlineOnSelected
                      ? true
                      : false,
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
