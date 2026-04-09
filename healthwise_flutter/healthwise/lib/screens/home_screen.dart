// ─────────────────────────────────────────────
// home_screen.dart
// Main landing screen with greeting, search bar,
// feature grid, daily tip, and quick access.
// ─────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants/app_constants.dart';
import '../services/app_state.dart';
import '../services/local_data.dart';
import '../widgets/feature_card.dart';
import 'learn_screen.dart';
import 'quiz_screen.dart';
import 'misinformation_screen.dart';
import 'health_trends_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final tip = LocalData.getDailyTip();

    // Respect large text mode from AppState
    final titleStyle = state.largTextMode
        ? AppTextStyles.heading1Large
        : AppTextStyles.heading1;
    final bodyStyle =
        state.largTextMode ? AppTextStyles.bodyLarge : AppTextStyles.body;

    return Scaffold(
      // ── App Bar ──────────────────────────────
      appBar: AppBar(
        title: const Text('HealthWise',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () => _showNotificationSnackBar(context),
          ),
          IconButton(
            icon: const Icon(Icons.location_on_outlined),
            onPressed: () {},
          ),
        ],
      ),

      // ── Body ─────────────────────────────────
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting
            Text('Welcome to HealthWise, ${state.userName}!',
                style: titleStyle),
            const SizedBox(height: AppSpacing.xs),
            Text('Your health knowledge journey starts today.', style: bodyStyle),
            const SizedBox(height: AppSpacing.md),

            // Search bar
            TextField(
              decoration: const InputDecoration(
                hintText: 'Search Health Topics...',
                prefixIcon: Icon(Icons.search, color: AppColors.textLight),
              ),
              onChanged: (val) {
                // Navigate to Learn screen when user types
                if (val.isNotEmpty) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => LearnScreen(initialSearch: val),
                    ),
                  );
                }
              },
            ),
            const SizedBox(height: AppSpacing.lg),

            // ── 2×2 Feature Grid ──────────────────
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: AppSpacing.md,
              mainAxisSpacing: AppSpacing.md,
              childAspectRatio: 1.3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                FeatureCard(
                  title: 'Learn Basics',
                  emoji: '📚',
                  backgroundColor: AppColors.accent,
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const LearnScreen())),
                ),
                FeatureCard(
                  title: 'Take Quiz',
                  emoji: '🧠',
                  backgroundColor: AppColors.primary,
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const QuizScreen())),
                ),
                FeatureCard(
                  title: 'Check Misinformation',
                  emoji: '🔍',
                  backgroundColor: AppColors.error,
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const MisinformationScreen())),
                ),
                FeatureCard(
                  title: 'Health Trends',
                  emoji: '📈',
                  backgroundColor: const Color(0xFF00ACC1),
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const HealthTrendsScreen())),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),

            // ── Daily Health Tip ──────────────────
            DailyTipCard(tip: tip),
            const SizedBox(height: AppSpacing.lg),

            // ── Quick Stats ───────────────────────
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    label: 'Quiz Score',
                    value: '${state.quizScore}',
                    icon: Icons.star_rounded,
                    color: AppColors.warning,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: _StatCard(
                    label: 'Lessons Done',
                    value:
                        '${state.completedLessons}/${state.totalLessons}',
                    icon: Icons.check_circle_outline,
                    color: AppColors.accent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
          ],
        ),
      ),
    );
  }

  void _showNotificationSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('No new notifications'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}

// ── Mini Stat Card ────────────────────────────
class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.card),
        boxShadow: AppShadows.card,
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(width: AppSpacing.sm),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value,
                  style: AppTextStyles.heading2.copyWith(color: color)),
              Text(label, style: AppTextStyles.bodySmall),
            ],
          ),
        ],
      ),
    );
  }
}
