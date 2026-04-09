// ─────────────────────────────────────────────
// local_data.dart
// All static/local data for the app.
// Lessons, quiz questions, health tips,
// misinformation keywords, trend data.
// ─────────────────────────────────────────────

import '../models/quiz_model.dart';
import '../models/lesson_model.dart';

class LocalData {
  LocalData._();

  // ── Daily Health Tips ─────────────────────
  static const List<String> healthTips = [
    'Drink 8 glasses of water daily!',
    'Take a 30-minute walk every day.',
    'Eat at least 5 portions of fruit & vegetables.',
    'Get 7–8 hours of sleep each night.',
    'Wash your hands for at least 20 seconds.',
    'Limit screen time before bed.',
    'Practice deep breathing for stress relief.',
  ];

  static String getDailyTip() {
    final day = DateTime.now().weekday - 1;
    return healthTips[day % healthTips.length];
  }

  // ── Lessons ───────────────────────────────
  static final List<LessonModel> lessons = [
    LessonModel(
      id: 'l1',
      title: 'Understanding Medical Terms',
      subtitle: 'Start Learning',
      icon: '🩺',
      content: '''
Medical terms can seem overwhelming, but most are built from Latin or Greek roots.

**Common Prefixes:**
• *Hyper-* means "above normal" (e.g., hypertension = high blood pressure)
• *Hypo-* means "below normal" (e.g., hypoglycemia = low blood sugar)
• *Brady-* means "slow" (e.g., bradycardia = slow heart rate)
• *Tachy-* means "fast" (e.g., tachycardia = fast heart rate)

**Common Suffixes:**
• *-itis* means inflammation (e.g., bronchitis = inflamed bronchi)
• *-ology* means the study of (e.g., cardiology = study of the heart)
• *-ectomy* means surgical removal (e.g., appendectomy)

**Key Terms to Know:**
• **Diagnosis** – identifying a disease from symptoms
• **Prognosis** – predicted outcome of a disease
• **Chronic** – long-lasting condition
• **Acute** – sudden, short-term condition

Understanding these building blocks helps you communicate better with healthcare providers and understand your medical records.
      ''',
    ),
    LessonModel(
      id: 'l2',
      title: 'How to Read Prescriptions',
      subtitle: 'Start Learning',
      icon: '💊',
      content: '''
Prescriptions contain important instructions. Here is how to read them correctly.

**Parts of a Prescription:**
• **Rx** – Latin abbreviation meaning "take thou"
• **Drug name** – generic or brand name of the medication
• **Dose** – how much of the drug to take
• **Route** – how to take it (oral, topical, injection)
• **Frequency** – how often to take it

**Common Abbreviations:**
• *OD* = once daily
• *BD* = twice daily
• *TDS* = three times a day
• *QID* = four times a day
• *PRN* = as needed
• *AC* = before meals
• *PC* = after meals
• *HS* = at bedtime

**Safety Tips:**
✓ Always complete the full course of antibiotics
✓ Never share prescription medications
✓ Store medications as directed (some need refrigeration)
✓ Check expiry dates before taking any medicine
✓ Ask your pharmacist if you have questions
      ''',
    ),
    LessonModel(
      id: 'l3',
      title: 'Using Health Apps Safely',
      subtitle: 'Start Learning',
      icon: '📱',
      content: '''
Health apps can be helpful tools, but they come with risks too.

**Benefits of Health Apps:**
• Track fitness, sleep, and nutrition
• Set medication reminders
• Monitor chronic conditions
• Access reliable health information

**Red Flags to Watch For:**
⚠ Apps that claim to diagnose diseases
⚠ Apps asking for unnecessary personal data
⚠ No clear privacy policy
⚠ Promises of miracle cures
⚠ No medical professional involvement

**Choosing a Safe App:**
• Look for apps approved or recommended by health authorities
• Check user reviews and developer credibility
• Ensure data is encrypted and not sold to third parties
• Prefer apps linked to reputable hospitals or organizations

**Remember:**
Health apps support your wellness but do NOT replace professional medical advice. Always consult a doctor for diagnosis and treatment decisions.
      ''',
    ),
    LessonModel(
      id: 'l4',
      title: 'Identifying Fake Health News',
      subtitle: 'Start Learning',
      icon: '🔍',
      content: '''
Fake health news spreads faster than facts. Here is how to protect yourself.

**Warning Signs of Fake Health News:**
• Claims seem too good or too scary to be true
• No author or credentials listed
• Uses emotional language designed to frighten or excite
• Cites "anonymous experts" or "secret studies"
• Encourages sharing urgently

**How to Fact-Check:**
1. Search for the claim on trusted sites (WHO, CDC, NHS)
2. Look for multiple credible sources saying the same thing
3. Check the date – old articles may be shared out of context
4. Use fact-checking websites like Snopes or FactCheck.org
5. Ask a healthcare professional

**Trusted Health Sources:**
🌐 World Health Organization – who.int
🌐 Centers for Disease Control – cdc.gov
🌐 National Health Service – nhs.uk
🌐 National Institutes of Health – nih.gov

**Your Responsibility:**
Before sharing health information online, pause and verify. Sharing misinformation, even unintentionally, can harm others.
      ''',
    ),
    LessonModel(
      id: 'l5',
      title: 'Understanding Blood Pressure',
      subtitle: 'Start Learning',
      icon: '❤️',
      content: '''
Blood pressure is one of the most important health indicators.

**What is Blood Pressure?**
Blood pressure measures the force of blood pushing against artery walls. It is recorded as two numbers:
• **Systolic** (top number) – pressure when heart beats
• **Diastolic** (bottom number) – pressure when heart rests

**Blood Pressure Ranges:**
| Category | Systolic | Diastolic |
|----------|----------|-----------|
| Normal | Below 120 | Below 80 |
| Elevated | 120–129 | Below 80 |
| High Stage 1 | 130–139 | 80–89 |
| High Stage 2 | 140+ | 90+ |
| Crisis | 180+ | 120+ |

**Keeping BP Healthy:**
✓ Exercise regularly (30 min/day)
✓ Reduce salt intake
✓ Maintain a healthy weight
✓ Limit alcohol
✓ Quit smoking
✓ Manage stress

**Monitoring Tips:**
Sit quietly for 5 minutes before measuring. Measure at the same time each day. Keep a log to share with your doctor.
      ''',
    ),
  ];

  // ── Quiz Questions ─────────────────────────
  static final List<QuizQuestion> quizQuestions = [
    QuizQuestion(
      id: 'q1',
      question: "What does 'BP' stand for in medical terms?",
      options: ['Blood Pressure', 'Brain Power', 'Body Pulse', 'Blood Pulse'],
      correctIndex: 0,
      explanation:
          'BP stands for Blood Pressure – the force of blood against artery walls.',
    ),
    QuizQuestion(
      id: 'q2',
      question: "Which prefix means 'above normal'?",
      options: ['Hypo-', 'Brady-', 'Hyper-', 'Tachy-'],
      correctIndex: 2,
      explanation:
          'Hyper- means above normal (e.g., hypertension = high blood pressure).',
    ),
    QuizQuestion(
      id: 'q3',
      question: "What does 'OD' mean on a prescription?",
      options: [
        'On Demand',
        'Once Daily',
        'Over Dose',
        'Only at Dawn',
      ],
      correctIndex: 1,
      explanation: 'OD (omni die) means once daily in prescription shorthand.',
    ),
    QuizQuestion(
      id: 'q4',
      question: 'Which of these is a trusted health information source?',
      options: [
        'Random social media posts',
        'Anonymous blog articles',
        'WHO (World Health Organization)',
        'Celebrity endorsements',
      ],
      correctIndex: 2,
      explanation:
          'The WHO (who.int) is a globally trusted source for health information.',
    ),
    QuizQuestion(
      id: 'q5',
      question: 'What is a normal blood pressure reading?',
      options: [
        '140/90 mmHg',
        '120/80 mmHg',
        '160/100 mmHg',
        '90/60 mmHg',
      ],
      correctIndex: 1,
      explanation:
          'A normal BP is below 120/80 mmHg. Above this may indicate risk.',
    ),
    QuizQuestion(
      id: 'q6',
      question: "The suffix '-itis' in a medical term means?",
      options: [
        'Removal of',
        'Study of',
        'Inflammation of',
        'Relating to blood',
      ],
      correctIndex: 2,
      explanation:
          '-itis means inflammation. E.g., bronchitis = inflamed bronchi.',
    ),
    QuizQuestion(
      id: 'q7',
      question:
          'What should you do before sharing health news on social media?',
      options: [
        'Share immediately if it sounds important',
        'Verify with trusted sources first',
        'Ask friends if they have heard it too',
        'Nothing – sharing is caring',
      ],
      correctIndex: 1,
      explanation:
          'Always verify health claims with trusted sources before sharing to avoid spreading misinformation.',
    ),
  ];

  // ── Misinformation Keywords ────────────────
  // Simple keyword-based checker.
  // Returns 'warning', 'safe', or 'neutral'.
  static const List<String> misinformationKeywords = [
    'miracle cure',
    'doctors don\'t want you to know',
    'guaranteed to cure',
    'secret remedy',
    'big pharma hiding',
    'banned by government',
    '100% natural cure',
    'detox your liver overnight',
    'cure cancer naturally',
    'vaccine causes autism',
    'this fruit destroys',
    'instant weight loss',
    'melt fat overnight',
    'ancient secret',
    'forbidden cure',
    'reverse diabetes permanently',
  ];

  static const List<String> safeKeywords = [
    'who.int',
    'cdc.gov',
    'nhs.uk',
    'nih.gov',
    'according to doctors',
    'clinical trial',
    'peer reviewed',
    'consult your doctor',
    'published study',
    'medical journal',
  ];

  /// Returns: 'warning', 'safe', or 'neutral'
  static String checkMisinformation(String text) {
    final lower = text.toLowerCase();
    for (final kw in misinformationKeywords) {
      if (lower.contains(kw)) return 'warning';
    }
    for (final kw in safeKeywords) {
      if (lower.contains(kw)) return 'safe';
    }
    return 'neutral';
  }

  // ── Health Trends Data ─────────────────────
  static const List<Map<String, dynamic>> barChartData = [
    {'year': '2020', 'value': 38.0},
    {'year': '2021', 'value': 42.0},
    {'year': '2022', 'value': 55.0},
    {'year': '2023', 'value': 60.0},
    {'year': '2024', 'value': 70.0},
  ];

  static const List<Map<String, dynamic>> pieChartData = [
    {'label': 'Diabetes', 'value': 55.0, 'color': 0xFF4CAF50},
    {'label': 'Mental Health', 'value': 35.0, 'color': 0xFF29B6F6},
    {'label': 'Other', 'value': 10.0, 'color': 0xFFEEEEEE},
  ];

  static const List<String> keyInsights = [
    'Diabetes cases up by 15%',
    'Mental health awareness rising',
    'Mobile health app usage doubled',
    'Preventive care visits increasing',
  ];
}
