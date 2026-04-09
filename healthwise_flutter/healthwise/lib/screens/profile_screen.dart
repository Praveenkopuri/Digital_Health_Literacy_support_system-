// ─────────────────────────────────────────────
// profile_screen.dart
// Shows user profile, progress, badges,
// and accessibility settings.
// ─────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants/app_constants.dart';
import '../services/app_state.dart';
import '../widgets/feature_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => _showSettingsDialog(context, state),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: [
            // ── Avatar + Name ───────────────────
            InfoCard(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                children: [
                  // Avatar circle
                  CircleAvatar(
                    radius: 36,
                    backgroundColor: AppColors.primaryLight,
                    child: Text(
                      state.userName.isNotEmpty
                          ? state.userName[0].toUpperCase()
                          : 'U',
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(state.userName, style: AppTextStyles.heading2),
                        const SizedBox(height: AppSpacing.xs),
                        // Progress bar
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: state.progress,
                            minHeight: 8,
                            backgroundColor: AppColors.primaryLight,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Progress: ${(state.progress * 100).toInt()}% Complete',
                          style: AppTextStyles.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // ── Stats Row ───────────────────────
            Row(
              children: [
                _ProfileStat(
                    label: 'Score',
                    value: '${state.quizScore}',
                    icon: Icons.star_rounded,
                    color: AppColors.warning),
                const SizedBox(width: AppSpacing.sm),
                _ProfileStat(
                    label: 'Lessons',
                    value:
                        '${state.completedLessons}/${state.totalLessons}',
                    icon: Icons.menu_book,
                    color: AppColors.primary),
                const SizedBox(width: AppSpacing.sm),
                _ProfileStat(
                    label: 'Badges',
                    value: '${state.earnedBadges.length}',
                    icon: Icons.emoji_events,
                    color: AppColors.accent),
              ],
            ),
            const SizedBox(height: AppSpacing.md),

            // ── Badges ──────────────────────────
            InfoCard(
              title: 'Badges Earned',
              child: state.earnedBadges.isEmpty
                  ? const Text('Complete quizzes to earn badges!',
                      style: AppTextStyles.body)
                  : Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.sm,
                      children: state.earnedBadges.map((badge) {
                        // Alternate badge colors
                        final idx = state.earnedBadges.indexOf(badge);
                        final colors = [
                          AppColors.warning,
                          AppColors.error,
                          AppColors.accent,
                          AppColors.primary,
                        ];
                        return BadgeChip(
                          label: badge,
                          color: colors[idx % colors.length],
                        );
                      }).toList(),
                    ),
            ),
            const SizedBox(height: AppSpacing.md),

            // ── Completed Lessons ────────────────
            InfoCard(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Completed Lessons',
                      style: AppTextStyles.heading3),
                  Text(
                    '${state.completedLessons} / ${state.totalLessons}',
                    style: AppTextStyles.heading3
                        .copyWith(color: AppColors.primary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // ── Accessibility Settings ───────────
            InfoCard(
              title: 'Accessibility',
              child: Column(
                children: [
                  // Language selector
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Language', style: AppTextStyles.label),
                      DropdownButton<String>(
                        value: state.selectedLanguage,
                        underline: const SizedBox(),
                        items: const [
                          DropdownMenuItem(
                              value: 'English', child: Text('English')),
                          DropdownMenuItem(
                              value: 'Hindi', child: Text('Hindi')),
                          DropdownMenuItem(
                              value: 'Tamil', child: Text('Tamil')),
                          DropdownMenuItem(
                              value: 'Telugu', child: Text('Telugu')),
                        ],
                        onChanged: (lang) {
                          if (lang != null) state.changeLanguage(lang);
                        },
                      ),
                    ],
                  ),
                  const Divider(),
                  // Large text toggle
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Large Text', style: AppTextStyles.label),
                          Text('Increase text size for readability',
                              style: AppTextStyles.bodySmall),
                        ],
                      ),
                      Switch(
                        value: state.largTextMode,
                        activeColor: AppColors.primary,
                        onChanged: state.toggleLargeText,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // ── About ────────────────────────────
            InfoCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('About HealthWise', style: AppTextStyles.heading3),
                  const SizedBox(height: AppSpacing.sm),
                  const Text(
                    'HealthWise is a Digital Health Literacy Support System designed to help you understand health information, verify facts, and make informed decisions.',
                    style: AppTextStyles.body,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'Version 1.0.0',
                    style: AppTextStyles.bodySmall
                        .copyWith(color: AppColors.textLight),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }

  void _showSettingsDialog(BuildContext context, AppState state) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Settings'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Change your display name:'),
            const SizedBox(height: 8),
            TextField(
              decoration: const InputDecoration(hintText: 'Enter your name'),
              onChanged: (val) {
                if (val.isNotEmpty) state.userName = val;
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              state.notifyListeners();
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}

// ── Profile Stat Card ─────────────────────────
class _ProfileStat extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _ProfileStat({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 4),
            Text(value,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: color,
                )),
            Text(label, style: AppTextStyles.bodySmall),
          ],
        ),
      ),
    );
  }
}
