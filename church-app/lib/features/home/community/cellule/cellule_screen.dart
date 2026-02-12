import 'package:church_app/core/widgets/navigations/menu_bar_app.dart';
import 'package:church_app/core/widgets/text_item/semibold_title.dart';
import 'package:church_app/features/home/community/cellule/cellule_screen/program_screen.dart';
import 'package:church_app/features/home/community/cellule/cellule_screen/file_screen.dart';
import 'package:church_app/features/home/community/cellule/cellule_screen/study_verse_screen.dart';
import 'package:church_app/models/community_model.dart';
import 'package:church_app/models/topbar_item.dart';
import 'package:flutter/material.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:gap/gap.dart';

class CelluleScreen extends StatefulWidget {
  final CommunityModel community;
  const CelluleScreen({super.key, required this.community});

  @override
  State<CelluleScreen> createState() => _CelluleScreenState();
}

class _CelluleScreenState extends State<CelluleScreen> {
  int selectedIndex = 0;
  List<TopbarItem> items = [TopbarItem(label: "Programme"),TopbarItem(label: "Etude biblique"),TopbarItem(label: "Fichiers")];
  List<Widget> pages = [ProgramScreen(),StudyVerseScreen(),FileScreen()];

  @override
  Widget build(BuildContext context) {
  final ColorScheme theme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: _topBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: _body(),
      ),
      floatingActionButton: _floattingBtn(theme),
    );
  }

  Padding _floattingBtn(ColorScheme theme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 50, right: 20),
      child: FloatingActionButton(
        onPressed: () {
        },
        child: IconifyIcon(icon: "bx:chat", size: 24, color: theme.onPrimary,),
      ),
    );
  }

  Widget _body() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal:  8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 70,
            child: MenuBarApp(items: items, isUnderlineOnSelected: true, onIndexChanged: (index) {setState(() => selectedIndex = index);},)),
          Gap(16),
          Expanded(
            child: IndexedStack(index: selectedIndex, children: pages),
          ),
        ],
      ),
    );
  } 

  AppBar _topBar() {
    return AppBar(
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: SemiboldTitle(title: widget.community.title, size: 16),
      ),
      centerTitle: true,
    );
  }
}