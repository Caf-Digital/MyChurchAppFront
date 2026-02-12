class DateCreationApp {
  /// Liste des mois
  static const List<String> months = [
    'Janvier',
    'Février',
    'Mars',
    'Avril',
    'Mai',
    'Juin',
    'Juillet',
    'Août',
    'Septembre',
    'Octobre',
    'Novembre',
    'Décembre',
  ];

  /// Vérifie si une année est bissextile
  static bool isLeapYear(int year) {
    return (year % 4 == 0 && (year % 100 != 0 || year % 400 == 0));
  }

  /// Retourne le nombre de jours d’un mois selon l’année
  static int getDaysInMonth(int month, int year) {
    switch (month) {
      case 1:
      case 3:
      case 5:
      case 7:
      case 8:
      case 10:
      case 12:
        return 31;

      case 4:
      case 6:
      case 9:
      case 11:
        return 30;

      case 2:
        return isLeapYear(year) ? 29 : 28;

      default:
        throw Exception("Mois invalide");
    }
  }

  /// Génère la liste des jours d’un mois
  static List<int> generateDays(int month, int year) {
    final totalDays = getDaysInMonth(month, year);
    return List.generate(totalDays, (index) => index + 1);
  }

  

  static List<int> generateMonthYear(int year){
    List<int> monthYearDays = [];
    for (int month = 1; month <= 12; month++) {
      final monthDays = getDaysInMonth(month, year);
      monthYearDays.add(monthDays);
    }
    return monthYearDays;
  }
}
