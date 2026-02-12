/// Modèle représentant un livre de la Bible
class BibleBook {
  final String name;          // Nom du livre (ex: "Genesis", "James")
  final String abbreviation;  // Abréviation (ex: "Gen", "Jas")
  final int chapterCount;     // Nombre de chapitres
  final Testament testament;  // Ancien ou Nouveau Testament
  final int order;            // Ordre dans la Bible (1-66)

  const BibleBook({
    required this.name,
    required this.abbreviation,
    required this.chapterCount,
    required this.testament,
    required this.order,
  });

  /// Convertir en JSON
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'abbreviation': abbreviation,
      'chapterCount': chapterCount,
      'testament': testament.name,
      'order': order,
    };
  }

  /// Créer depuis JSON
  factory BibleBook.fromJson(Map<String, dynamic> json) {
    return BibleBook(
      name: json['name'] as String,
      abbreviation: json['abbreviation'] as String,
      chapterCount: json['chapterCount'] as int,
      testament: Testament.values.firstWhere(
        (t) => t.name == json['testament'],
      ),
      order: json['order'] as int,
    );
  }
}

/// Énumération des testaments
enum Testament {
  ancien,  // Ancien Testament
  nouveau,  // Nouveau Testament
}

/// Liste complète des livres de la Bible
class BibleBooks {
  static const List<BibleBook> all = [
    // Ancien Testament
    BibleBook(name: 'Genesis', abbreviation: 'Gen', chapterCount: 50, testament: Testament.ancien, order: 1),
    BibleBook(name: 'Exodus', abbreviation: 'Exo', chapterCount: 40, testament: Testament.ancien, order: 2),
    BibleBook(name: 'Leviticus', abbreviation: 'Lev', chapterCount: 27, testament: Testament.ancien, order: 3),
    BibleBook(name: 'Numbers', abbreviation: 'Num', chapterCount: 36, testament: Testament.ancien, order: 4),
    BibleBook(name: 'Deuteronomy', abbreviation: 'Deu', chapterCount: 34, testament: Testament.ancien, order: 5),
    BibleBook(name: 'Joshua', abbreviation: 'Jos', chapterCount: 24, testament: Testament.ancien, order: 6),
    BibleBook(name: 'Judges', abbreviation: 'Jdg', chapterCount: 21, testament: Testament.ancien, order: 7),
    BibleBook(name: 'Ruth', abbreviation: 'Rut', chapterCount: 4, testament: Testament.ancien, order: 8),
    BibleBook(name: '1 Samuel', abbreviation: '1Sa', chapterCount: 31, testament: Testament.ancien, order: 9),
    BibleBook(name: '2 Samuel', abbreviation: '2Sa', chapterCount: 24, testament: Testament.ancien, order: 10),
    BibleBook(name: '1 Kings', abbreviation: '1Ki', chapterCount: 22, testament: Testament.ancien, order: 11),
    BibleBook(name: '2 Kings', abbreviation: '2Ki', chapterCount: 25, testament: Testament.ancien, order: 12),
    BibleBook(name: '1 Chronicles', abbreviation: '1Ch', chapterCount: 29, testament: Testament.ancien, order: 13),
    BibleBook(name: '2 Chronicles', abbreviation: '2Ch', chapterCount: 36, testament: Testament.ancien, order: 14),
    BibleBook(name: 'Ezra', abbreviation: 'Ezr', chapterCount: 10, testament: Testament.ancien, order: 15),
    BibleBook(name: 'Nehemiah', abbreviation: 'Neh', chapterCount: 13, testament: Testament.ancien, order: 16),
    BibleBook(name: 'Esther', abbreviation: 'Est', chapterCount: 10, testament: Testament.ancien, order: 17),
    BibleBook(name: 'Job', abbreviation: 'Job', chapterCount: 42, testament: Testament.ancien, order: 18),
    BibleBook(name: 'Psalms', abbreviation: 'Psa', chapterCount: 150, testament: Testament.ancien, order: 19),
    BibleBook(name: 'Proverbs', abbreviation: 'Pro', chapterCount: 31, testament: Testament.ancien, order: 20),
    
    // Nouveau Testament
    BibleBook(name: 'Matthew', abbreviation: 'Mat', chapterCount: 28, testament: Testament.nouveau, order: 40),
    BibleBook(name: 'Mark', abbreviation: 'Mar', chapterCount: 16, testament: Testament.nouveau, order: 41),
    BibleBook(name: 'Luke', abbreviation: 'Luk', chapterCount: 24, testament: Testament.nouveau, order: 42),
    BibleBook(name: 'John', abbreviation: 'Joh', chapterCount: 21, testament: Testament.nouveau, order: 43),
    BibleBook(name: 'Acts', abbreviation: 'Act', chapterCount: 28, testament: Testament.nouveau, order: 44),
    BibleBook(name: 'Romans', abbreviation: 'Rom', chapterCount: 16, testament: Testament.nouveau, order: 45),
    BibleBook(name: '1 Corinthians', abbreviation: '1Co', chapterCount: 16, testament: Testament.nouveau, order: 46),
    BibleBook(name: '2 Corinthians', abbreviation: '2Co', chapterCount: 13, testament: Testament.nouveau, order: 47),
    BibleBook(name: 'Galatians', abbreviation: 'Gal', chapterCount: 6, testament: Testament.nouveau, order: 48),
    BibleBook(name: 'Ephesians', abbreviation: 'Eph', chapterCount: 6, testament: Testament.nouveau, order: 49),
    BibleBook(name: 'Philippians', abbreviation: 'Php', chapterCount: 4, testament: Testament.nouveau, order: 50),
    BibleBook(name: 'Colossians', abbreviation: 'Col', chapterCount: 4, testament: Testament.nouveau, order: 51),
    BibleBook(name: '1 Thessalonians', abbreviation: '1Th', chapterCount: 5, testament: Testament.nouveau, order: 52),
    BibleBook(name: '2 Thessalonians', abbreviation: '2Th', chapterCount: 3, testament: Testament.nouveau, order: 53),
    BibleBook(name: '1 Timothy', abbreviation: '1Ti', chapterCount: 6, testament: Testament.nouveau, order: 54),
    BibleBook(name: '2 Timothy', abbreviation: '2Ti', chapterCount: 4, testament: Testament.nouveau, order: 55),
    BibleBook(name: 'Titus', abbreviation: 'Tit', chapterCount: 3, testament: Testament.nouveau, order: 56),
    BibleBook(name: 'Philemon', abbreviation: 'Phm', chapterCount: 1, testament: Testament.nouveau, order: 57),
    BibleBook(name: 'Hebrews', abbreviation: 'Heb', chapterCount: 13, testament: Testament.nouveau, order: 58),
    BibleBook(name: 'James', abbreviation: 'Jas', chapterCount: 5, testament: Testament.nouveau, order: 59),
    BibleBook(name: '1 Peter', abbreviation: '1Pe', chapterCount: 5, testament: Testament.nouveau, order: 60),
    BibleBook(name: '2 Peter', abbreviation: '2Pe', chapterCount: 3, testament: Testament.nouveau, order: 61),
    BibleBook(name: '1 John', abbreviation: '1Jn', chapterCount: 5, testament: Testament.nouveau, order: 62),
    BibleBook(name: '2 John', abbreviation: '2Jn', chapterCount: 1, testament: Testament.nouveau, order: 63),
    BibleBook(name: '3 John', abbreviation: '3Jn', chapterCount: 1, testament: Testament.nouveau, order: 64),
    BibleBook(name: 'Jude', abbreviation: 'Jud', chapterCount: 1, testament: Testament.nouveau, order: 65),
    BibleBook(name: 'Revelation', abbreviation: 'Rev', chapterCount: 22, testament: Testament.nouveau, order: 66),
  ];

  /// Obtenir un livre par son nom
  static BibleBook? getByName(String name) {
    try {
      return all.firstWhere(
        (book) => book.name.toLowerCase() == name.toLowerCase(),
      );
    } catch (e) {
      return null;
    }
  }

  /// Obtenir un livre par son abréviation
  static BibleBook? getByAbbreviation(String abbr) {
    try {
      return all.firstWhere(
        (book) => book.abbreviation.toLowerCase() == abbr.toLowerCase(),
      );
    } catch (e) {
      return null;
    }
  }

  /// Obtenir tous les livres d'un testament
  static List<BibleBook> getByTestament(Testament testament) {
    return all.where((book) => book.testament == testament).toList();
  }
}