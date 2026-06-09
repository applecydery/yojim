import '../models/app_models.dart';

abstract class FriendsRepository {
  Future<List<Friend>> fetchFriends();
  Future<List<WorkoutRequest>> fetchRequests();
  Future<List<PlannedWorkout>> fetchPlannedWorkouts();
}

class EmptyFriendsRepository implements FriendsRepository {
  @override
  Future<List<Friend>> fetchFriends() async => [];

  @override
  Future<List<WorkoutRequest>> fetchRequests() async => [];

  @override
  Future<List<PlannedWorkout>> fetchPlannedWorkouts() async => [];
}