import 'package:church_app/core/widgets/buttons/floating_button_custom.dart';
import 'package:flutter/material.dart';
import 'package:iconify_design/iconify_design.dart';

class AgendaFloatingButons extends StatelessWidget {
  const AgendaFloatingButons({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        FloatingButtonCustom(onPressed: (){Navigator.pushNamed(context, "/agenda-rendez-vous");},icon: IconifyIcon(icon: 'hugeicons:date-time', color: theme.onPrimary , size: 24,)),
      ],
    );
  }
}