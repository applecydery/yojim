import 'package:flutter/material.dart';
import '../theme/yojim_colors.dart';

class CommunityRulesScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onAgree;

  const CommunityRulesScreen({super.key, required this.onBack, required this.onAgree});

  @override
  State<CommunityRulesScreen> createState() => _CommunityRulesScreenState();
}

class _CommunityRulesScreenState extends State<CommunityRulesScreen> {
  bool agreed = false;

  final rules = const [
    (
      icon: '🤝',
      title: 'Respect Everyone',
      description: 'Treat all users with respect and kindness. No harassment, hate speech, or bullying.'
    ),
    (
      icon: '💪',
      title: 'Show Up',
      description: 'If you commit to a workout, show up! Respect your partner\'s time and effort.'
    ),
    (
      icon: '🔒',
      title: 'Stay Safe',
      description: 'Meet in public gym spaces. Share your workout plans with friends. Trust your instincts.'
    ),
    (
      icon: '📸',
      title: 'Be Authentic',
      description: 'Use real photos and honest information. Catfishing and fake profiles are not allowed.'
    ),
    (
      icon: '🚫',
      title: 'No Soliciting',
      description: 'This is not a dating app or platform for promoting services. Keep it fitness-focused.'
    ),
    (
      icon: '⚠️',
      title: 'Report Issues',
      description: 'If you encounter inappropriate behavior, report it immediately. We take safety seriously.'
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: YojimColors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  IconButton(
                    onPressed: widget.onBack,
                    icon: const Icon(Icons.arrow_back, color: YojimColors.black),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Community Rules',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: YojimColors.black),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  const Text(
                    'To keep Yojim a safe and positive space for everyone, please read and agree to our community guidelines:',
                    style: TextStyle(fontSize: 14, color: YojimColors.gray, height: 1.4),
                  ),
                  const SizedBox(height: 18),
                  ...rules.map(
                    (rule) => Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFFE5E7EB)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(rule.icon, style: const TextStyle(fontSize: 30)),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  rule.title,
                                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: YojimColors.black),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  rule.description,
                                  style: const TextStyle(fontSize: 13, color: YojimColors.gray, height: 1.35),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  GestureDetector(
                    onTap: () => setState(() => agreed = !agreed),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF9FAFB),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFFE5E7EB)),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              color: agreed ? YojimColors.orange : Colors.transparent,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: agreed ? YojimColors.orange : const Color(0xFFD1D5DB), width: 2),
                            ),
                            child: agreed ? const Icon(Icons.check, size: 16, color: Colors.white) : null,
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Text(
                              'I have read and agree to follow the Yojim Community Rules',
                              style: TextStyle(fontSize: 13, color: YojimColors.black, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: agreed ? widget.onAgree : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: YojimColors.orange,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: YojimColors.orange.withOpacity(0.5),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                    ),
                    child: const Text("I Agree - Let's Go! 💪", style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
