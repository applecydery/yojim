import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../services/friends_repository.dart';
import '../theme/yojim_colors.dart';
import '../widgets/app_logo.dart';
import '../widgets/bottom_navigation.dart';

class FriendsScreen extends StatefulWidget {
  final VoidCallback onNavigateToMatches;
  final VoidCallback onNavigateToFriends;
  final VoidCallback onNavigateToStatus;

  const FriendsScreen({
    super.key,
    required this.onNavigateToMatches,
    required this.onNavigateToFriends,
    required this.onNavigateToStatus,
  });

  @override
  State<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends State<FriendsScreen> {
  late final FriendsRepository _repository;
  late Future<List<Friend>> _friendsFuture;
  late Future<List<WorkoutRequest>> _requestsFuture;
  late Future<List<PlannedWorkout>> _plannedWorkoutsFuture;

  @override
  void initState() {
    super.initState();
    _repository = EmptyFriendsRepository(); // swap later with Supabase repo
    _friendsFuture = _repository.fetchFriends();
    _requestsFuture = _repository.fetchRequests();
    _plannedWorkoutsFuture = _repository.fetchPlannedWorkouts();
  }

  Widget _emptyState(String title, String subtitle) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.people_outline, size: 48, color: Colors.grey),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'at-gym':
        return Colors.green;
      case 'going':
        return Colors.amber;
      case 'rest':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Widget _networkImage(
    String url, {
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
  }) {
    return Image.network(
      url,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          width: width,
          height: height,
          color: Colors.grey.shade200,
          alignment: Alignment.center,
          child: const CircularProgressIndicator(strokeWidth: 2),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          color: Colors.grey.shade200,
          alignment: Alignment.center,
          child: const Icon(Icons.image_not_supported_outlined),
        );
      },
    );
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
                children: [
                  const AppLogo(size: 42),
                  const SizedBox(width: 12),
                  const Text(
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
              child: FutureBuilder<List<Friend>>(
                future: _friendsFuture,
                builder: (context, friendsSnapshot) {
                  return FutureBuilder<List<WorkoutRequest>>(
                    future: _requestsFuture,
                    builder: (context, requestsSnapshot) {
                      return FutureBuilder<List<PlannedWorkout>>(
                        future: _plannedWorkoutsFuture,
                        builder: (context, plannedSnapshot) {
                          if (friendsSnapshot.connectionState == ConnectionState.waiting ||
                              requestsSnapshot.connectionState == ConnectionState.waiting ||
                              plannedSnapshot.connectionState == ConnectionState.waiting) {
                            return const Center(child: CircularProgressIndicator());
                          }

                          if (friendsSnapshot.hasError) {
                            return Center(
                              child: Text('Error loading friends: ${friendsSnapshot.error}'),
                            );
                          }

                          if (requestsSnapshot.hasError) {
                            return Center(
                              child: Text('Error loading requests: ${requestsSnapshot.error}'),
                            );
                          }

                          if (plannedSnapshot.hasError) {
                            return Center(
                              child: Text('Error loading workouts: ${plannedSnapshot.error}'),
                            );
                          }

                          final friends = friendsSnapshot.data ?? [];
                          final requests = requestsSnapshot.data ?? [];
                          final plannedWorkouts = plannedSnapshot.data ?? [];

                          if (friends.isEmpty && requests.isEmpty && plannedWorkouts.isEmpty) {
                            return _emptyState(
                              'No friends yet',
                              'Once your Supabase tables are connected, your matched friends and workout requests will appear here.',
                            );
                          }

                          return ListView(
                            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                            children: [
                              const Text(
                                'Your friends',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: YojimColors.black,
                                ),
                              ),
                              const SizedBox(height: 12),
                              if (friends.isNotEmpty)
                                ...friends.map((friend) {
                                  return Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(18),
                                      border: Border.all(color: const Color(0xFFE5E7EB)),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Color(0x10000000),
                                          blurRadius: 12,
                                          offset: Offset(0, 5),
                                        ),
                                      ],
                                    ),
                                    child: ListTile(
                                      leading: CircleAvatar(
                                        backgroundColor: Colors.grey.shade200,
                                        child: ClipOval(
                                          child: friend.image.isNotEmpty
                                              ? _networkImage(friend.image, width: 40, height: 40)
                                              : const Icon(Icons.person),
                                        ),
                                      ),
                                      title: Text(friend.name),
                                      subtitle: Text(
                                        'Matched ${friend.matchedDate} • ${friend.status}',
                                      ),
                                      trailing: Container(
                                        width: 12,
                                        height: 12,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: _statusColor(friend.status),
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              const SizedBox(height: 10),
                              const Text(
                                'Workout requests',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: YojimColors.black,
                                ),
                              ),
                              const SizedBox(height: 12),
                              if (requests.isNotEmpty)
                                ...requests.map((request) {
                                  return Card(
                                    child: ListTile(
                                      title: Text(request.friend.name),
                                      subtitle: Text(request.requests.join(' • ')),
                                    ),
                                  );
                                }),
                              const SizedBox(height: 10),
                              const Text(
                                'Planned workouts',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: YojimColors.black,
                                ),
                              ),
                              const SizedBox(height: 12),
                              if (plannedWorkouts.isNotEmpty)
                                ...plannedWorkouts.map((workout) {
                                  return Card(
                                    child: ListTile(
                                      title: Text(workout.friend.name),
                                      subtitle: Text(
                                        '${workout.date} • ${workout.time} • ${workout.location}',
                                      ),
                                    ),
                                  );
                                }),
                            ],
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
            YojimBottomNavigation(
              currentTab: YojimTab.friends,
              onNavigateToFeed: widget.onNavigateToMatches,
              onNavigateToMatches: widget.onNavigateToMatches,
              onNavigateToFriends: () {},
              onNavigateToStatus: widget.onNavigateToStatus,
            ),
          ],
        ),
      ),
    );
  }
}