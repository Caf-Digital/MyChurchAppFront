import 'package:church_app/core/widgets/text_item/semibold_title.dart';
import 'package:church_app/features/bible/read/details/chapter_navigation.dart';
import 'package:church_app/features/bible/read/details/verset_action_bar.dart';
import 'package:church_app/features/bible/read/details/verset_text_widget.dart';
import 'package:church_app/features/bible/read/widget/book_selector.dart';
import 'package:church_app/features/bible/read/widget/chapter_selector.dart';
import 'package:church_app/features/bible/read/widget/version_selector.dart';
import 'package:church_app/models/bible/bible_book.dart';
import 'package:church_app/models/bible/bible_chapter.dart';
import 'package:church_app/services/bible/bible_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BibleReaderScreen extends StatefulWidget {
  const BibleReaderScreen({super.key});

  @override
  State<BibleReaderScreen> createState() => _BibleReaderScreenState();
}

class _BibleReaderScreenState extends State<BibleReaderScreen> {
  final BibleService _bibleService = BibleService();
  
  // État
  String _selectedBook = 'James';
  int _selectedChapter = 3;
  String _selectedVersion = 'NIV';
  BibleChapter? _currentChapter;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadChapter();
  }

  Future<void> _loadChapter() async {
    setState(() => _isLoading = true);
    
    try {
      final chapter = await _bibleService.getChapter(
        bookName: _selectedBook,
        chapterNumber: _selectedChapter,
        version: _selectedVersion,
      );
      
      setState(() {
        _currentChapter = chapter;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      // Gérer l'erreur
    }
  }

  void _onBookChanged(String newBook) {
    setState(() {
      _selectedBook = newBook;
      _selectedChapter = 1; // Reset au chapitre 1
    });
    _loadChapter();
  }

  void _onChapterChanged(int newChapter) {
    setState(() => _selectedChapter = newChapter);
    _loadChapter();
  }

  void _onVersionChanged(String newVersion) {
    setState(() => _selectedVersion = newVersion);
    _loadChapter();
  }

  void _goToPreviousChapter() {
    if (_selectedChapter > 1) {
      _onChapterChanged(_selectedChapter - 1);
    }
  }

  void _goToNextChapter() {
    final book = BibleBooks.getByName(_selectedBook);
    if (book != null && _selectedChapter < book.chapterCount) {
      _onChapterChanged(_selectedChapter + 1);
    }
  }

  void _onSaveVerse() {
    // TODO: Implémenter sauvegarde
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Verse saved!')),
    );
  }

  void _onNoteVerse() {
    // TODO: Ouvrir dialogue de note
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add note (à implémenter)')),
    );
  }

  void _onCopyVerse() {
    // TODO: Copier le verset sélectionné
    Clipboard.setData(const ClipboardData(text: 'Verset copié'));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Verse copied to clipboard!')),
    );
  }

  void _onHighlightVerse(String color) {
    // TODO: Surligner le verset
    debugPrint('Highlight with color: $color');
  }

  @override
  Widget build(BuildContext context) {
    final book = BibleBooks.getByName(_selectedBook);
    final bookNames = BibleBooks.all.map((b) => b.name).toList();

    return Column(
      children: [
        // Sélecteurs
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BookSelector(
                selectedBook: _selectedBook,
                books: bookNames,
                onChanged: _onBookChanged,
              ),
              
              ChapterSelector(
                selectedChapter: _selectedChapter,
                maxChapters: book?.chapterCount ?? 1,
                onChanged: _onChapterChanged,
              ),
              
              VersionSelector(
                selectedVersion: _selectedVersion,
                versions: BibleService.availableVersions,
                onChanged: _onVersionChanged,
              ),
            ],
          ),
        ),

        // Navigation chapitre
        ChapterNavigation(
          bookName: _selectedBook,
          chapter: _selectedChapter,
          onPrevious: _selectedChapter > 1 ? _goToPreviousChapter : null,
          onNext: (book != null && _selectedChapter < book.chapterCount) 
              ? _goToNextChapter 
              : null,
        ),

        // Versets
        Expanded(
          child: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _currentChapter == null
                  ? const Center(child: Text('No chapter loaded'))
                  : ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        // Titre du chapitre
                        if (_currentChapter!.title != null) ...[
                          SemiboldTitle(
                            title: _currentChapter!.title!,
                            size: 18,
                          ),
                          const SizedBox(height: 20),
                        ],

                        // Versets
                        ..._currentChapter!.verses.map((verse) {
                          return VerseTextWidget(
                            verseNumber: verse.number,
                            verseText: verse.text,
                            isHighlighted: verse.isHighlighted,
                            highlightColor: verse.highlightColor,
                            onTap: () {
                              debugPrint('Verse ${verse.number} tapped');
                            },
                            onLongPress: () {
                              debugPrint('Verse ${verse.number} long pressed');
                            },
                          );
                        }),

                        const SizedBox(height: 80),
                        
                        // Référence du chapitre
                        Center(
                          child: Text(
                            '${_currentChapter!.bookName} ${_currentChapter!.chapterNumber}:${_currentChapter!.verseCount}',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 80), // Espace pour la barre d'actions
                      ],
                    ),
        ),

        // Barre d'actions
        VerseActionsBar(
          onSave: _onSaveVerse,
          onNote: _onNoteVerse,
          onCopy: _onCopyVerse,
          onHighlight: _onHighlightVerse,
        ),
      ],
    );
  }
}