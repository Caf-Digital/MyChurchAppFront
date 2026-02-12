import 'package:church_app/models/bible/bible_book.dart';
import 'package:church_app/models/bible/bible_chapter.dart';
import 'package:church_app/models/bible/bible_verse.dart';
import 'package:church_app/models/bible/reading_plan.dart';

/// Service pour récupérer les données bibliques
/// Version actuelle : Mock data
/// TODO: Remplacer par une vraie API Bible ou package
class BibleService {
  /// Versions disponibles
  static const List<String> availableVersions = [
    'NIV',
    'KJV',
    'ESV',
    'NLT',
    'NKJV',
  ];

  /// Récupérer un chapitre
  /// En production, ceci appellerait une API ou base de données
  Future<BibleChapter> getChapter({
    required String bookName,
    required int chapterNumber,
    String version = 'NIV',
  }) async {
    // Simuler un délai réseau
    await Future.delayed(const Duration(milliseconds: 500));

    // Données mockées pour James 3 (exemple du design)
    if (bookName == 'James' && chapterNumber == 3) {
      return BibleChapter(
        bookName: bookName,
        chapterNumber: chapterNumber,
        version: version,
        title: 'Taming the Tongue',
        verses: _getMockJames3Verses(),
      );
    }

    // Par défaut, retourner des versets génériques
    return BibleChapter(
      bookName: bookName,
      chapterNumber: chapterNumber,
      version: version,
      verses: _getGenericVerses(5), // 5 versets par défaut
    );
  }

  /// Récupérer tous les livres de la Bible
  List<BibleBook> getAllBooks() {
    return BibleBooks.all;
  }

  /// Récupérer les livres par testament
  List<BibleBook> getBooksByTestament(Testament testament) {
    return BibleBooks.getByTestament(testament);
  }

  /// Récupérer un plan de lecture
  Future<ReadingPlan> getReadingPlan(String planId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    return ReadingPlan(
      id: planId,
      title: 'New Testament in 30 Days',
      description: 'Read the entire New Testament in one month',
      totalDays: 30,
      currentDay: 4,
      days: _getMockPlanDays(),
    );
  }

  // ============ MOCK DATA ============

  List<BibleVerse> _getMockJames3Verses() {
    return [
      BibleVerse(
        number: 1,
        text: 'Not many of you should become teachers, my fellow believers, because you know that we who teach will be judged more strictly.',
        reference: 'James 3:1',
      ),
      BibleVerse(
        number: 2,
        text: 'We all stumble in many ways. Anyone who is never at fault in what they say is perfect, able to keep their whole body in check.',
        reference: 'James 3:2',
      ),
      BibleVerse(
        number: 3,
        text: 'When we put bits into the mouths of horses to make them obey us, we can turn the whole animal.',
        reference: 'James 3:3',
      ),
      BibleVerse(
        number: 4,
        text: 'Or take ships as an example. Although they are so large and are driven by strong winds, they are steered by a very small rudder wherever the pilot wants to go.',
        reference: 'James 3:4',
      ),
      BibleVerse(
        number: 5,
        text: 'Likewise, the tongue is a small part of the body, but it makes great boasts. Consider what a great forest is set on fire by a small spark.',
        reference: 'James 3:5',
      ),
      BibleVerse(
        number: 6,
        text: 'The tongue also is a fire, a world of evil among the parts of the body. It corrupts the whole body, sets the whole course of one\'s life on fire, and is itself set on fire by hell.',
        reference: 'James 3:6',
      ),
    ];
  }

  List<BibleVerse> _getGenericVerses(int count) {
    return List.generate(count, (index) {
      final verseNum = index + 1;
      return BibleVerse(
        number: verseNum,
        text: 'This is verse $verseNum of the chapter. In a real implementation, this would contain the actual Bible text from an API or database.',
        reference: 'Book $verseNum:$verseNum',
      );
    });
  }

  List<ReadingPlanDay> _getMockPlanDays() {
    return [
      ReadingPlanDay(
        dayNumber: 1,
        title: 'The Beginning',
        content: '''Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.

Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.

Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.''',
        bibleReferences: ['Genesis 1:1-10', 'John 1:1-5'],
        isCompleted: true,
      ),
      ReadingPlanDay(
        dayNumber: 2,
        title: 'Walking in Faith',
        content: '''Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.

Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.''',
        bibleReferences: ['Hebrews 11:1-6'],
        isCompleted: true,
      ),
      ReadingPlanDay(
        dayNumber: 3,
        title: 'Love One Another',
        content: '''Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident.''',
        bibleReferences: ['1 John 4:7-21'],
        isCompleted: true,
      ),
      ReadingPlanDay(
        dayNumber: 4,
        title: 'Believe',
        content: '''Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. consectetur adipiscing elit.

Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.

Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.''',
        bibleReferences: ['John 3:16', 'Romans 10:9'],
        isCompleted: false,
      ),
    ];
  }
}