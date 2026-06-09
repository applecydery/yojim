import '../models/app_models.dart';

abstract class FeedRepository {
  Future<List<FeedPost>> fetchPosts();
  Future<List<FeedFriend>> fetchFriends();
}

class EmptyFeedRepository implements FeedRepository {
  @override
  Future<List<FeedPost>> fetchPosts() async {
    return [];
  }

  @override
  Future<List<FeedFriend>> fetchFriends() async {
    return [];
  }
}