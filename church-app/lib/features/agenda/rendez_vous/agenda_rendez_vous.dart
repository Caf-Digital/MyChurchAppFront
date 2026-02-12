import 'package:church_app/core/utils/date_creation_app.dart';
import 'package:church_app/core/widgets/buttons/outline_button.dart';
import 'package:church_app/core/widgets/buttons/primary_button.dart';
import 'package:church_app/core/widgets/inputs/dropdown/day_month_dropdown.dart';
import 'package:church_app/core/widgets/inputs/dropdown/dropdown_app.dart';
import 'package:church_app/core/widgets/inputs/dropdown/user_dropdown.dart';
import 'package:church_app/core/widgets/navigations/app_topbar.dart';
import 'package:church_app/core/widgets/text_item/semi_light_text.dart';
import 'package:church_app/core/widgets/text_item/semibold_title.dart';
import 'package:church_app/features/agenda/rendez_vous/agenda_disponibility_selector.dart';
import 'package:church_app/models/user_model.dart';
import 'package:church_app/models/user_time_disponibility.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AgendaRendezVous extends StatelessWidget {
  AgendaRendezVous({super.key});
  // ignore: prefer_function_declarations_over_variables
  final VoidCallback? onPressed = () {debugPrint("Nanitsaka enao zay, merci ehh");};
  /* Data from API */
  final List<Map<String, dynamic>> _motifs = [{"label":"Prière et accompagnement","value":"Prière et accompagnement"}];
  final List<UserModel> _interlocuteur = [
    UserModel(user: "1", name: "Abc", firstName: "James", responsabilty: "Pasteur"),
    UserModel(user: "2", name: "Stone", firstName: "Bob",),
  ];
  final List<Map<String, dynamic>> _typeRencontre = [{"label":"Présentielle","value":"Présentielle"},{"label":"Via appel","value":"appel"}];


  /* Data after choosing a time from the time */
  final List<UserTimeDisponibility> _dsponibility = [
    UserTimeDisponibility(user: "1" ,day: DateTime.now(), timeEnd: "08:00", timeStart: "07:00"),
    UserTimeDisponibility(user: "1" , day: DateTime.now(), timeStart: "11:00", timeEnd: "12:00"),
    UserTimeDisponibility(user: "1" , day: DateTime.now(), timeStart: "11:00", timeEnd: "12:00"),
    UserTimeDisponibility(user: "1" , day: DateTime.now(), timeStart: "11:00", timeEnd: "12:00"),
    UserTimeDisponibility(user: "1" , day: DateTime.now(), timeStart: "11:00", timeEnd: "12:00"),
    UserTimeDisponibility(user: "1" , day: DateTime.now(), timeStart: "11:00", timeEnd: "12:00"),
    UserTimeDisponibility(user: "1" , day: DateTime.now(), timeStart: "11:00", timeEnd: "12:00"),
    UserTimeDisponibility(user: "1" , day: DateTime.now(), timeStart: "11:00", timeEnd: "12:00"),
    UserTimeDisponibility(user: "1" , day: DateTime.now(), timeStart: "11:00", timeEnd: "12:00"),
  ];

  final _key = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTopbar(title: "Rendez-vous"),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
          /// 🔹 FORMULAIRE + LISTE SCROLLABLE
            Expanded(
              child: Form(
                key: _key,
                child: ListView(
                  children: [
                    SemiboldTitle(title: "Planifier un rendez-vous", size: 24),
                    const Gap(16),

                    DropdownApp(label: "Motif",onChanged: (motif) {},options: _motifs,),

                    const Gap(14),

                    UserDropdown(
                      label: "Choisir votre Interlocuteur",onChanged: (interlocuteur) {},options: _interlocuteur,),

                    const Gap(14),

                    DropdownApp(
                      label: "Type de rencontre",
                      onChanged: (typeRencontre) {},
                      options: _typeRencontre,
                    ),

                    const Gap(14),
                    DayMonthDropdown(label: "Date"),
                    const Gap(12),

                    SemiLightText(
                      text: "Les horaires disponibles de votre interlocuteur",
                      size: 16,
                    ),

                    const Gap(15),

                    /// 🔥 LISTE AVEC SCROLL INTERNE
                    AgendaDisponibilitySelector(
                      disponibilities: _dsponibility,
                      onSelected: (selected) {
                        debugPrint("Vous avez choisi : ${selected.timeIntervalToShow()}");
                        // 🔹 tu peux stocker selected pour le bouton "Confirmer"
                      },
                    ),
                  ],
                ),
              ),
            ),
            /// 🔹 BOUTONS FIXES EN BAS
            PrimaryButton(
              text: "Confirmer",
              onPressed: onPressed,
            ),
            const Gap(6),
            OutlineButtonCustom(
              text: "Annuler",
              onPressed: () {
                // ignore: avoid_print
                print(DateCreationApp.generateMonthYear(DateTime.now().year));
                //Navigator.pop(context);
              },
            ),
            const Gap(36),
          ],
        ),
      ),
    );
  }
}