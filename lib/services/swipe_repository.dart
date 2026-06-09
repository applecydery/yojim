import '../models/app_models.dart';

abstract class SwipeRepository {
  Future<List<MatchedProfile>> fetchProfiles();
}

class EmptySwipeRepository implements SwipeRepository {
  @override
  Future<List<MatchedProfile>> fetchProfiles() async {
    return [];
  }
}