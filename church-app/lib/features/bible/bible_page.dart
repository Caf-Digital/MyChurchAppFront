/* import 'package:church_app/core/widgets/navigations/app_topbar.dart';
import 'package:church_app/core/widgets/navigations/bible_nav/bible_app_topbar.dart';
import 'package:church_app/features/bible/my_plans/reading_plan_screen.dart';
import 'package:church_app/features/bible/notes/notes_screen.dart';
import 'package:church_app/features/bible/quiz/quiz_screen.dart';
import 'package:church_app/features/bible/read/bible_reader_screen.dart';
import 'package:church_app/models/topbar_item.dart';
import 'package:flutter/material.dart';

class BiblePage extends StatelessWidget {
  const BiblePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Widget> _screens = const [
    BibleReaderScreen(),
    ReadingPlansScreen(),
    QuizScreen(),
    NotesScreen(),
  ];
    final List<TopbarItem> _topBarItems = [TopbarItem(label: "Read"),TopbarItem(label: "My plans"),TopbarItem(label: "Quiz"),TopbarItem(label: "Notes"),];
    return Scaffold(
      appBar: BibleAppTopbar(items: _topBarItems),
      body: Container(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Text(
            "TEST",
            style: TextStyle(fontSize: 30),
          ),
        ),
      ),
    );
  }
} */

import 'package:church_app/core/widgets/navigations/bible_nav/bible_app_topbar.dart';
import 'package:church_app/features/bible/my_plans/reading_plan_screen.dart';
import 'package:church_app/features/bible/notes/notes_screen.dart';
import 'package:church_app/features/bible/quiz/quiz_screen.dart';
import 'package:church_app/features/bible/read/bible_reader_screen.dart';
import 'package:church_app/models/topbar_item.dart';
import 'package:flutter/material.dart';


class BiblePage extends StatefulWidget {
  const BiblePage({super.key});

  @override
  State<BiblePage> createState() => _BiblePageState();
}
class _BiblePageState extends State<BiblePage> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> _screens = const [
    BibleReaderScreen(),
    ReadingPlansScreen(),
    QuizScreen(),
    NotesScreen(),
  ];
    final List<TopbarItem> _topBarItems = [TopbarItem(label: "Read"),TopbarItem(label: "My plans"),TopbarItem(label: "Quiz"),TopbarItem(label: "Notes"),];
    return Scaffold(
      body: Column(
        children: [
          // Tab Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10,),
            child: BibleAppTopbar(
              items: _topBarItems,
              onIndexChanged: (index) {
                setState(() => _selectedTab = index);
              },
            ),
          ),

          // Contenu
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal:16),
              child: IndexedStack(
                index: _selectedTab,
                children: _screens,
              ),
            ),
          ),
        ],
      ),
    );
  }
}