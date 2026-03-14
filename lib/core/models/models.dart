
class User {
  final String username;
  final String profileImageUrl;
  final bool isVerified;

  User({
    required this.username,
    required this.profileImageUrl,
    this.isVerified = false,
  });
}

class Post {
  final String id;
  final User user;
  final List<String> imageUrls;
  final String caption;
  final int likesCount;
  final int commentsCount;
  final DateTime timestamp;
  final bool isLiked;
  final bool isSaved;

  final String? audioTitle;
  final bool isSponsored;

  Post({
    required this.id,
    required this.user,
    required this.imageUrls,
    required this.caption,
    required this.likesCount,
    required this.commentsCount,
    required this.timestamp,
    this.isLiked = false,
    this.isSaved = false,
    this.audioTitle,
    this.isSponsored = false,
  });

  Post copyWith({
    bool? isLiked,
    bool? isSaved,
    int? likesCount,
    String? audioTitle,
    bool? isSponsored,
  }) {
    return Post(
      id: id,
      user: user,
      imageUrls: imageUrls,
      caption: caption,
      likesCount: likesCount ?? this.likesCount,
      commentsCount: commentsCount,
      timestamp: timestamp,
      isLiked: isLiked ?? this.isLiked,
      isSaved: isSaved ?? this.isSaved,
      audioTitle: audioTitle ?? this.audioTitle,
      isSponsored: isSponsored ?? this.isSponsored,
    );
  }
}

class Story {
  final User user;
  final bool isSeen;
  final bool isLive;

  Story({
    required this.user,
    this.isSeen = false,
    this.isLive = false,
  });
}
