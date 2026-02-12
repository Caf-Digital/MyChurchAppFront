import 'bible_verse.dart';

/// Modèle représentant un chapitre de la Bible
class BibleChapter {
  final String bookName;      // Nom du livre (ex: "James")
  final int chapterNumber;    // Numéro du chapitre
  final String version;       // Version de la Bible (ex: "NIV", "KJV")
  final String? title;        // Titre du chapitre (optionnel)
  final List<BibleVerse> verses; // Liste des versets

  BibleChapter({
    required this.bookName,
    required this.chapterNumber,
    required this.version,
    this.title,
    required this.verses,
  });

  /// Référence complète du chapitre (ex: "James 3")
  String get reference => '$bookName $chapterNumber';

  /// Nombre total de versets
  int get verseCount => verses.length;

  /// Obtenir un verset par son numéro
  BibleVerse? getVerse(int verseNumber) {
    try {
      return verses.firstWhere((v) => v.number == verseNumber);
    } catch (e) {
      return null;
    }
  }

  /// Convertir en JSON
  Map<String, dynamic> toJson() {
    return {
      'bookName': bookName,
      'chapterNumber': chapterNumber,
      'version': version,
      'title': title,
      'verses': verses.map((v) => v.toJson()).toList(),
    };
  }

  /// Créer depuis JSON
  factory BibleChapter.fromJson(Map<String, dynamic> json) {
    return BibleChapter(
      bookName: json['bookName'] as String,
      chapterNumber: json['chapterNumber'] as int,
      version: json['version'] as String,
      title: json['title'] as String?,
      verses: (json['verses'] as List)
          .map((v) => BibleVerse.fromJson(v as Map<String, dynamic>))
          .toList(),
    );
  }
}