import 'package:church_app/core/widgets/text_item/semibold_title.dart';
import 'package:flutter/material.dart';
import 'package:iconify_design/iconify_design.dart';

class HomeEndDrawer extends StatelessWidget {
  const HomeEndDrawer({super.key});

  @override
  Widget build(BuildContext context) {
      return Drawer(
          shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.zero, // ⬅️ carré (voir point 3)
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               _buildHeader(context),
              const Divider(),

              _drawerItem("Profil",context, "mdi:account-circle-outline"),
              _drawerItem("Paramètres",context, "mdi:cog-outline"),
              _drawerItem("Favoris",context, "mdi:heart-outline"),
              _drawerItem("Historique",context, "mdi:history"),
              _drawerItem("Aide",context, "mdi:help-circle-outline"),

              const Spacer(),

              const Divider(),

              _drawerItem(
                "Déconnexion",context,"mdi:logout",isDanger: true,
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      );
    }

  Widget _drawerItem(String title, BuildContext context, String icon,{bool isDanger = false}) {
    final ColorScheme theme = Theme.of(context).colorScheme;
    return ListTile(
      leading: IconifyIcon(
        icon: icon,
        size: 24,
        color: isDanger ? theme.onError : theme.onPrimary,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: isDanger ? theme.onError : theme.onPrimary,
        ),
      ),
      onTap: () {
        Navigator.pop(context); // ferme drawer
        if (title == "Déconnexion") {
          _logout(context);
        }
      },
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const SemiboldTitle(title: "Menu",size: 20,),
          IconButton(icon: const Icon(Icons.close),onPressed: () => Navigator.pop(context),),
        ],
      ),
    );
  }


  void _logout(BuildContext context) {
    // TODO : logique logout
    debugPrint("User logged out");
    Navigator.pushNamed(context, "/login");
  }
}