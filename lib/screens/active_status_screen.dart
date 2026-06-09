import 'package:flutter/material.dart';
import '../theme/yojim_colors.dart';
import '../widgets/bottom_navigation.dart';

class ActiveStatusScreen extends StatefulWidget {
  final VoidCallback onNavigateToFeed;
  final VoidCallback onNavigateToMatches;
  final VoidCallback onNavigateToFriends;
  final int streak;
  final void Function(int newStreak) onUpdateStreak;

  const ActiveStatusScreen({
    super.key,
    required this.onNavigateToFeed,
    required this.onNavigateToMatches,
    required this.onNavigateToFriends,
    required this.streak,
    required this.onUpdateStreak,
  });

  @override
  State<ActiveStatusScreen> createState() => _ActiveStatusScreenState();
}

class _ActiveStatusScreenState extends State<ActiveStatusScreen> {
  String? selectedStatus; // going | at-gym | rest
  bool hasLoggedToday = false;

  final statusOptions = const [
    (
      id: 'going',
      icon: '🏃',
      title: 'Going to the Gym',
      description: 'On my way!',
      color: Colors.amber,
    ),
    (
      id: 'at-gym',
      icon: '💪',
      title: 'At the Gym',
      description: 'Currently working out',
      color: Colors.green,
    ),
    (
      id: 'rest',
      icon: '😴',
      title: 'Rest Day',
      description: 'Taking it easy today',
      color: Colors.red,
    ),
  ];

  void handleConfirm() {
    if (selectedStatus != null && !hasLoggedToday) {
      setState(() {
        hasLoggedToday = true;
      });
      widget.onUpdateStreak(widget.streak + 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: YojimColors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: const [
                  Text(
                    'Gym Status',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: YojimColors.black),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFF97316), Color(0xFFEF4444)],
                  ),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: const [
                    BoxShadow(color: Color(0x26000000), blurRadius: 18, offset: Offset(0, 8)),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.local_fire_department, color: Colors.white, size: 30),
                        const SizedBox(width: 8),
                        Text('${widget.streak}', style: const TextStyle(fontSize: 46, fontWeight: FontWeight.w900, color: Colors.white)),
                        const SizedBox(width: 8),
                        const Icon(Icons.local_fire_department, color: Colors.white, size: 30),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text('Day Streak', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 18)),
                    const SizedBox(height: 4),
                    Text(
                      hasLoggedToday ? 'Status logged for today! 🎉' : 'Log your status to continue your streak',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                children: [
                  const Text(
                    "What's your gym status today?",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: YojimColors.black),
                  ),
                  const SizedBox(height: 12),
                  ...statusOptions.map(
                    (option) {
                      final active = selectedStatus == option.id;
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: GestureDetector(
                          onTap: hasLoggedToday ? null : () => setState(() => selectedStatus = option.id),
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: active ? _bgColor(option.id) : Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: active ? option.color : const Color(0xFFE5E7EB), width: 3),
                            ),
                            child: Row(
                              children: [
                                Text(option.icon, style: const TextStyle(fontSize: 40)),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(option.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: YojimColors.black)),
                                      const SizedBox(height: 4),
                                      Text(option.description, style: const TextStyle(fontSize: 12, color: YojimColors.gray)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFF6FF),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFBFDBFE)),
                    ),
                    child: const Text(
                      'Tip: Update your status daily to maintain your streak and let your friends know when you\'re hitting the gym!',
                      style: TextStyle(fontSize: 13, color: YojimColors.black, height: 1.35),
                    ),
                  ),
                ],
              ),
            ),
            if (selectedStatus != null && !hasLoggedToday)
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                  child: SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: handleConfirm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: YojimColors.orange,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                      ),
                      child: const Text('Confirm Status', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                    ),
                  ),
                ),
              ),
            YojimBottomNavigation(
              currentTab: YojimTab.status,
              onNavigateToFeed: widget.onNavigateToFeed,
              onNavigateToMatches: widget.onNavigateToMatches,
              onNavigateToFriends: widget.onNavigateToFriends,
              onNavigateToStatus: () {},
            ),
          ],
        ),
      ),
    );
  }

  Color _bgColor(String statusId) {
    switch (statusId) {
      case 'going':
        return const Color(0xFFFFFBEB);
      case 'at-gym':
        return const Color(0xFFF0FDF4);
      case 'rest':
        return const Color(0xFFFEF2F2);
      default:
        return Colors.white;
    }
  }
}
