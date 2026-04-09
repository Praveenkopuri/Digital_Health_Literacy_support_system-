// ─────────────────────────────────────────────
// quiz_screen.dart
// Multi-question quiz with:
//   - Progress bar
//   - 4 radio options
//   - Correct/wrong feedback
//   - Score tracking via AppState
//   - Result screen at end
// ─────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants/app_constants.dart';
import '../models/quiz_model.dart';
import '../services/app_state.dart';
import '../services/local_data.dart';
import '../widgets/custom_button.dart';

// ── Quiz Screen ───────────────────────────────
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final List<QuizQuestion> _questions = LocalData.quizQuestions;

  int _currentIndex = 0;
  int? _selectedOption;   // null = not answered yet
  bool _answered = false;
  int _score = 0;
  bool _quizFinished = false;

  QuizQuestion get _current => _questions[_currentIndex];

  // Called when user taps an option
  void _selectOption(int index) {
    if (_answered) return; // prevent changing answer
    setState(() {
      _selectedOption = index;
      _answered = true;
      if (_current.isCorrect(index)) {
        _score++;
      }
    });
  }

  // Move to next question or end quiz
  void _next(AppState state) {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
        _answered = false;
      });
    } else {
      // Quiz finished – award points
      state.addQuizPoints(_score * 2);
      setState(() => _quizFinished = true);
    }
  }

  void _restartQuiz(AppState state) {
    state.resetCurrentQuiz();
    setState(() {
      _currentIndex = 0;
      _selectedOption = null;
      _answered = false;
      _score = 0;
      _quizFinished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();

    if (_quizFinished) {
      return _ResultScreen(
        score: _score,
        total: _questions.length,
        onRestart: () => _restartQuiz(state),
      );
    }

    final progress = (_currentIndex + 1) / _questions.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Quiz'),
        automaticallyImplyLeading: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.md),
            child: Center(
              child: Text(
                'Score: $_score',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Progress bar
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor: AppColors.primaryLight,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  '${_currentIndex + 1} of ${_questions.length}',
                  style: AppTextStyles.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),

            // Question card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadius.card),
                boxShadow: AppShadows.card,
              ),
              child: Text(
                'Question ${_currentIndex + 1} of ${_questions.length}',
                style:
                    AppTextStyles.bodySmall.copyWith(color: AppColors.primary),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadius.card),
                boxShadow: AppShadows.card,
              ),
              child: Text(
                _current.question,
                style: AppTextStyles.heading2,
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // Answer options
            Expanded(
              child: ListView.builder(
                itemCount: _current.options.length,
                itemBuilder: (context, i) =>
                    _OptionTile(
                  label: _current.options[i],
                  index: i,
                  selectedIndex: _selectedOption,
                  correctIndex: _answered ? _current.correctIndex : null,
                  onTap: () => _selectOption(i),
                ),
              ),
            ),

            // Explanation (shown after answering)
            if (_answered)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.md),
                margin: const EdgeInsets.only(bottom: AppSpacing.md),
                decoration: BoxDecoration(
                  color: _current.isCorrect(_selectedOption!)
                      ? AppColors.accent.withOpacity(0.1)
                      : AppColors.error.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(
                    color: _current.isCorrect(_selectedOption!)
                        ? AppColors.accent
                        : AppColors.error,
                  ),
                ),
                child: Text(
                  _current.explanation,
                  style: AppTextStyles.body,
                ),
              ),

            // Next button
            if (_answered)
              CustomButton(
                label: _currentIndex < _questions.length - 1
                    ? 'Next'
                    : 'See Results',
                width: double.infinity,
                onPressed: () => _next(state),
                icon: Icons.arrow_forward,
              ),
            const SizedBox(height: AppSpacing.md),
          ],
        ),
      ),
    );
  }
}

// ── Option Tile ───────────────────────────────
class _OptionTile extends StatelessWidget {
  final String label;
  final int index;
  final int? selectedIndex;
  final int? correctIndex; // non-null means question was answered
  final VoidCallback onTap;

  const _OptionTile({
    required this.label,
    required this.index,
    required this.selectedIndex,
    required this.correctIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Determine tile appearance based on answer state
    Color borderColor = AppColors.divider;
    Color bgColor = AppColors.surface;
    Widget? trailingIcon;

    if (correctIndex != null) {
      if (index == correctIndex) {
        borderColor = AppColors.accent;
        bgColor = AppColors.accent.withOpacity(0.08);
        trailingIcon = const Icon(Icons.check_circle, color: AppColors.accent);
      } else if (index == selectedIndex) {
        borderColor = AppColors.error;
        bgColor = AppColors.error.withOpacity(0.08);
        trailingIcon = const Icon(Icons.cancel, color: AppColors.error);
      }
    } else if (index == selectedIndex) {
      borderColor = AppColors.primary;
      bgColor = AppColors.primaryLight.withOpacity(0.3);
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.sm),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: borderColor, width: 1.5),
          boxShadow: AppShadows.card,
        ),
        child: Row(
          children: [
            // Radio circle
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: borderColor, width: 2),
                color: index == selectedIndex ? borderColor : Colors.white,
              ),
              child: index == selectedIndex
                  ? const Center(
                      child: Icon(Icons.circle, size: 10, color: Colors.white))
                  : null,
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(label, style: AppTextStyles.label),
            ),
            if (trailingIcon != null) trailingIcon,
          ],
        ),
      ),
    );
  }
}

// ── Result Screen ─────────────────────────────
class _ResultScreen extends StatelessWidget {
  final int score;
  final int total;
  final VoidCallback onRestart;

  const _ResultScreen({
    required this.score,
    required this.total,
    required this.onRestart,
  });

  String get _message {
    final pct = score / total;
    if (pct == 1.0) return '🏆 Perfect Score! You are a Health Expert!';
    if (pct >= 0.7) return '🎉 Great job! Keep learning!';
    if (pct >= 0.5) return '👍 Good effort! Review the topics and try again.';
    return '📚 Keep studying – you will do better next time!';
  }

  Color get _scoreColor {
    final pct = score / total;
    if (pct >= 0.7) return AppColors.accent;
    if (pct >= 0.5) return AppColors.warning;
    return AppColors.error;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Results'),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Score circle
              Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _scoreColor.withOpacity(0.1),
                  border: Border.all(color: _scoreColor, width: 4),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '$score/$total',
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                        color: _scoreColor,
                      ),
                    ),
                    Text('Score', style: AppTextStyles.body),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              Text(
                _message,
                textAlign: TextAlign.center,
                style: AppTextStyles.heading2,
              ),
              const SizedBox(height: AppSpacing.md),

              Text(
                'You earned ${score * 2} points!',
                style: AppTextStyles.body
                    .copyWith(color: AppColors.warning, fontSize: 16),
              ),
              const SizedBox(height: AppSpacing.xl),

              // Action buttons
              CustomButton(
                label: 'Try Again',
                width: double.infinity,
                onPressed: onRestart,
                icon: Icons.refresh,
              ),
              const SizedBox(height: AppSpacing.md),
              CustomButton(
                label: 'Back to Home',
                width: double.infinity,
                isOutlined: true,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
