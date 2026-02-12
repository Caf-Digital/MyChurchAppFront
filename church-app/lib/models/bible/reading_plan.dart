/// Modèle représentant un plan de lecture biblique
class ReadingPlan {
  final String id;
  final String title;
  final String description;
  final int totalDays;
  final int currentDay;
  final List<ReadingPlanDay> days;

  ReadingPlan({
    required this.id,
    required this.title,
    required this.description,
    required this.totalDays,
    this.currentDay = 1,
    required this.days,
  });

  /// Progression en pourcentage
  double get progress => (currentDay / totalDays) * 100;

  /// Est-ce que le plan est terminé
  bool get isCompleted => currentDay >= totalDays;

  /// Obtenir le jour actuel
  ReadingPlanDay? get todayReading {
    try {
      return days.firstWhere((day) => day.dayNumber == currentDay);
    } catch (e) {
      return null;
    }
  }

  /// Copie avec modifications
  ReadingPlan copyWith({
    String? id,
    String? title,
    String? description,
    int? totalDays,
    int? currentDay,
    List<ReadingPlanDay>? days,
  }) {
    return ReadingPlan(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      totalDays: totalDays ?? this.totalDays,
      currentDay: currentDay ?? this.currentDay,
      days: days ?? this.days,
    );
  }

  /// Convertir en JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'totalDays': totalDays,
      'currentDay': currentDay,
      'days': days.map((d) => d.toJson()).toList(),
    };
  }

  /// Créer depuis JSON
  factory ReadingPlan.fromJson(Map<String, dynamic> json) {
    return ReadingPlan(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      totalDays: json['totalDays'] as int,
      currentDay: json['currentDay'] as int? ?? 1,
      days: (json['days'] as List)
          .map((d) => ReadingPlanDay.fromJson(d as Map<String, dynamic>))
          .toList(),
    );
  }
}

/// Modèle représentant un jour dans un plan de lecture
class ReadingPlanDay {
  final int dayNumber;
  final String title;
  final String content;
  final List<String> bibleReferences; // Ex: ["James 3:1-12", "Psalm 15"]
  final bool isCompleted;

  ReadingPlanDay({
    required this.dayNumber,
    required this.title,
    required this.content,
    required this.bibleReferences,
    this.isCompleted = false,
  });

  /// Copie avec modifications
  ReadingPlanDay copyWith({
    int? dayNumber,
    String? title,
    String? content,
    List<String>? bibleReferences,
    bool? isCompleted,
  }) {
    return ReadingPlanDay(
      dayNumber: dayNumber ?? this.dayNumber,
      title: title ?? this.title,
      content: content ?? this.content,
      bibleReferences: bibleReferences ?? this.bibleReferences,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  /// Convertir en JSON
  Map<String, dynamic> toJson() {
    return {
      'dayNumber': dayNumber,
      'title': title,
      'content': content,
      'bibleReferences': bibleReferences,
      'isCompleted': isCompleted,
    };
  }

  /// Créer depuis JSON
  factory ReadingPlanDay.fromJson(Map<String, dynamic> json) {
    return ReadingPlanDay(
      dayNumber: json['dayNumber'] as int,
      title: json['title'] as String,
      content: json['content'] as String,
      bibleReferences: (json['bibleReferences'] as List)
          .map((r) => r as String)
          .toList(),
      isCompleted: json['isCompleted'] as bool? ?? false,
    );
  }
}