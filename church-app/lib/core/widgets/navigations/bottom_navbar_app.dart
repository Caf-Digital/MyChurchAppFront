import 'package:flutter/material.dart';
import 'package:iconify_design/iconify_design.dart';

class BottomNavbarApp extends StatelessWidget {
  /// 👉 L’index courant vient du parent (Single Source of Truth)
  final int currentIndex;

  /// 👉 Callback quand on change d’onglet
  final ValueChanged<int> onTap;

  const BottomNavbarApp({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      height: 86,
      decoration: BoxDecoration(
        color: scheme.surface,
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTap,
        selectedItemColor: scheme.primary,
        unselectedItemColor: scheme.onSurface,
        showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      items: _items(scheme),
      )
    );
  }

  //Les éléments de la barre de navigation
  List<BottomNavigationBarItem> _items(ColorScheme scheme) {
    return const [
      _NavItem(
        label: 'Home',
        icon: 'material-symbols:home-outline-rounded',
        activeIcon: 'material-symbols:home-rounded',
      ),
      _NavItem(
        label: 'Agenda',
        icon: 'solar:calendar-outline',
        activeIcon: 'solar:calendar-bold',
      ),
      _NavItem(
        label: 'Bible',
        icon: 'bx:bible',
        activeIcon: 'bxs:bible',
      ),
      _NavItem(
        label: 'Dashboard',
        icon: 'material-symbols:dashboard-outline-rounded',
        activeIcon: 'ic:round-dashboard',
      ),
    ].map((item) => item.toBottomItem(scheme)).toList();
  }
}


// Classe privée représentant un élément de la barre de navigation
class _NavItem {
  final String label;
  final String icon;
  final String activeIcon;

  const _NavItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });

  BottomNavigationBarItem toBottomItem(ColorScheme scheme) {
    return BottomNavigationBarItem(
      label: label,
      icon: IconifyIcon(
        icon: icon,
        size: 24,
        color: scheme.onSurface,
      ),
      activeIcon: IconifyIcon(
        icon: activeIcon,
        size: 24,
        color: scheme.primary,
      ),

    );
  }
}