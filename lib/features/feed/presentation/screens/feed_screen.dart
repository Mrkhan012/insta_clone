
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';
import 'package:instagram_asssignment/core/theme/app_theme.dart';
import 'package:instagram_asssignment/features/feed/presentation/providers/feed_provider.dart';
import 'package:instagram_asssignment/features/feed/presentation/widgets/top_bar.dart';
import 'package:instagram_asssignment/features/feed/presentation/widgets/story_list.dart';
import 'package:instagram_asssignment/features/feed/presentation/widgets/post_card.dart';
import 'package:instagram_asssignment/features/feed/presentation/widgets/bottom_bar.dart';

class FeedScreen extends ConsumerStatefulWidget {
  const FeedScreen({super.key});

  @override
  ConsumerState<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends ConsumerState<FeedScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 500) {
      ref.read(feedProvider.notifier).loadPosts();
    }
  }

  @override
  Widget build(BuildContext context) {
    final feedState = ref.watch(feedProvider);

    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: SafeArea(child: TopBar()),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          // Re-trigger load posts logic could be added here
        },
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            const SliverToBoxAdapter(child: StoryList()),
            const SliverToBoxAdapter(child: Divider(height: 1, color: AppColors.grey)),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  if (index < feedState.posts.length) {
                    return PostCard(post: feedState.posts[index]);
                  } else if (feedState.isLoading) {
                    return _buildPostShimmer();
                  } else {
                    return const SizedBox(height: 100);
                  }
                },
                childCount: feedState.posts.length + (feedState.isLoading ? 1 : 0),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomBar(currentIndex: 4),
    );
  }

  Widget _buildPostShimmer() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Shimmer.fromColors(
        baseColor: AppColors.grey,
        highlightColor: AppColors.grey.withOpacity(0.5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              leading: const CircleAvatar(backgroundColor: Colors.white),
              title: Container(height: 10, color: Colors.white, width: 100),
            ),
            Container(height: 400, color: Colors.white, width: double.infinity),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Container(height: 10, color: Colors.white, width: 200),
            ),
          ],
        ),
      ),
    );
  }
}
