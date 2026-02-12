import 'package:church_app/core/constants/assets.dart';
import 'package:church_app/core/constants/colors.dart';
import 'package:church_app/models/topbar_item.dart';
import 'package:flutter/material.dart';

class BibleAppTopbar extends StatefulWidget implements PreferredSizeWidget{
  final List<TopbarItem> items;
  final ValueChanged<int>? onIndexChanged;
  const BibleAppTopbar({super.key, 
  required this.items, 
  this.onIndexChanged});

  @override
  State<BibleAppTopbar> createState() => _BibleAppTopbarState();
  
  @override
  Size get preferredSize => const Size.fromHeight(70);
}

class _BibleAppTopbarState extends State<BibleAppTopbar> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(70),
      child: SafeArea(
        child: Container(
          height: 70,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(child: _buildSelector()),
            ],
          ),
        )
      ),
    );
  }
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

}