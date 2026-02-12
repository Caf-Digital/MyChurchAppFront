import 'package:church_app/core/widgets/text_item/input_head_title.dart';
import 'package:church_app/models/user_model.dart';
import 'package:flutter/material.dart';

class UserDropdown extends StatelessWidget {
  final String label;
  final String? value;
  final void Function(String?)? onChanged;
  final List<UserModel> options;

  const UserDropdown({
    super.key,
    required this.label,
    required this.onChanged,
    required this.options,
    this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InputHeadTitle(title: label),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: options.isNotEmpty ? options.first.user : null,
          onChanged: onChanged,
          items: options.map((user) {
            return DropdownMenuItem<String>(
              value: user.user,
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage(user.profilImagePath!=null?user.profilImagePath!:"assets/images/static_imgs/ProfileWithDuck.jpg"),
                    radius: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(user.nameLabel()),
                ],
              ),
            );
          }).toList(),
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          validator: (value) {
            if (value == null) {
              return 'Champ obligatoire';
            }
            return null;
          },
        ),
      ],
    );
  }
}