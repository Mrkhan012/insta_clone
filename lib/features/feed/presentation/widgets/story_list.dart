
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';
import 'package:instagram_asssignment/core/theme/app_theme.dart';
import 'package:instagram_asssignment/features/feed/presentation/providers/feed_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';

class StoryList extends ConsumerWidget {
  const StoryList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final storiesAsync = ref.watch(storiesProvider);

    return Container(
      height: 110,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: storiesAsync.when(
        data: (stories) => ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          itemCount: stories.length,
          itemBuilder: (context, index) {
            final story = stories[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: story.user.username == 'Your story'
                              ? null
                              : LinearGradient(
                                  colors: [
                                    AppColors.storyGradientStart,
                                    AppColors.storyGradientEnd,
                                  ],
                                  begin: Alignment.bottomLeft,
                                  end: Alignment.topRight,
                                ),
                          border: story.user.username == 'Your story' ? Border.all(color: AppColors.grey, width: 1) : null,
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(
                            color: AppColors.black,
                            shape: BoxShape.circle,
                          ),
                          child: CircleAvatar(
                            radius: 30,
                            backgroundColor: AppColors.grey,
                            backgroundImage: CachedNetworkImageProvider(story.user.profileImageUrl),
                          ),
                        ),
                      ),
                      if (story.user.username == 'Your story')
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: const BoxDecoration(
                              color: AppColors.black,
                              shape: BoxShape.circle,
                            ),
                            child: const CircleAvatar(
                              radius: 10,
                              backgroundColor: AppColors.blue,
                              child: Icon(Icons.add, color: AppColors.white, size: 14),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    story.user.username,
                    style: AppTextStyles.secondary.copyWith(fontSize: 11),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            );
          },
        ),
        loading: () => _buildShimmer(),
        error: (_, __) => const Center(child: Text('Error loading stories')),
      ),
    );
  }

  Widget _buildShimmer() {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      itemCount: 8,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Shimmer.fromColors(
          baseColor: AppColors.grey,
          highlightColor: AppColors.grey.withOpacity(0.5),
          child: Column(
            children: [
              Container(
                width: 66,
                height: 66,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                width: 50,
                height: 8,
                color: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
