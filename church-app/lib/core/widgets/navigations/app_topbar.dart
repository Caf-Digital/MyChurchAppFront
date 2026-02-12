import 'package:church_app/core/widgets/text_item/semibold_title.dart';
import 'package:flutter/material.dart';

class AppTopbar extends StatelessWidget implements PreferredSizeWidget{
  final String title;
  const AppTopbar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: AppBar(
        surfaceTintColor: Colors.transparent,
        title: SemiboldTitle(title: title, size : 16),
        centerTitle: true,
        elevation: 0,
      ),
    );
  }
  
  @override
  Size get preferredSize => const Size.fromHeight(60);
}