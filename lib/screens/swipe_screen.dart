import 'dart:math';
import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../services/swipe_repository.dart';
import '../theme/yojim_colors.dart';
import '../widgets/bottom_navigation.dart';

class SwipeScreen extends StatefulWidget {
  final void Function(MatchedProfile profile) onMatch;
  final VoidCallback onNavigateToFeed;
  final VoidCallback onNavigateToFriends;
  final VoidCallback onNavigateToStatus;

  const SwipeScreen({
    super.key,
    required this.onMatch,
    required this.onNavigateToFeed,
    required this.onNavigateToFriends,
    required this.onNavigateToStatus,
  });

  @override
  State<SwipeScreen> createState() => _SwipeScreenState();
}

class _SwipeScreenState extends State<SwipeScreen> {
  final _random = Random();
  bool _showDetails = false;

  late final SwipeRepository _repository;
  late Future<List<MatchedProfile>> _profilesFuture;

  int _currentIndex = 0;
  List<MatchedProfile> _profiles = [];

  @override
  void initState() {
    super.initState();
    _repository = EmptySwipeRepository(); // swap later with Supabase repo
    _profilesFuture = _loadProfiles();
  }

  Future<List<MatchedProfile>> _loadProfiles() async {
    final profiles = await _repository.fetchProfiles();
    _profiles = profiles;
    return profiles;
  }

  MatchedProfile? get _currentProfile =>
      _currentIndex < _profiles.length ? _profiles[_currentIndex] : null;

  void _handlePass() {
    setState(() {
      _currentIndex++;
      _showDetails = false;
    });
  }

  void _handleLike() {
    final profile = _currentProfile;
    if (profile == null) return;

    if (_random.nextDouble() > 0.5) {
      widget.onMatch(profile);
    } else {
      _handlePass();
    }
  }

  Color _badgeColor(String? difficulty) {
    switch (difficulty) {
      case 'easy':
        return const Color(0xFFE0F2FE);
      case 'medium':
        return const Color(0xFFF3E8FF);
      case 'hard':
        return const Color(0xFFFFF7ED);
      case 'legendary':
        return const Color(0xFFFFEDD5);
      default:
        return const Color(0xFFF3F4F6);
    }
  }

  Color _badgeTextColor(String? difficulty) {
    switch (difficulty) {
      case 'easy':
        return Colors.blue;
      case 'medium':
        return Colors.purple;
      case 'hard':
        return YojimColors.orange;
      case 'legendary':
        return Colors.deepOrange;
      default:
        return YojimColors.gray;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: YojimColors.white,
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  Text(
                    'Yojim',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      color: YojimColors.black,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: FutureBuilder<List<MatchedProfile>>(
                future: _profilesFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError) {
                    return Center(
                      child: Text('Error loading profiles: ${snapshot.error}'),
                    );
                  }

                  final profiles = snapshot.data ?? [];

                  if (profiles.isEmpty) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Text(
                          'No profiles yet.\nOnce Supabase is connected, real users will appear here.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16, color: YojimColors.gray),
                        ),
                      ),
                    );
                  }

                  _profiles = profiles;
                  final currentProfile =
                      _currentIndex < _profiles.length ? _profiles[_currentIndex] : null;

                  if (currentProfile == null) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('😅', style: TextStyle(fontSize: 64)),
                            SizedBox(height: 14),
                            Text(
                              'No More Profiles',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: YojimColors.black,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Check back later for more gym partners!',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: YojimColors.gray),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Expanded(
                          child: Container(
                            constraints: const BoxConstraints(maxWidth: 430, maxHeight: 620),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(28),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x26000000),
                                  blurRadius: 22,
                                  offset: Offset(0, 10),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(28),
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  Image.network(
                                    currentProfile.image,
                                    fit: BoxFit.cover,
                                    loadingBuilder: (context, child, loadingProgress) {
                                      if (loadingProgress == null) return child;
                                      return Container(
                                        color: Colors.grey.shade200,
                                        alignment: Alignment.center,
                                        child: const CircularProgressIndicator(),
                                      );
                                    },
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        color: Colors.grey.shade200,
                                        alignment: Alignment.center,
                                        child: const Icon(Icons.image_not_supported_outlined),
                                      );
                                    },
                                  ),
                                  const DecoratedBox(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [Color(0x00000000), Color(0xAA000000)],
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 14,
                                    right: 14,
                                    child: Material(
                                      color: Colors.white.withOpacity(0.9),
                                      shape: const CircleBorder(),
                                      child: IconButton(
                                        onPressed: () => setState(() => _showDetails = !_showDetails),
                                        icon: const Icon(Icons.info_outline, color: YojimColors.orange),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 18,
                                    right: 18,
                                    bottom: 18,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          '${currentProfile.name}, ${currentProfile.age}',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 30,
                                            fontWeight: FontWeight.w900,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          currentProfile.bio,
                                          style: const TextStyle(
                                            color: Colors.white70,
                                            fontSize: 16,
                                            height: 1.35,
                                          ),
                                        ),
                                        if (_showDetails) ...[
                                          const SizedBox(height: 14),
                                          Container(
                                            width: double.infinity,
                                            padding: const EdgeInsets.all(14),
                                            decoration: BoxDecoration(
                                              color: Colors.white.withOpacity(0.95),
                                              borderRadius: BorderRadius.circular(18),
                                            ),
                                            child: DefaultTextStyle(
                                              style: const TextStyle(
                                                color: YojimColors.black,
                                                fontSize: 13,
                                              ),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Gender: ${currentProfile.gender}',
                                                    style: const TextStyle(
                                                      fontSize: 11,
                                                      color: YojimColors.gray,
                                                      fontWeight: FontWeight.w700,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 8),
                                                  Text(
                                                    'Workout Style',
                                                    style: const TextStyle(
                                                      fontSize: 11,
                                                      color: YojimColors.gray,
                                                      fontWeight: FontWeight.w700,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 4),
                                                  Text(
                                                    currentProfile.workoutStyle,
                                                    style: const TextStyle(fontWeight: FontWeight.w800),
                                                  ),
                                                  const SizedBox(height: 10),
                                                  const Text(
                                                    'Goals',
                                                    style: TextStyle(
                                                      fontSize: 11,
                                                      color: YojimColors.gray,
                                                      fontWeight: FontWeight.w700,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 4),
                                                  Wrap(
                                                    spacing: 8,
                                                    runSpacing: 8,
                                                    children: currentProfile.goals
                                                        .map(
                                                          (goal) => Container(
                                                            padding: const EdgeInsets.symmetric(
                                                              horizontal: 12,
                                                              vertical: 8,
                                                            ),
                                                            decoration: BoxDecoration(
                                                              color: const Color(0xFFFFF7ED),
                                                              borderRadius: BorderRadius.circular(999),
                                                            ),
                                                            child: Text(
                                                              goal,
                                                              style: const TextStyle(
                                                                color: YojimColors.orange,
                                                                fontWeight: FontWeight.w800,
                                                              ),
                                                            ),
                                                          ),
                                                        )
                                                        .toList(),
                                                  ),
                                                  const SizedBox(height: 10),
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: _detailColumn(
                                                          'Experience',
                                                          currentProfile.experience,
                                                        ),
                                                      ),
                                                      const SizedBox(width: 10),
                                                      Expanded(
                                                        child: _detailColumn(
                                                          'Availability',
                                                          currentProfile.availability,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  const SizedBox(height: 10),
                                                  _detailColumn('Preferred Gym', currentProfile.preferredGym),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _roundActionButton(
                              Icons.close,
                              Colors.white,
                              const Color(0xFFE5E7EB),
                              _handlePass,
                            ),
                            const SizedBox(width: 18),
                            _roundActionButton(
                              Icons.favorite,
                              YojimColors.orange,
                              YojimColors.orange,
                              _handleLike,
                              iconColor: Colors.white,
                              size: 72,
                              iconSize: 34,
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            YojimBottomNavigation(
              currentTab: YojimTab.matches,
              onNavigateToFeed: widget.onNavigateToFeed,
              onNavigateToMatches: () {},
              onNavigateToFriends: widget.onNavigateToFriends,
              onNavigateToStatus: widget.onNavigateToStatus,
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailColumn(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: YojimColors.gray,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w800)),
      ],
    );
  }

  Widget _roundActionButton(
    IconData icon,
    Color background,
    Color border,
    VoidCallback onTap, {
    Color iconColor = YojimColors.gray,
    double size = 64,
    double iconSize = 30,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: background,
          shape: BoxShape.circle,
          border: Border.all(color: border, width: 3),
          boxShadow: const [
            BoxShadow(color: Color(0x18000000), blurRadius: 12, offset: Offset(0, 6)),
          ],
        ),
        child: Icon(icon, color: iconColor, size: iconSize),
      ),
    );
  }
}