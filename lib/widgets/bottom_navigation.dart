import 'package:flutter/material.dart';
import '../theme/yojim_colors.dart';

enum YojimTab { feed, matches, friends, status }

class YojimBottomNavigation extends StatelessWidget {
  final YojimTab currentTab;
  final VoidCallback onNavigateToFeed;
  final VoidCallback onNavigateToMatches;
  final VoidCallback onNavigateToFriends;
  final VoidCallback onNavigateToStatus;

  const YojimBottomNavigation({
    super.key,
    required this.currentTab,
    required this.onNavigateToFeed,
    required this.onNavigateToMatches,
    required this.onNavigateToFriends,
    required this.onNavigateToStatus,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFE5E7EB))),
        ),
        child: SizedBox(
          height: 78,
          child: Row(
            children: [
              _navItem(
                icon: Icons.groups,
                label: 'Feed',
                active: currentTab == YojimTab.feed,
                onTap: onNavigateToFeed,
              ),
              _navItem(
                icon: Icons.favorite,
                label: 'Matches',
                active: currentTab == YojimTab.matches,
                onTap: onNavigateToMatches,
              ),
              _navItem(
                icon: Icons.groups_rounded,
                label: 'Friends',
                active: currentTab == YojimTab.friends,
                onTap: onNavigateToFriends,
              ),
              _navItem(
                icon: Icons.trending_up,
                label: 'Status',
                active: currentTab == YojimTab.status,
                onTap: onNavigateToStatus,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem({
    required IconData icon,
    required String label,
    required bool active,
    required VoidCallback onTap,
  }) {
    final color = active ? YojimColors.orange : YojimColors.gray;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          height: double.infinity,
          color: active ? YojimColors.orange : Colors.white,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: active ? Colors.white : color, size: 26),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: active ? Colors.white : color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
