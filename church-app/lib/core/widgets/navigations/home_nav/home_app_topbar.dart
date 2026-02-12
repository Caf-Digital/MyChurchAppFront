import 'package:church_app/core/constants/assets.dart';
import 'package:church_app/core/constants/colors.dart';
import 'package:church_app/features/notifications/notification_page.dart';
import 'package:church_app/models/topbar_item.dart';
import 'package:flutter/material.dart';
import 'package:iconify_design/iconify_design.dart';

class HomeAppTopbar extends StatefulWidget
    implements PreferredSizeWidget {
  final List<TopbarItem> items;
  final ValueChanged<int>? onIndexChanged;
  final int notificationCount;

  const HomeAppTopbar({
    super.key,
    required this.items,
    this.onIndexChanged,
    this.notificationCount = 0,
  });

  @override
  State<HomeAppTopbar> createState() => _HomeAppTopbarState();

  @override
  Size get preferredSize => const Size.fromHeight(70);
}

class _HomeAppTopbarState extends State<HomeAppTopbar> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
  final theme = Theme.of(context).colorScheme;
    return PreferredSize(
      preferredSize: const Size.fromHeight(75),
      child: SafeArea(
        child: Container(
          height: 75,
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Row(
            children: [
              Expanded(child: _buildSelector()),
              const SizedBox(width: 16),
              _buildNotificationIcon(theme),
              const SizedBox(width: 16),
              _buildMenuIcon(theme),
            ],
          ),
        ),
      ),
    );
  }

  // 🔥 SELECTOR CONTAINER
  Widget _buildSelector() {
    return Material(
      color: Colors.transparent,
      child: Container(
        height: 54,
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
        decoration: BoxDecoration(
          color: AppColors.surfaceElevated,
          borderRadius: ChurchAppAssets.radius,
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final itemWidth =
                constraints.maxWidth / widget.items.length;
      
            return Stack(
              children: [
                _buildAnimatedBackground(itemWidth),
                _buildItems(),
              ],
            );
          },
        ),
      ),
    );
  }

  // 🔥 Animated Yellow Background
  Widget _buildAnimatedBackground(double itemWidth) {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      left: itemWidth * selectedIndex,
      top: 0,
      bottom: 0,
      width: itemWidth,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.secondary,
          borderRadius: ChurchAppAssets.radius,
          boxShadow: [
            BoxShadow(
              color: AppColors.secondary.withValues(alpha: 0.4),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
      ),
    );
  }

  // 🔹 Selector Items
  Widget _buildItems() {
    return Row(
      children: List.generate(
        widget.items.length,
        (index) => Expanded(
          child: InkWell(
            borderRadius: ChurchAppAssets.radius,
            onTap: () => _onItemTap(index),
            child: Center(
              child: Text(
                widget.items[index].label,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 17,
                  color: AppColors.textLight,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onItemTap(int index) {
    setState(() => selectedIndex = index);

    if (widget.onIndexChanged != null) {
      widget.onIndexChanged!(index);
    }
  }

  // 🔔 Notification icon with badge
  Widget _buildNotificationIcon(ColorScheme theme) {
    return GestureDetector(
      onTap: _goToNotificationPage,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          IconifyIcon(icon: "octicon:bell-16",size: 24, color: theme.onPrimary),

          if (widget.notificationCount > 0)
            Positioned(
              top: -10,
              right: -6,
              child: _buildBadge(),
            ),
        ],
      ),
    );
  }

  Widget _buildBadge() {
  return Container(
    // margin: const EdgeInsets.all(value),
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
    decoration: BoxDecoration(
      color: Colors.red,
      shape: BoxShape.circle,
    ),
    constraints: const BoxConstraints(minWidth: 18),
    child: Center(
      child: Text(
        widget.notificationCount > 99
            ? "+99"
            : widget.notificationCount.toString(),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}

  void _goToNotificationPage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const NotificationPage(),
      ),
    );
  }

  // ☰ MENU
  Widget _buildMenuIcon(ColorScheme theme) {
    return Builder(
      builder: (context) {
        return GestureDetector(
          onTap: () {
            Scaffold.of(context).openEndDrawer();
          },
          child: IconifyIcon(icon: "heroicons-solid:menu-alt-3", size: 30, color: theme.onPrimary),
        );
      },
    );
  }
}