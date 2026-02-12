//import des pages

import 'package:church_app/app/shell/main_shell.dart';
import 'package:church_app/features/agenda/full_agenda.dart';
import 'package:church_app/features/agenda/rendez_vous/agenda_rendez_vous.dart';
import 'package:church_app/features/auth/login/login_page.dart';
import 'package:church_app/features/auth/register/register_page.dart';
import 'package:church_app/features/home/community/chat/chat_page.dart';
import 'package:flutter/material.dart';

class AppRoutes{
  // Route de bases
  static const String root = '/';
  static const String login = '/login';
  static const String register = '/register';
  //Agenda
  static const String fullAgenda = '/full-agenda';
  static const String rendezVous = '/agenda-rendez-vous';
  //Home
    //community
  static const String celluleProgram = '/cellule-program'; 
    // messages
  static const String chat = '/chat';


  static Map<String, WidgetBuilder> routes() => {
        root: (_) =>const MainShell(),
        login: (_) => LoginPage(),
        register: (_) => RegisterPage(),
        //agenda
        fullAgenda: (_) => FullAgenda(),
        rendezVous: (_) => AgendaRendezVous(),
        chat: (_) => ChatPage(),
  };
}