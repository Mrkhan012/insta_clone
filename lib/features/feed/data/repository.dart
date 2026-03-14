
import 'dart:async';
import 'package:instagram_asssignment/core/models/models.dart';

class PostRepository {
  final List<Post> _allPosts = [
    Post(
      id: '1',
      user: User(
        username: 'kkriders',
        profileImageUrl: 'https://images.unsplash.com/photo-1540747913346-19e32dc3e97e?w=500',
        isVerified: true,
      ),
      imageUrls: [
        'https://images.unsplash.com/photo-1540747913346-19e32dc3e97e?w=800',
        'https://images.unsplash.com/photo-1504450758481-7338eba7524a?w=800',
      ],
      caption: 'More than just a jersey. These...',
      likesCount: 2924,
      commentsCount: 119,
      timestamp: DateTime.now().subtract(const Duration(minutes: 3)),
      audioTitle: 'kkriders • Original audio (may include au..',
    ),
    Post(
      id: '2',
      user: User(
        username: 'lenskart',
        profileImageUrl: 'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=500',
        isVerified: true,
      ),
      imageUrls: [
        'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=800',
      ],
      caption: 'Look at the detail in these glasses!',
      likesCount: 850,
      commentsCount: 42,
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      isSponsored: true,
    ),
  ];

  Future<List<Post>> getPosts({int page = 0, int limit = 10}) async {
    await Future.delayed(const Duration(milliseconds: 1500));
    int start = page * limit;
    if (start >= _allPosts.length) {
      return List.generate(limit, (index) => _generateMockPost(start + index));
    }
    return _allPosts.skip(start).take(limit).toList();
  }

  Post _generateMockPost(int index) {
    return Post(
      id: index.toString(),
      user: User(
        username: 'user_$index',
        profileImageUrl: 'https://i.pravatar.cc/150?u=$index',
      ),
      imageUrls: ['https://picsum.photos/seed/$index/800/800'],
      caption: 'This is a mock post caption for post $index #flutter #instagram',
      likesCount: (index + 1) * 10,
      commentsCount: index,
      timestamp: DateTime.now().subtract(Duration(hours: index)),
      audioTitle: index % 2 == 0 ? 'User • Original audio' : null,
    );
  }

  Future<List<Story>> getStories() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    return [
      Story(user: User(username: 'Your story', profileImageUrl: 'https://i.pravatar.cc/150?u=me')),
      Story(user: User(username: 'sahiryarrrr', profileImageUrl: 'https://i.pravatar.cc/150?u=1'), isLive: true),
      Story(user: User(username: 'ptn_sherkhan', profileImageUrl: 'https://i.pravatar.cc/150?u=2')),
      Story(user: User(username: 'ux.alol', profileImageUrl: 'https://i.pravatar.cc/150?u=3')),
    ];
  }
}
