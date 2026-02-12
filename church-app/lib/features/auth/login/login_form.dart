// ignore_for_file: avoid_print
import 'package:church_app/core/widgets/buttons/primary_button.dart';
import 'package:church_app/core/widgets/inputs/app_text_field.dart';
import 'package:church_app/core/widgets/text_item/head_title.dart';
import 'package:church_app/core/widgets/text_item/text_link.dart';
import 'package:church_app/core/widgets/buttons/social_button.dart';
import 'package:flutter/material.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _onLoginPressed() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    print("Nom: ${_nameController.text}");
    print("Mot de passe: ${_passwordController.text}");

    await Future.delayed(const Duration(seconds: 2));

    setState(() => _isLoading = false);
    Navigator.pushNamed(context, '/');
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 30, top: 20, right: 30),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HeadTitle(title: "Bon retour, connectez-vous"),
            const SizedBox(height: 25),
            //Nom
            _nameField(),
            const SizedBox(height: 14),
            //Mot de passe
            _passwordField(),
            const SizedBox(height: 12),
            //Mot de passe oublié
            _forgotPassword(),
            const SizedBox(height: 24),
            // Se connecter
            PrimaryButton(
              text: _isLoading ? "Chargement..." : "Se connecter",
              onPressed: _isLoading ? null : _onLoginPressed,
            ),

            const SizedBox(height: 32),
            //Ou continuer avec
            _divider(),
            const SizedBox(height: 32),
            //Bouton google etc...
            _socialButtons(),
            const SizedBox(height: 51),

            _registerLink(context),
          ],
        ),
      ),
    );
  }

  // ---------- Widgets privés ----------

  Widget _nameField() => AppTextField(
    controller: _nameController,
    label: "Nom",
    validator: (v) =>
        v == null || v.isEmpty ? "Ce champ est obligatoire" : null,
  );

  Widget _passwordField() => AppTextField(
    controller: _passwordController,
    label: "Mot de passe",
    hint: "Votre mot de passe",
    obscureTexte: true,
  );

  Widget _forgotPassword() => Align(
    alignment: Alignment.centerRight,
    child: TextLink(
      texte: "Mot de passe oublié",
      onTap: () => debugPrint("Mot de passe oublié"),
    ),
  );

  Widget _divider() => const Row(
    children: [
      Expanded(child: Divider(endIndent: 10, color: Color.fromRGBO(153, 153, 153, 1))),
      Text("ou continuer avec", style: TextStyle(color : Color.fromRGBO(153, 153, 153, 1))),
      Expanded(child: Divider(indent: 10, color: Color.fromRGBO(153, 153, 153, 1))),
    ],
  );

  Widget _socialButtons() => Wrap(
    alignment: WrapAlignment.center,
    spacing: 20,
    children: [
      SocialButton(imagePath: "assets/images/social_logo/google2.png", onTap: (){},),
      SocialButton(imagePath: "assets/images/social_logo/apple2.png", onTap: (){},),
      SocialButton(imagePath: "assets/images/social_logo/emprunte2.png", onTap: (){}),
      SocialButton(imagePath: "assets/images/social_logo/facial2.png", onTap: (){}),
    ],
  );

  Widget _registerLink(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      const Text("Pas encore de compte ? ", style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),),
      TextLink(
        texte: "Inscrivez-vous.",
        size: 16,
        onTap: () => Navigator.pushNamed(context, '/register'),
      ),
    ],
  );
}
