import 'package:church_app/core/widgets/inputs/search_field.dart';
import 'package:church_app/core/widgets/navigations/menu_bar_app.dart';
import 'package:church_app/features/home/community/cellule/cellule_screen.dart';
import 'package:church_app/features/home/community/comunity_card.dart';
import 'package:church_app/models/community_model.dart';
import 'package:church_app/models/topbar_item.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:iconify_design/iconify_design.dart';
class CommunityPage extends StatefulWidget {
  const CommunityPage({super.key});

  @override
  State<CommunityPage> createState() => _CommunityPageState();
}

class _CommunityPageState extends State<CommunityPage> {
  final controller = TextEditingController();
  int selectedIndex = 0;

  final List<TopbarItem> items = const [
    TopbarItem(label: "All"),          // index 0
    TopbarItem(label: "Ma cellule"),   // index 1
    TopbarItem(label: "Mes Services"), // index 2
    TopbarItem(label: "Message"),      // index 3
  ];

  // UNE SEULE LISTE
  final List<CommunityModel> _allCommunities = [
    CommunityModel(id: "1",title: "Cellule A", temps: "2 days", category: 1,),
    CommunityModel(id: "2",title: "Cellule B", temps: "2 days", category: 1,),
    CommunityModel(id: "3",title: "Ma cellule", temps: "2 days", category: 1,),
    CommunityModel(id: "4",title: "Service Sono", temps: "2 days", category: 2,),
    CommunityModel(id: "5",title: "Service Accueil", temps: "2 days", category: 2,),
    CommunityModel(id: "6",title: "Message Groupe", temps: "2 days", category: 3,),
  ];

  List<CommunityModel> get filteredList {
    final search = controller.text.toLowerCase();

    return _allCommunities.where((item) {
      // 🔹 Filtre catégorie
      final matchesCategory =
          selectedIndex == 0 || item.category == selectedIndex;

      // 🔹 Filtre recherche
      final matchesSearch =
          item.title.toLowerCase().contains(search);

      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    controller.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, "/chat");
        },
        child: IconifyIcon(icon: "bx:chat", color: theme.onPrimary,),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
        child: Column(
          children: [
            SearchField(
              hint: "Rejoindre une cellule...",
              controller: controller,
            ),

            const Gap(15),

            MenuBarApp(
              items: items,
              onIndexChanged: (index) {
                setState(() => selectedIndex = index);
              },
            ),

            const Gap(20),

            Expanded(
              child: _listCommunity(),
            ),
          ],
        ),
      ),
    );
  }

  ListView _listCommunity() {
    return ListView.builder(
      itemCount: filteredList.length,
      itemBuilder: (context, index) {
        final item = filteredList[index];

        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: ComunityCard(
            title: item.title,
            temps: item.temps,
            category: item.category,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CelluleScreen(
                    community: item,
                  ),
                ),
              );
            }
          ),
        );
      },
    );
  }
}