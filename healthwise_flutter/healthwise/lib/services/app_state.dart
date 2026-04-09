// ─────────────────────────────────────────────
// app_state.dart
// Simple app-wide state using ChangeNotifier.
// Tracks: quiz score, completed lessons,
// large-text mode, earned badges.
// ─────────────────────────────────────────────

import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
  // ── User profile ─────────────────────────
  String userName = 'Anila';
  int quizScore = 10;
  int completedLessons = 4;
  int totalLessons = 5;
  bool largTextMode = false;
  String selectedLanguage = 'English';

  // ── Badges ───────────────────────────────
  List<String> earnedBadges = ['Health Beginner', 'Quiz Master'];

  // ── Progress (0.0 – 1.0) ─────────────────
  double get progress => completedLessons / totalLessons;

  // ── Quiz state ───────────────────────────
  int currentQuizScore = 0;

  void addQuizPoints(int points) {
    quizScore += points;
    currentQuizScore += points;
    _checkAndAwardBadges();
    notifyListeners();
  }

  void resetCurrentQuiz() {
    currentQuizScore = 0;
    notifyListeners();
  }

  void completeLesson() {
    if (completedLessons < totalLessons) {
      completedLessons++;
      _checkAndAwardBadges();
      notifyListeners();
    }
  }

  // ── Accessibility ────────────────────────
  void toggleLargeText(bool value) {
    largTextMode = value;
    notifyListeners();
  }

  void changeLanguage(String lang) {
    selectedLanguage = lang;
    notifyListeners();
  }

  // ── Internal helpers ─────────────────────
  void _checkAndAwardBadges() {
    if (quizScore >= 20 && !earnedBadges.contains('Quiz Expert')) {
      earnedBadges.add('Quiz Expert');
    }
    if (completedLessons >= totalLessons &&
        !earnedBadges.contains('Health Scholar')) {
      earnedBadges.add('Health Scholar');
    }
  }

  bool hasBadge(String badge) => earnedBadges.contains(badge);
}
