import 'package:church_app/core/widgets/navigations/bottom_navbar_app.dart';
import 'package:church_app/features/agenda/agenda_page.dart';
import 'package:church_app/features/agenda/header/agenda_sf_calendar.dart';
import 'package:church_app/features/bible/bible_page.dart';
import 'package:church_app/features/home/home_page.dart';
import 'package:flutter/material.dart';

class MainShell extends StatefulWidget{
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}



class _MainShellState extends State<MainShell> {
  int _index = 0;

  final List<Widget> _pages = [
    HomePage(),
    AgendaPage(),
    BiblePage(),
    AgendaSfCalendar(dateFocused: DateTime(2026,2,5),),
  ];

  //Foncion poour capturer l'index du tab selectionne
  void _onTabSelected(int index) {
    setState(() => _index = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: _pages,
      ), 
      bottomNavigationBar: BottomNavbarApp(
        currentIndex: _index,
        onTap: _onTabSelected,
      ),
    );
  }
}