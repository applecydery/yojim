import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../theme/yojim_colors.dart';
import 'active_status_screen.dart';
import 'feed_screen.dart';
import 'friends_list_screen.dart';
import 'match_confirmation_screen.dart';
import 'swipe_screen.dart';

class MainNavScreen extends StatefulWidget {
  final UserData userData;

  const MainNavScreen({super.key, required this.userData});

  @override
  State<MainNavScreen> createState() => _MainNavScreenState();
}

class _MainNavScreenState extends State<MainNavScreen> {
  int _index = 0;
  int streak = 0;

  void _navigateToIndex(int index) {
    setState(() => _index = index);
  }

  void _openMatch(MatchedProfile profile) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MatchConfirmationScreen(
          matchedProfile: profile,
          onContinueSwiping: () => Navigator.of(context).pop(),
          onGoToFriends: () {
            setState(() => _index = 2);
            Navigator.of(context).pop();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      FeedScreen(
        onNavigateToMatches: () => _navigateToIndex(1),
        onNavigateToFriends: () => _navigateToIndex(2),
        onNavigateToStatus: () => _navigateToIndex(3),
      ),
      SwipeScreen(
        onMatch: _openMatch,
        onNavigateToFeed: () => _navigateToIndex(0),
        onNavigateToFriends: () => _navigateToIndex(2),
        onNavigateToStatus: () => _navigateToIndex(3),
      ),
      FriendsScreen(
        onNavigateToMatches: () => _navigateToIndex(1),
        onNavigateToFriends: () => _navigateToIndex(2),
        onNavigateToStatus: () => _navigateToIndex(3),
      ),
      ActiveStatusScreen(
        onNavigateToFeed: () => _navigateToIndex(0),
        onNavigateToMatches: () => _navigateToIndex(1),
        onNavigateToFriends: () => _navigateToIndex(2),
        streak: streak,
        onUpdateStreak: (newStreak) => setState(() => streak = newStreak),
      ),
    ];

    return Scaffold(
      backgroundColor: YojimColors.lightGray,
      body: IndexedStack(index: _index, children: pages),
    );
  }
}
