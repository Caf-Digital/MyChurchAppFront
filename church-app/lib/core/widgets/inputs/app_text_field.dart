import 'package:church_app/core/constants/assets.dart';
import 'package:church_app/core/constants/colors.dart';
import 'package:church_app/core/widgets/text_item/input_head_title.dart';
import 'package:flutter/material.dart';
import 'package:iconify_design/iconify_design.dart';

class AppTextField extends StatefulWidget {
  final TextEditingController controller;
  final String? hint;
  final String? label;
  final bool obscureTexte;
  final String? Function(String?)? validator;

  const AppTextField({
    super.key,
    required this.controller,
    this.hint,
    this.label,
    this.obscureTexte = false,
    this.validator,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _obscure;
  bool _hasText = false;
  late VoidCallback _focusListener;
late VoidCallback _textListener;
  late FocusNode _focusNode;

  // ignore: strict_top_level_inference
  _initValidator(){
    return (value) {
    if (value == null || value.isEmpty) return "Veuillez renseigner ce champ";
      return null;
    };   
  }

  @override
void initState() {
  super.initState();

  _obscure = widget.obscureTexte;

  _focusNode = FocusNode();
  _focusListener = () {
    if (!mounted) return;
    setState(() {});
  };
  _focusNode.addListener(_focusListener);

  _textListener = () {
    final hasText = widget.controller.text.isNotEmpty;
    if (hasText != _hasText && mounted) {
      setState(() => _hasText = hasText);
    }
  };
  widget.controller.addListener(_textListener);
}


  @override
void dispose() {
  _focusNode.removeListener(_focusListener);
  widget.controller.removeListener(_textListener);

  _focusNode.dispose();
  super.dispose();
}

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null)
          InputHeadTitle(title: widget.label!),
          const SizedBox(height: 8),
        TextFormField(
          focusNode: _focusNode,
          style: TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
          controller: widget.controller,
          obscureText: widget.obscureTexte ? _obscure : false,
          // ignore: prefer_if_null_operators
          validator: widget.validator == null ? _initValidator() : widget.validator,
          cursorColor: theme.colorScheme.onSurface,
          decoration: InputDecoration(
            hintText: (!_focusNode.hasFocus && !_hasText) ? widget.hint : null,
            suffixIcon: _buildSuffixIcon(),
            contentPadding: ChurchAppAssets.inputPadding,
            /* enabledBorder: _border(0.5),
            focusedBorder: _border(1), */
            border: _border(0.5),
          ),
        ),
      ],
    );
  }

  Widget? _buildSuffixIcon() {
    if (widget.obscureTexte) {
      return IconButton(
        icon: _obscure
            ? IconifyIcon(
                icon: "qlementine-icons:eye-closed-16",
                color: AppColors.inputIconColor,
              )
            : IconifyIcon(
                icon: "iconoir:eye",
                color: AppColors.inputIconColor,
              ),
        onPressed: () => setState(() => _obscure = !_obscure),
      );
    }

    if (_hasText) {
      return IconButton(
        icon: const Icon(Icons.close),
        onPressed: () {
          widget.controller.clear();
        },
      );
    }

    return null;
  }

  OutlineInputBorder _border(double width) => OutlineInputBorder(
    borderRadius: ChurchAppAssets.radius,
    borderSide: BorderSide(
      color: AppColors.textFieldBorder,
      width: width,
    ),
  );
}
