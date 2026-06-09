import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../services/feed_repository.dart';
import '../theme/yojim_colors.dart';
import '../widgets/app_logo.dart';
import '../widgets/bottom_navigation.dart';

class FeedScreen extends StatefulWidget {
  final VoidCallback onNavigateToMatches;
  final VoidCallback onNavigateToFriends;
  final VoidCallback onNavigateToStatus;

  const FeedScreen({
    super.key,
    required this.onNavigateToMatches,
    required this.onNavigateToFriends,
    required this.onNavigateToStatus,
  });

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  late final FeedRepository _repository;
  late Future<List<FeedPost>> _postsFuture;
  late Future<List<FeedFriend>> _friendsFuture;

  final Set<int> _likedPosts = {};

  @override
  void initState() {
    super.initState();
    _repository = EmptyFeedRepository(); // swap later with Supabase repo
    _postsFuture = _repository.fetchPosts();
    _friendsFuture = _repository.fetchFriends();
  }

  void _handleLike(int postId) {
    setState(() {
      if (_likedPosts.contains(postId)) {
        _likedPosts.remove(postId);
      } else {
        _likedPosts.add(postId);
      }
    });
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'completed':
        return Colors.green;
      case 'going':
        return Colors.amber;
      case 'rest':
        return Colors.red;
      case 'not-logged':
        return Colors.grey;
      default:
        return Colors.grey;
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
              child: FutureBuilder<List<FeedFriend>>(
                future: _friendsFuture,
                builder: (context, friendsSnapshot) {
                  return FutureBuilder<List<FeedPost>>(
                    future: _postsFuture,
                    builder: (context, postsSnapshot) {
                      if (friendsSnapshot.connectionState == ConnectionState.waiting ||
                          postsSnapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (friendsSnapshot.hasError) {
                        return Center(
                          child: Text('Error loading friends: ${friendsSnapshot.error}'),
                        );
                      }

                      if (postsSnapshot.hasError) {
                        return Center(
                          child: Text('Error loading feed: ${postsSnapshot.error}'),
                        );
                      }

                      final friends = friendsSnapshot.data ?? [];
                      final posts = postsSnapshot.data ?? [];

                      if (friends.isEmpty && posts.isEmpty) {
                        return const Center(
                          child: Padding(
                            padding: EdgeInsets.all(24),
                            child: Text(
                              'No profiles or posts yet.\nOnce Supabase is connected, real users will appear here.',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 16, color: Colors.grey),
                            ),
                          ),
                        );
                      }

                      return ListView(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                        children: [
                          const Text(
                            'Friends around you',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: YojimColors.black,
                            ),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 92,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: friends.length,
                              separatorBuilder: (_, __) => const SizedBox(width: 10),
                              itemBuilder: (context, index) {
                                final friend = friends[index];
                                return Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Stack(
                                      children: [
                                        CircleAvatar(
                                          radius: 28,
                                          backgroundColor: Colors.grey.shade200,
                                          child: ClipOval(
                                            child: friend.image.isNotEmpty
                                                ? _networkImage(friend.image, width: 56, height: 56)
                                                : const Icon(Icons.person),
                                          ),
                                        ),
                                        Positioned(
                                          right: 0,
                                          bottom: 0,
                                          child: Container(
                                            width: 14,
                                            height: 14,
                                            decoration: BoxDecoration(
                                              color: _statusColor(friend.status),
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                color: Colors.white,
                                                width: 2,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    SizedBox(
                                      width: 64,
                                      child: Text(
                                        friend.name,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: YojimColors.gray,
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 18),
                          const Text(
                            'Community feed',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: YojimColors.black,
                            ),
                          ),
                          const SizedBox(height: 10),
                          ListView.builder(
                            itemCount: posts.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              final post = posts[index];
                              final liked = _likedPosts.contains(post.id);

                              return Container(
                                margin: const EdgeInsets.only(bottom: 16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(22),
                                  border: Border.all(color: const Color(0xFFE5E7EB)),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Color(0x10000000),
                                      blurRadius: 14,
                                      offset: Offset(0, 6),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (post.image != null && post.image!.isNotEmpty)
                                      ClipRRect(
                                        borderRadius: const BorderRadius.vertical(
                                          top: Radius.circular(22),
                                        ),
                                        child: _networkImage(
                                          post.image!,
                                          height: 180,
                                          width: double.infinity,
                                        ),
                                      ),
                                    Padding(
                                      padding: const EdgeInsets.all(16),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              ...post.users.take(2).map((user) {
                                                return Padding(
                                                  padding: const EdgeInsets.only(right: 8),
                                                  child: CircleAvatar(
                                                    radius: 16,
                                                    backgroundColor: Colors.grey.shade200,
                                                    child: ClipOval(
                                                      child: user.image.isNotEmpty
                                                          ? _networkImage(
                                                              user.image,
                                                              width: 32,
                                                              height: 32,
                                                            )
                                                          : const Icon(Icons.person, size: 16),
                                                    ),
                                                  ),
                                                );
                                              }),
                                              const Spacer(),
                                              Text(
                                                post.timeAgo,
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  color: YojimColors.gray,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 12),
                                          Text(
                                            post.content,
                                            style: const TextStyle(
                                              fontSize: 15,
                                              color: YojimColors.black,
                                              height: 1.4,
                                            ),
                                          ),
                                          if (post.achievement != null) ...[
                                            const SizedBox(height: 10),
                                            Container(
                                              padding: const EdgeInsets.symmetric(
                                                horizontal: 12,
                                                vertical: 8,
                                              ),
                                              decoration: BoxDecoration(
                                                color: _badgeColor(post.badgeDifficulty),
                                                borderRadius: BorderRadius.circular(999),
                                              ),
                                              child: Text(
                                                '${post.badgeIcon ?? '🏆'} ${post.badgeName ?? ''} • ${post.achievement ?? ''}',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w700,
                                                  color: _badgeTextColor(post.badgeDifficulty),
                                                ),
                                              ),
                                            ),
                                          ],
                                          const SizedBox(height: 14),
                                          Row(
                                            children: [
                                              InkWell(
                                                onTap: () => _handleLike(post.id),
                                                child: Row(
                                                  children: [
                                                    Icon(
                                                      liked ? Icons.favorite : Icons.favorite_border,
                                                      color: liked ? Colors.red : YojimColors.gray,
                                                      size: 20,
                                                    ),
                                                    const SizedBox(width: 4),
                                                    Text('${post.likes + (liked ? 1 : 0)}'),
                                                  ],
                                                ),
                                              ),
                                              const SizedBox(width: 18),
                                              Row(
                                                children: [
                                                  const Icon(
                                                    Icons.mode_comment_outlined,
                                                    color: YojimColors.gray,
                                                    size: 20,
                                                  ),
                                                  const SizedBox(width: 4),
                                                  Text('${post.comments}'),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
            YojimBottomNavigation(
              currentTab: YojimTab.feed,
              onNavigateToFeed: () {},
              onNavigateToMatches: widget.onNavigateToMatches,
              onNavigateToFriends: widget.onNavigateToFriends,
              onNavigateToStatus: widget.onNavigateToStatus,
            ),
          ],
        ),
      ),
    );
  }
}