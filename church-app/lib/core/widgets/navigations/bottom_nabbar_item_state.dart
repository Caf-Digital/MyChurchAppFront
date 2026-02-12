import 'package:flutter/material.dart';
import 'package:iconify_design/iconify_design.dart';

class BottomNavbarItem 
{
  BottomNavigationBarItem home(String icon, String label,Color color,) 
  {
    return BottomNavigationBarItem(
      icon: IconifyIcon(icon: icon, size: 24, color: color),
      activeIcon: IconifyIcon(icon: icon, color: color),
      label: label,

    );
  }
}