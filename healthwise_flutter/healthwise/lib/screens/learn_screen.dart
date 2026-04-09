// ─────────────────────────────────────────────
// learn_screen.dart
// Displays a searchable list of health lessons.
// Tapping a lesson opens LearnDetailScreen.
// ─────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants/app_constants.dart';
import '../models/lesson_model.dart';
import '../services/app_state.dart';
import '../services/local_data.dart';
import '../widgets/feature_card.dart';

// ── Learn Screen ──────────────────────────────
class LearnScreen extends StatefulWidget {
  final String? initialSearch;

  const LearnScreen({super.key, this.initialSearch});

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  late final TextEditingController _searchController;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _query = widget.initialSearch ?? '';
    _searchController = TextEditingController(text: _query);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<LessonModel> get _filteredLessons {
    if (_query.isEmpty) return LocalData.lessons;
    return LocalData.lessons
        .where((l) =>
            l.title.toLowerCase().contains(_query.toLowerCase()) ||
            l.content.toLowerCase().contains(_query.toLowerCase()))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Learn Health Topics'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => _searchController.clear(),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                hintText: 'Search Topics...',
                prefixIcon: Icon(Icons.search, color: AppColors.textLight),
              ),
              onChanged: (val) => setState(() => _query = val),
            ),
          ),

          // Lesson list
          Expanded(
            child: _filteredLessons.isEmpty
                ? const Center(
                    child: Text(
                      'No topics found.',
                      style: AppTextStyles.body,
                    ),
                  )
                : ListView.builder(
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                    itemCount: _filteredLessons.length,
                    itemBuilder: (context, i) {
                      final lesson = _filteredLessons[i];
                      return LessonCard(
                        title: lesson.title,
                        subtitle: lesson.subtitle,
                        emoji: lesson.icon,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                LearnDetailScreen(lesson: lesson),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ── Learn Detail Screen ───────────────────────
class LearnDetailScreen extends StatefulWidget {
  final LessonModel lesson;

  const LearnDetailScreen({super.key, required this.lesson});

  @override
  State<LearnDetailScreen> createState() => _LearnDetailScreenState();
}

class _LearnDetailScreenState extends State<LearnDetailScreen> {
  bool _completed = false;

  @override
  Widget build(BuildContext context) {
    final state = context.read<AppState>();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lesson.title,
            style: const TextStyle(fontSize: 16)),
        leading: const BackButton(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
              child: Column(
                children: [
                  Text(widget.lesson.icon,
                      style: const TextStyle(fontSize: 48)),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    widget.lesson.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Content (rendered as plain text with basic formatting)
            _buildContent(widget.lesson.content),
            const SizedBox(height: AppSpacing.xl),

            // Complete button
            if (!_completed)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    state.completeLesson();
                    setState(() => _completed = true);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content:
                            Text('🎉 Lesson complete! Great job!'),
                        backgroundColor: AppColors.accent,
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Mark as Complete'),
                ),
              )
            else
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.accent.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(color: AppColors.accent),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.check_circle, color: AppColors.accent),
                    SizedBox(width: 8),
                    Text('Lesson Completed!',
                        style: TextStyle(
                          color: AppColors.accent,
                          fontWeight: FontWeight.bold,
                        )),
                  ],
                ),
              ),
            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }

  // Simple content renderer: handles **bold** and bullet points
  Widget _buildContent(String content) {
    final lines = content.trim().split('\n');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: lines.map((line) {
        final trimmed = line.trim();

        if (trimmed.isEmpty) return const SizedBox(height: AppSpacing.sm);

        // Bold heading (starts with **)
        if (trimmed.startsWith('**') && trimmed.endsWith('**')) {
          return Padding(
            padding: const EdgeInsets.only(top: AppSpacing.md, bottom: 4),
            child: Text(
              trimmed.replaceAll('**', ''),
              style: AppTextStyles.heading3,
            ),
          );
        }

        // Bullet point
        if (trimmed.startsWith('•') || trimmed.startsWith('✓') || trimmed.startsWith('⚠')) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(width: 8),
                Text(
                  trimmed.substring(0, 1),
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildInlineText(trimmed.substring(1).trim()),
                ),
              ],
            ),
          );
        }

        // Numbered list
        if (RegExp(r'^\d+\.').hasMatch(trimmed)) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 6, left: 8),
            child: _buildInlineText(trimmed),
          );
        }

        // Normal paragraph
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: _buildInlineText(trimmed),
        );
      }).toList(),
    );
  }

  // Handles *italic* and **bold** inline formatting
  Widget _buildInlineText(String text) {
    return Text(
      text.replaceAll('**', '').replaceAll('*', ''),
      style: AppTextStyles.body.copyWith(height: 1.5),
    );
  }
}
