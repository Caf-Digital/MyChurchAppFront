import 'package:church_app/core/widgets/buttons/primary_button.dart';
import 'package:church_app/core/widgets/navigations/auth_app_topbar.dart';
import 'package:church_app/core/widgets/navigations/step_indicator.dart';
import 'package:church_app/features/auth/register/centre_interet.dart';
import 'package:church_app/features/auth/register/creation_compte.dart';
import 'package:church_app/features/auth/register/creation_compte_membre.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  int _currentStep = 0;

  final _formKeyStep0 = GlobalKey<FormState>();
  final _formKeyStep1 = GlobalKey<FormState>();
  final _formKeyStep2 = GlobalKey<FormState>();


  final emailController = TextEditingController();
  final celluleController = TextEditingController();
  final mdpController = TextEditingController();

  String? membreType;
  DateTime? dtn;
  String? statut;
  List<String>? interets = [];

  final List<Map<String, dynamic>> _options = [{"label":"Membre", "value":"Membre"}, {"label":"Pasteur", "value":"Pasteur"}, {"label":"Assistant", "value":"Assistant"}];
  final List<Map<String, dynamic>> _status = [
    {'label': "Nouveau Membre", 'value': "nouveau"},
    {'label': "Ancien membre", 'value': "ancien"},
  ];

  final List<Map<String, dynamic>> _interets = [
    {'label': "Chant", 'value': "chant"},
    {'label': "Technique", 'value': "tech"},
    {'label': "Accueil", 'value': "accueil"},
  ];
  void _submit() {
    debugPrint("----------------------------------------------------------------------");
    debugPrint("Email: ${emailController.text}");
    debugPrint("Mot de passe: ${mdpController.text}");
    debugPrint("Type: $membreType");
    debugPrint("DTN: $dtn");
    debugPrint("Cellule: ${celluleController.text}");
    debugPrint("Statut: $statut");
    debugPrint("Interets: $interets");
    debugPrint("----------------------------------------------------------------------");
  }
  void nextStep() {
      if (_currentStep < 2) {
        setState(() => _currentStep++);
      } else {
        _submit();
      }
    }
  void previousStep() {
      if (_currentStep > 0) {
        setState(() => _currentStep--);
      }
    }

  Widget _buildStep() {
    switch (_currentStep) {
      case 0:
        return Form(
          key: _formKeyStep0,
          child: CreationCompte(
            emailController: emailController,
            mdpController: mdpController,
            memberChoices: _options,
            memberType: membreType,
            dtn: dtn,
            onMemberTypeChanged: (v) => setState(() => membreType = v),
            onDateChanged: (v) => setState(() => dtn = v),
          ),
        );
      case 1:
        return Form(
          key : _formKeyStep1,
          child: CreationCompteMembre(
            celluleController: celluleController,
            options: _status,
            statut: statut,
            onStatutChanged: (v) => setState(() => statut = v),
          ),
        );
      case 2:
        return Form(
          key: _formKeyStep2,
          child: CentreInteret(
            interets: _interets,
            selected: interets!,
            onChanged: (v) => setState(() => interets = v),
          ),
        );
      default:
        return const SizedBox();
    }
  }
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){FocusScope.of(context).unfocus();},
      child: Scaffold(
        appBar: AuthAppTopbar(leading: _currentStep > 0 ? IconButton(icon: const Icon(Icons.arrow_back),onPressed: previousStep,) : null),
        body: SafeArea(
          child: SingleChildScrollView(
            child: 
            Column(
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: _buildStep(),
                ),
                const SizedBox(height: 46),
        
                Container(
                  padding: const EdgeInsets.only(left: 30, right: 30),
                  child: PrimaryButton(
                    text: _currentStep < 2 ? "Continuer" : "Confirmer",
                    onPressed: () {
                      bool isValid = true;
                          
                      if (_currentStep == 0) {
                        isValid = _formKeyStep0.currentState!.validate();
                      } else if (_currentStep == 1) {
                        isValid = _formKeyStep1.currentState!.validate();
                      } else if (_currentStep == 2) {
                        isValid = _formKeyStep2.currentState!.validate();
                      }
                      if (!isValid) return;
                          
                      if (_currentStep < 2) {
                        nextStep();
                      } else {
                        _submit();
                      }
                    },
                  ),
                ),
              ],
            )
          ),
        ),
        bottomNavigationBar: StepIndicator(currentStep: _currentStep, totalSteps: 3),
      ),
    );
  }
}