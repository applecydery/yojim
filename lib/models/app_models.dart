class UserData {
  String name;
  String email; // keep hidden from public profile
  String password;

  String gender; // male | female | other | prefer_not_to_say
  String bio;
  String experience;
  String preferredGym;
  String profileImagePath;

  String? snapchat;
  String? instagram;

  UserData({
    this.name = '',
    this.email = '',
    this.password = '',
    this.gender = '',
    this.bio = '',
    this.experience = '',
    this.preferredGym = '',
    this.profileImagePath = '',
    this.snapchat,
    this.instagram,
  });
}

class MatchedProfile {
  final int id;
  final String name;
  final int age;
  final String image;
  final String bio;
  final String gender;
  final String workoutStyle;
  final List<String> goals;
  final String experience;
  final String availability;
  final String preferredGym;
  final String? snapchat;
  final String? instagram;

  const MatchedProfile({
    required this.id,
    required this.name,
    required this.age,
    required this.image,
    required this.bio,
    required this.gender,
    required this.workoutStyle,
    required this.goals,
    required this.experience,
    required this.availability,
    required this.preferredGym,
    this.snapchat,
    this.instagram,
  });
}

class Friend {
  final int id;
  final String name;
  final String image;
  final String? snapchat;
  final String? instagram;
  final String status; // at-gym | going | rest
  final String matchedDate;

  const Friend({
    required this.id,
    required this.name,
    required this.image,
    this.snapchat,
    this.instagram,
    required this.status,
    required this.matchedDate,
  });
}

class PlannedWorkout {
  final int id;
  final Friend friend;
  final String date;
  final String time;
  final String location;

  const PlannedWorkout({
    required this.id,
    required this.friend,
    required this.date,
    required this.time,
    required this.location,
  });
}

class WorkoutRequest {
  final int id;
  final Friend friend;
  final List<String> requests;

  const WorkoutRequest({
    required this.id,
    required this.friend,
    required this.requests,
  });
}

class FeedFriend {
  final int id;
  final String name;
  final String image;
  final String status; // completed | rest | going | not-logged
  final String gender;
  final String preferredGym;

  const FeedFriend({
    required this.id,
    required this.name,
    required this.image,
    required this.status,
    required this.gender,
    required this.preferredGym,
  });
}

class FeedPost {
  final int id;
  final List<FeedFriend> users;
  final String type; // pr | milestone | general
  final String content;
  final String? achievement;
  final String? badgeName;
  final String? badgeIcon;
  final String? badgeDifficulty; // easy | medium | hard | legendary
  final int likes;
  final int comments;
  final String timeAgo;
  final String? image;

  const FeedPost({
    required this.id,
    required this.users,
    required this.type,
    required this.content,
    this.achievement,
    this.badgeName,
    this.badgeIcon,
    this.badgeDifficulty,
    required this.likes,
    required this.comments,
    required this.timeAgo,
    this.image,
  });
}