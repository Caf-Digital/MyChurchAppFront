import 'package:flutter/material.dart';

class AuthAppTopbar extends StatelessWidget implements PreferredSizeWidget{
  final Widget? leading;


  const AuthAppTopbar({super.key, this.leading});

  @override
  Widget build(BuildContext context) {

    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return AppBar(
      automaticallyImplyLeading: true,
      leading: leading,
      backgroundColor: scheme.surface,
      foregroundColor: scheme.onSurface,
      elevation: 0,
      centerTitle: true,
      toolbarHeight: preferredSize.height,
      title: Image.asset(
        isDark
            ? 'assets/images/login/top_bar_logo_dark.png'
            : 'assets/images/login/top_bar_logo_light.png',
        height: 36,
        fit: BoxFit.contain,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}