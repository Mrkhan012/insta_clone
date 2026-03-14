
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:instagram_asssignment/core/models/models.dart';
import 'package:instagram_asssignment/features/feed/data/repository.dart';

final postRepositoryProvider = Provider((ref) => PostRepository());

final storiesProvider = FutureProvider<List<Story>>((ref) async {
  return ref.watch(postRepositoryProvider).getStories();
});

class FeedState {
  final List<Post> posts;
  final bool isLoading;
  final bool hasMore;

  FeedState({this.posts = const [], this.isLoading = false, this.hasMore = true});

  FeedState copyWith({List<Post>? posts, bool? isLoading, bool? hasMore}) {
    return FeedState(
      posts: posts ?? this.posts,
      isLoading: isLoading ?? this.isLoading,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}

class FeedNotifier extends StateNotifier<FeedState> {
  final PostRepository repository;
  int _currentPage = 0;

  FeedNotifier(this.repository) : super(FeedState()) {
    loadPosts();
  }

  Future<void> loadPosts() async {
    if (state.isLoading || !state.hasMore) return;

    state = state.copyWith(isLoading: true);
    final newPosts = await repository.getPosts(page: _currentPage);
    
    if (newPosts.isEmpty) {
      state = state.copyWith(isLoading: false, hasMore: false);
    } else {
      state = state.copyWith(
        posts: [...state.posts, ...newPosts],
        isLoading: false,
      );
      _currentPage++;
    }
  }

  void toggleLike(String postId) {
    state = state.copyWith(
      posts: state.posts.map((p) {
        if (p.id == postId) {
          final isLiked = !p.isLiked;
          return p.copyWith(
            isLiked: isLiked,
            likesCount: isLiked ? p.likesCount + 1 : p.likesCount - 1,
          );
        }
        return p;
      }).toList(),
    );
  }

  void toggleSave(String postId) {
    state = state.copyWith(
      posts: state.posts.map((p) {
        if (p.id == postId) {
          return p.copyWith(isSaved: !p.isSaved);
        }
        return p;
      }).toList(),
    );
  }
}

final feedProvider = StateNotifierProvider<FeedNotifier, FeedState>((ref) {
  return FeedNotifier(ref.watch(postRepositoryProvider));
});
