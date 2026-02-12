import 'package:church_app/app/routes.dart';
import 'package:church_app/app/shell/no_stretch_scroll_behavior.dart';
import 'package:church_app/core/constants/theme/dark_theme.dart';
import 'package:church_app/core/constants/theme/light_theme.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:church_app/controllers/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  

  @override
  Widget build(BuildContext context) {
    final themeController = context.watch<ThemeController>();
    return MaterialApp(
      scrollBehavior: NoStretchScrollBehavior(),
      locale: const Locale('fr', 'FR'),
      supportedLocales: const [
        Locale('fr', 'FR'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      title: "Church App",
      debugShowCheckedModeBanner: false,
      theme: LightTheme.light,
      darkTheme: DarkTheme.dark,
      themeMode: themeController.themeMode,
      routes: AppRoutes.routes(),
      initialRoute: AppRoutes.root,
    );
  }
}