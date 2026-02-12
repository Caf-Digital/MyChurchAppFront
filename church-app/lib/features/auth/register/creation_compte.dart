import 'package:church_app/core/widgets/inputs/app_text_field.dart';
import 'package:church_app/core/widgets/inputs/dropdown/dropdown_app.dart';
import 'package:church_app/core/widgets/inputs/dropdown/dtn_dropdown.dart';
import 'package:church_app/core/widgets/inputs/email_field.dart';
import 'package:church_app/core/widgets/text_item/head_title.dart';
import 'package:flutter/material.dart';

class CreationCompte extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController mdpController;
  final List<Map<String, dynamic>> memberChoices;

  final String? memberType;
  final DateTime? dtn;

  final ValueChanged<String?> onMemberTypeChanged;
  final ValueChanged<DateTime?> onDateChanged;

  const CreationCompte({
    super.key,
    required this.emailController,
    required this.mdpController,
    required this.memberChoices,
    required this.memberType,
    required this.dtn,
    required this.onMemberTypeChanged,
    required this.onDateChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 30, top: 20, right: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HeadTitle(title: "Inscrivez-vous"),
          const SizedBox(height: 22),
      
          EmailField(controller: emailController),
          const SizedBox(height: 16),
      
          AppTextField(
            controller: mdpController,
            obscureTexte: true,
            label: "Mot de passe",
          ),
      
          const SizedBox(height: 16),
      
          DropdownApp<String>(
            label: "Je suis",
            options: memberChoices,
            onChanged: onMemberTypeChanged,
          ),
      
          const SizedBox(height: 16),
      
          DtnDropdown(
            label: "Date de Naissance",
            initialDate: dtn,
            onDateChanged: onDateChanged,
          ),
        ],
      ),
    );
  }
}
