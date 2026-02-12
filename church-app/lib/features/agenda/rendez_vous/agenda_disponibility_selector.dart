import 'package:church_app/features/agenda/rendez_vous/rendez_vous_card.dart';
import 'package:church_app/models/user_time_disponibility.dart';
import 'package:flutter/material.dart';

class AgendaDisponibilitySelector extends StatefulWidget {
  final List<UserTimeDisponibility> disponibilities;
  final ValueChanged<UserTimeDisponibility>? onSelected; // 🔹 callback

  const AgendaDisponibilitySelector({
    super.key,
    required this.disponibilities,
    this.onSelected,
  });

  @override
  State<AgendaDisponibilitySelector> createState() => _AgendaDisponibilitySelectorState();
}

class _AgendaDisponibilitySelectorState extends State<AgendaDisponibilitySelector> {
  int? _selectedIndex;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 112,
      child: ListView.builder(
        scrollDirection: Axis.vertical, // 🔹 horizontal
        itemCount: widget.disponibilities.length,
        itemBuilder: (context, index) {
          final disponibility = widget.disponibilities[index];
          return Padding(
            padding: const EdgeInsets.only(right: 6, bottom: 10),
            child: RendezVousCard(
              disponibility: disponibility,
              isSelected: _selectedIndex == index,
              onTap: () {
                setState(() {
                  _selectedIndex = index; // 🔥 seule sélection possible
                });
                if (widget.onSelected != null) {
                  widget.onSelected!(disponibility); // 🔹 notifie le parent
                }
              },
            ),
          );
        },
      ),
    );
  }
}
