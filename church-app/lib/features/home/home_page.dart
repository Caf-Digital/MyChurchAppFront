import 'package:church_app/core/widgets/navigations/home_nav/home_app_topbar.dart';
import 'package:church_app/core/widgets/navigations/home_nav/home_end_drawer.dart';
import 'package:church_app/features/home/community/community_page.dart';
import 'package:church_app/features/home/today/acceuil_page.dart';
import 'package:church_app/models/topbar_item.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> 
{
  late final PageController _pageController;
  final List<Widget> _homePages = [ AcceuilPage(userName: "Erica",), CommunityPage() ];
  final List<TopbarItem> _topBarItems = [TopbarItem(label: "Aujourd'hui"),TopbarItem(label: "Community"),];
  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {FocusScope.of(context).unfocus();},
      child: Scaffold(
        endDrawer: HomeEndDrawer(),
        appBar: HomeAppTopbar(
          items: _topBarItems, 
          onIndexChanged: _changePage,
          notificationCount: 2,
        ),
        body: PageView(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(), // empêche swipe
          children: _homePages,
        ),
      ),
    );
  }
  void _changePage(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }
}