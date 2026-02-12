import 'package:church_app/core/constants/colors.dart';
import 'package:church_app/core/widgets/text_item/semibold_title.dart';
import 'package:church_app/models/bible/reading_plan.dart';
import 'package:church_app/services/bible/bible_service.dart';
import 'package:flutter/material.dart';

class ReadingPlansScreen extends StatefulWidget {
  const ReadingPlansScreen({super.key});

  @override
  State<ReadingPlansScreen> createState() => _ReadingPlansScreenState();
}

class _ReadingPlansScreenState extends State<ReadingPlansScreen> {
  final BibleService _bibleService = BibleService();
  ReadingPlan? _currentPlan;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadPlan();
  }

  Future<void> _loadPlan() async {
    setState(() => _isLoading = true);
    
    try {
      final plan = await _bibleService.getReadingPlan('plan_1');
      setState(() {
        _currentPlan = plan;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  void _goToPreviousDay() {
    if (_currentPlan != null && _currentPlan!.currentDay > 1) {
      setState(() {
        _currentPlan = _currentPlan!.copyWith(
          currentDay: _currentPlan!.currentDay - 1,
        );
      });
    }
  }

  void _goToNextDay() {
    if (_currentPlan != null && _currentPlan!.currentDay < _currentPlan!.totalDays) {
      setState(() {
        _currentPlan = _currentPlan!.copyWith(
          currentDay: _currentPlan!.currentDay + 1,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_currentPlan == null) {
      return const Center(child: Text('No plan loaded'));
    }

    final currentDayReading = _currentPlan!.todayReading;
    if (currentDayReading == null) {
      return const Center(child: Text('No reading for today'));
    }

    return Column(
      children: [
        // Header avec navigation jour
        Container(
          padding: const EdgeInsets.all(20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: _currentPlan!.currentDay > 1 
                    ? _goToPreviousDay 
                    : null,
                icon: const Icon(Icons.chevron_left),
              ),
              
              Text(
                'Day ${_currentPlan!.currentDay}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              
              IconButton(
                onPressed: _currentPlan!.currentDay < _currentPlan!.totalDays 
                    ? _goToNextDay 
                    : null,
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),
        ),

        // Contenu
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              // Titre du jour
              SemiboldTitle(
                title: currentDayReading.title,
                size: 20,
              ),
              
              const SizedBox(height: 20),
              
              // Contenu
              Text(
                currentDayReading.content,
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.6,
                ),
              ),
              
              const SizedBox(height: 100),
            ],
          ),
        ),

        // Boutons de navigation
        Container(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              // Bouton précédent
              if (_currentPlan!.currentDay > 1)
                Expanded(
                  child: OutlinedButton(
                    onPressed: _goToPreviousDay,
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: const BorderSide(color: AppColors.primary),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.arrow_back, color: AppColors.primary),
                        SizedBox(width: 8),
                        Text(
                          'Previous',
                          style: TextStyle(color: AppColors.primary),
                        ),
                      ],
                    ),
                  ),
                ),
              
              if (_currentPlan!.currentDay > 1 && 
                  _currentPlan!.currentDay < _currentPlan!.totalDays)
                const SizedBox(width: 12),
              
              // Bouton suivant
              Expanded(
                child: ElevatedButton(
                  onPressed: _goToNextDay,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _currentPlan!.currentDay < _currentPlan!.totalDays
                            ? 'Devotional'
                            : 'Complete',
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}