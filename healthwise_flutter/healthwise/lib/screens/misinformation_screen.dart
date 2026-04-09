// ─────────────────────────────────────────────
// misinformation_screen.dart
// Keyword-based health misinformation checker.
// User pastes health claim → app gives verdict:
//   ⚠ Warning / ✓ Likely Safe / ℹ Neutral
// ─────────────────────────────────────────────

import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '../services/local_data.dart';
import '../widgets/custom_button.dart';

class MisinformationScreen extends StatefulWidget {
  const MisinformationScreen({super.key});

  @override
  State<MisinformationScreen> createState() => _MisinformationScreenState();
}

class _MisinformationScreenState extends State<MisinformationScreen> {
  final TextEditingController _controller = TextEditingController();
  String? _result; // 'warning', 'safe', 'neutral', or null

  void _checkClaim() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _result = LocalData.checkMisinformation(text);
    });
  }

  void _clear() {
    _controller.clear();
    setState(() => _result = null);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Misinformation Checker'),
        leading: const BackButton(),
        actions: [
          IconButton(
            icon: const Icon(Icons.chat_bubble_outline),
            onPressed: () => _showHelpDialog(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Info banner
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(AppRadius.card),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: AppColors.primary),
                  SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      'Paste a health claim you found online and we will help you evaluate it.',
                      style:
                          TextStyle(color: AppColors.primary, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Input area
            const Text('Enter the health info you found online...',
                style: AppTextStyles.label),
            const SizedBox(height: AppSpacing.sm),
            TextField(
              controller: _controller,
              maxLines: 4,
              decoration: InputDecoration(
                hintText:
                    'e.g. "This miracle cure destroys diabetes overnight..."',
                alignLabelWithHint: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // Action buttons
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    label: 'Check',
                    onPressed: _checkClaim,
                    icon: Icons.search,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                OutlinedButton(
                  onPressed: _clear,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        vertical: 14, horizontal: 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                  ),
                  child: const Text('Clear'),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),

            // Result
            if (_result != null) _buildResult(_result!),

            const SizedBox(height: AppSpacing.lg),

            // Trusted sources
            const Text('Check these sources:', style: AppTextStyles.heading3),
            const SizedBox(height: AppSpacing.sm),
            _SourceTile(
              name: 'WHO – World Health Organization',
              url: 'https://www.who.int',
              logoText: '🌐',
            ),
            _SourceTile(
              name: 'Centers for Disease Control',
              url: 'https://www.cdc.gov',
              logoText: 'CDC',
            ),
            _SourceTile(
              name: 'National Health Service',
              url: 'https://www.nhs.uk',
              logoText: 'NHS',
            ),
          ],
        ),
      ),
    );
  }

  // ── Result Banner ─────────────────────────
  Widget _buildResult(String result) {
    switch (result) {
      case 'warning':
        return _ResultBanner(
          icon: Icons.warning_amber_rounded,
          color: AppColors.warning,
          title: 'Warning: This could be misleading.',
          message: 'This text contains phrases commonly found in health misinformation. Please verify with trusted sources before believing or sharing.',
        );
      case 'safe':
        return _ResultBanner(
          icon: Icons.check_circle_outline,
          color: AppColors.accent,
          title: 'Looks Reliable',
          message: 'This text references trusted sources or uses evidence-based language. Still, always confirm from official health websites.',
        );
      default:
        return _ResultBanner(
          icon: Icons.help_outline,
          color: AppColors.primary,
          title: 'Neutral – Could Not Determine',
          message: 'We could not classify this claim automatically. Please cross-check it with WHO, CDC, or NHS for accurate information.',
        );
    }
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('How It Works'),
        content: const Text(
          'This tool scans the text for common phrases used in health misinformation.\n\n'
          '⚠ Warning – suspicious language detected\n'
          '✓ Safe – references trusted sources\n'
          'ℹ Neutral – unclear, verify manually\n\n'
          'Always consult a doctor for medical advice.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got It'),
          ),
        ],
      ),
    );
  }
}

// ── Result Banner Widget ──────────────────────
class _ResultBanner extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String message;

  const _ResultBanner({
    required this.icon,
    required this.color,
    required this.title,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    )),
                const SizedBox(height: 4),
                Text(message,
                    style: AppTextStyles.bodySmall.copyWith(height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Source Tile ───────────────────────────────
class _SourceTile extends StatelessWidget {
  final String name;
  final String url;
  final String logoText;

  const _SourceTile({
    required this.name,
    required this.url,
    required this.logoText,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Show URL in snackbar (url_launcher can be added for real navigation)
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Visit: $url'),
            action: SnackBarAction(label: 'OK', onPressed: () {}),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.sm),
        padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: AppColors.divider),
          boxShadow: AppShadows.card,
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  logoText,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(child: Text(name, style: AppTextStyles.label)),
            const Icon(Icons.arrow_forward_ios,
                size: 14, color: AppColors.textLight),
          ],
        ),
      ),
    );
  }
}
