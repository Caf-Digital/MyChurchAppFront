import 'package:church_app/core/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:iconify_design/iconify_design.dart';

class SearchField extends StatefulWidget {
  final TextEditingController controller;
  final String? hint;

  const SearchField({super.key, this.hint, required this.controller});

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  @override
  void dispose() {
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: double.infinity,
      child: TextFormField(
        style: TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
        cursorColor: theme.colorScheme.onSurface,
        controller: widget.controller,
        decoration:  InputDecoration(
          hintText: widget.hint ?? "Search",
          hintStyle: const TextStyle(fontWeight: FontWeight.w400, fontSize: 16, color: AppColors.inputIconColor),
          suffixIcon: _buildSuffix(),
          border: _border(5),
        ),
      ),
    );
  }
  Widget? _buildSuffix() {
    return IconButton(
      onPressed: ()=> setState(()=>{}), 
      icon: IconifyIcon(icon: "iconamoon:search", color: AppColors.inputIconColor, size: 24,));
  }

  OutlineInputBorder _border(double width) => OutlineInputBorder(
    // borderRadius: ChurchAppAssets.radius,
    borderSide: BorderSide(
      color: AppColors.textFieldBorder,
      width: width,
    ),
  );
}