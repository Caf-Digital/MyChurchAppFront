import 'package:church_app/core/widgets/inputs/app_text_field.dart';
import 'package:church_app/core/widgets/inputs/dropdown/dropdown_app.dart';
import 'package:church_app/core/widgets/text_item/head_title.dart';
import 'package:flutter/cupertino.dart';

class CreationCompteMembre extends StatelessWidget {
  final TextEditingController celluleController;
  final List<Map<String, dynamic>> options;
  final String? statut;

  final ValueChanged<String?> onStatutChanged;

  const CreationCompteMembre({
    super.key,
    required this.celluleController,
    required this.options,
    required this.statut,
    required this.onStatutChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 30, top: 20, right: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HeadTitle(title: "Vous y êtes presque!"),
          const SizedBox(height: 22),
      
          AppTextField(
            controller: celluleController,
            label: "Cellule",
          ),
      
          const SizedBox(height: 16),
      
          DropdownApp<String>(
            label: "Statut",
            options: options,
            value: statut,
            onChanged: onStatutChanged,
          ),
        ],
      ),
    );
  }
}
