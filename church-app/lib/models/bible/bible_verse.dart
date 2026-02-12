/// Modèle représentant un verset biblique
class BibleVerse {
  final int number;           // Numéro du verset
  final String text;          // Texte du verset
  final String reference;     // Référence complète (ex: "Jean 3:16")
  final bool isHighlighted;   // Est-ce que le verset est surligné
  final String? highlightColor; // Couleur de surlignage (yellow, blue, pink, green)
  final bool isSaved;         // Est-ce que le verset est sauvegardé
  final String? note;         // Note personnelle sur ce verset

  BibleVerse({
    required this.number,
    required this.text,
    required this.reference,
    this.isHighlighted = false,
    this.highlightColor,
    this.isSaved = false,
    this.note,
  });

  /// Créer une copie du verset avec des modifications
  BibleVerse copyWith({
    int? number,
    String? text,
    String? reference,
    bool? isHighlighted,
    String? highlightColor,
    bool? isSaved,
    String? note,
  }) {
    return BibleVerse(
      number: number ?? this.number,
      text: text ?? this.text,
      reference: reference ?? this.reference,
      isHighlighted: isHighlighted ?? this.isHighlighted,
      highlightColor: highlightColor ?? this.highlightColor,
      isSaved: isSaved ?? this.isSaved,
      note: note ?? this.note,
    );
  }

  /// Convertir en JSON pour la sauvegarde
  Map<String, dynamic> toJson() {
    return {
      'number': number,
      'text': text,
      'reference': reference,
      'isHighlighted': isHighlighted,
      'highlightColor': highlightColor,
      'isSaved': isSaved,
      'note': note,
    };
  }

  /// Créer depuis JSON
  factory BibleVerse.fromJson(Map<String, dynamic> json) {
    return BibleVerse(
      number: json['number'] as int,
      text: json['text'] as String,
      reference: json['reference'] as String,
      isHighlighted: json['isHighlighted'] as bool? ?? false,
      highlightColor: json['highlightColor'] as String?,
      isSaved: json['isSaved'] as bool? ?? false,
      note: json['note'] as String?,
    );
  }
}