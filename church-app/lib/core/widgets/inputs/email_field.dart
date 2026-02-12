import 'package:church_app/core/widgets/inputs/app_text_field.dart';
import 'package:flutter/material.dart';

class EmailField extends StatelessWidget {
  final TextEditingController controller;

  const EmailField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      controller: controller,
      label: "Email",
      hint: "exemple@mail.com",
      validator: (value) {
        if (value == null || value.isEmpty) return "Veuillez renseigneer ce champ";
        if (!RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$").hasMatch(value)) {
          return "Email invalide";
        }
        return null;
      },
    );
  }
}