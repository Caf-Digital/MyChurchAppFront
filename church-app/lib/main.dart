import 'package:church_app/controllers/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
// Import de page app
import 'app/app.dart';
void main(List<String> args) {
  Intl.defaultLocale = 'fr_FR';  
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeController(),
      child: const MyApp(),
  ));
}