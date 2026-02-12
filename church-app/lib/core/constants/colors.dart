import 'dart:ui';

class AppColors { 

  //Couleur des textField's bordures
  static const Color textFieldBorder = Color.fromRGBO(201, 201, 201, 0.6);

  // couluers principales des boutons de l'application
  static const Color primary = Color.fromRGBO(255, 194, 0, 1);
  static const Color secondary = Color.fromRGBO(255, 218, 102, 1);
  static const Color errorText = Color.fromRGBO(234, 67, 53, 1);
  static const Color onSecondary = Color.fromRGBO(204, 155, 0, 1);
  static const Color btnSecondary = Color.fromRGBO(255, 243, 204, 1);


  //Couleurs de fond des barres d'applications et cards
  static const Color surfacePrimary = Color.fromRGBO(255, 243, 204, 1);
  static const Color surfaceElevated = Color.fromRGBO(255, 245, 213, 1);

  // Couleur de fond de l'application
    //light mode
  static const Color backgroundLight = Color.fromRGBO(255, 255, 255, 1);
    //Dark mode
  static const Color backgroundDark = Color.fromRGBO(18, 18, 18, 1);

  //Couleur des textes sur Bouttons outline
    //light mode
  static const Color outlineButonTextLight = Color.fromRGBO(10, 10, 10, 1);
    //Dark mode
  static const Color outlineButonTextDark = Color.fromRGBO(255, 194, 0, 1);

  //Couleur des textes généraux
    //light mode 
  static const Color textLight = Color.fromRGBO(10, 10, 10, 1);
    //Dark mode
  static const Color textDark = Color.fromRGBO(255, 255, 255,1);

  //Coleur des textes inputs
  static const Color inputTextLight = Color.fromRGBO(51, 51, 51, 1);
  static const Color inputTextDark = Color.fromRGBO(255, 254, 250, 1);

  static const Color inputIconColor = Color.fromRGBO(118, 115, 115, 1);

  static const Color iconShadowLight = Color.fromRGBO(118, 115, 115, 1);
  static const Color iconShadowDark = Color.fromRGBO(217, 217, 217, 1);

  // Couleurs des autres textes sans prendre en compte les theme
  static const Color link = Color.fromRGBO(66, 133, 244, 1);
  static const Color link2 = Color.fromRGBO(204, 155, 0, 1);

  //Couleur des cards
  static const Color purpleCardChoiceBackGround = Color.fromRGBO(217, 199, 239, 0.7);

  //Calendar 

  static const Color calendarFocusedDay = Color.fromRGBO(255, 218, 102, 1); 
  static const Color calendarSelectedDay = Color.fromRGBO(255, 218, 102, 1); 
  static const Color calendarNormalDay = Color.fromRGBO(255, 243, 204, 0.8); 

  // Message

  static const Color messageBackgroundMe = Color.fromRGBO(255, 230, 153, 1);
  static const Color messageBackgroundNotMe = Color.fromRGBO(255, 243, 204, 0.8);
}