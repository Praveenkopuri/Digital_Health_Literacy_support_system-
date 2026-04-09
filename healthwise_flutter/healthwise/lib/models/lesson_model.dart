// ─────────────────────────────────────────────
// lesson_model.dart
// Data model for a health lesson / topic.
// ─────────────────────────────────────────────

class LessonModel {
  final String id;
  final String title;
  final String subtitle;
  final String icon;       // emoji icon
  final String content;    // markdown-style rich text

  const LessonModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.content,
  });
}
