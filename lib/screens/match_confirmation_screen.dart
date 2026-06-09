import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../theme/yojim_colors.dart';
import '../widgets/app_logo.dart';

class MatchConfirmationScreen extends StatelessWidget {
  final MatchedProfile matchedProfile;
  final VoidCallback onContinueSwiping;
  final VoidCallback onGoToFriends;

  const MatchConfirmationScreen({
    super.key,
    required this.matchedProfile,
    required this.onContinueSwiping,
    required this.onGoToFriends,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [YojimColors.orange, YojimColors.orangeLight],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              Positioned.fill(
                child: Center(
                  child: Container(
                    width: 320,
                    height: 320,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('💪', style: TextStyle(fontSize: 72)),
                    const SizedBox(height: 10),
                    const Text(
                      "It's a Match!",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: const TextStyle(fontSize: 17, color: Colors.white70, height: 1.4),
                        children: [
                          const TextSpan(text: 'You and '),
                          TextSpan(
                            text: matchedProfile.name,
                            style: const TextStyle(fontWeight: FontWeight.w800, color: Colors.white),
                          ),
                          const TextSpan(text: ' both want to workout together! 🎉'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      width: 130,
                      height: 130,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 4),
                        boxShadow: const [
                          BoxShadow(color: Color(0x26000000), blurRadius: 18, offset: Offset(0, 8)),
                        ],
                      ),
                      child: ClipOval(
                        child: Image.network(matchedProfile.image, fit: BoxFit.cover),
                      ),
                    ),
                    const SizedBox(height: 22),
                    Container(
                      width: double.infinity,
                      constraints: const BoxConstraints(maxWidth: 340),
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Column(
                        children: [
                          Text(
                            '📱 Connect on Social Media',
                            style: TextStyle(fontWeight: FontWeight.w800, color: YojimColors.black),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Head to your Friends List to see their Snapchat and Instagram handles and start planning your first workout!',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 13, color: YojimColors.gray, height: 1.35),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: onGoToFriends,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: YojimColors.orange,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                        ),
                        child: const Text('View Friends List', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: OutlinedButton(
                        onPressed: onContinueSwiping,
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.white, width: 2),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                        ),
                        child: const Text('Keep Swiping', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
