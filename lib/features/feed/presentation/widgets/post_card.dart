
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:instagram_asssignment/core/models/models.dart';
import 'package:instagram_asssignment/core/theme/app_theme.dart';
import 'package:instagram_asssignment/core/utils/ui_utils.dart';
import 'package:instagram_asssignment/features/feed/presentation/widgets/pinch_to_zoom_image.dart';
import 'package:instagram_asssignment/features/feed/presentation/providers/feed_provider.dart';

class PostCard extends ConsumerStatefulWidget {
  final Post post;
  const PostCard({super.key, required this.post});

  @override
  ConsumerState<PostCard> createState() => _PostCardState();
}

class _PostCardState extends ConsumerState<PostCard> {
  int _currentImageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(),
        _buildMediaCarousel(),
        _buildActionsRow(),
        _buildPostInfo(),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _buildHeader() {
    return ListTile(
      dense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12),
      leading: CircleAvatar(
        radius: 16,
        backgroundImage: CachedNetworkImageProvider(widget.post.user.profileImageUrl),
      ),
      title: Row(
        children: [
          Text(widget.post.user.username, style: AppTextStyles.username),
          if (widget.post.user.isVerified) ...[
            const SizedBox(width: 4),
            const Icon(Icons.verified, size: 14, color: AppColors.blue),
          ],
        ],
      ),
      subtitle: widget.post.isSponsored
          ? const Text('Ad', style: AppTextStyles.secondary)
          : (widget.post.audioTitle != null
              ? Row(
                  children: [
                    const Icon(Icons.music_note, size: 12, color: AppColors.white),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        widget.post.audioTitle!,
                        style: AppTextStyles.secondary.copyWith(fontSize: 11, color: AppColors.white),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                )
              : null),
      trailing: widget.post.isSponsored
          ? TextButton(
              onPressed: () => showUnimplementedSnackbar(context),
              style: TextButton.styleFrom(
                backgroundColor: AppColors.grey,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text('Follow', style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold)),
            )
          : IconButton(
              icon: const Icon(Icons.more_vert, color: AppColors.white),
              onPressed: () => showUnimplementedSnackbar(context),
            ),
    );
  }

  Widget _buildMediaCarousel() {
    return Stack(
      children: [
        GestureDetector(
          onDoubleTap: () => ref.read(feedProvider.notifier).toggleLike(widget.post.id),
          child: CarouselSlider(
            items: widget.post.imageUrls.map((url) {
              return PinchToZoomImage(imageUrl: url);
            }).toList(),
            options: CarouselOptions(
              aspectRatio: 1,
              viewportFraction: 1.0,
              enableInfiniteScroll: false,
              onPageChanged: (index, reason) {
                setState(() {
                  _currentImageIndex = index;
                });
              },
            ),
          ),
        ),
        if (widget.post.imageUrls.length > 1)
          Positioned(
            top: 12,
            right: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${_currentImageIndex + 1}/${widget.post.imageUrls.length}',
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildActionsRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        children: [
          _buildActionButton(
            widget.post.isLiked ? Icons.favorite : Icons.favorite_border,
            '${widget.post.likesCount}',
            color: widget.post.isLiked ? Colors.red : AppColors.white,
            onPressed: () => ref.read(feedProvider.notifier).toggleLike(widget.post.id),
          ),
          _buildActionButton(
            Icons.mode_comment_outlined,
            '${widget.post.commentsCount}',
            onPressed: () => showUnimplementedSnackbar(context),
          ),
          _buildActionButton(
            Icons.repeat,
            '48', // Mocking repost count from image
            onPressed: () => showUnimplementedSnackbar(context),
          ),
          IconButton(
            icon: const Icon(Icons.send_outlined, color: AppColors.white),
            onPressed: () => showUnimplementedSnackbar(context),
          ),
          const Spacer(),
          if (widget.post.imageUrls.length > 1)
            AnimatedSmoothIndicator(
              activeIndex: _currentImageIndex,
              count: widget.post.imageUrls.length,
              effect: const ScrollingDotsEffect(
                dotWidth: 6,
                dotHeight: 6,
                activeDotColor: AppColors.blue,
                dotColor: AppColors.lightGrey,
              ),
            ),
          const Spacer(),
          IconButton(
            icon: Icon(
              widget.post.isSaved ? Icons.bookmark : Icons.bookmark_border,
              color: AppColors.white,
            ),
            onPressed: () => ref.read(feedProvider.notifier).toggleSave(widget.post.id),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label, {Color color = AppColors.white, VoidCallback? onPressed}) {
    return InkWell(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          children: [
            Icon(icon, color: color, size: 26),
            const SizedBox(width: 4),
            Text(
              label,
              style: const TextStyle(color: AppColors.white, fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPostInfo() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${widget.post.likesCount} likes',
            style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.white),
          ),
          const SizedBox(height: 4),
          RichText(
            text: TextSpan(
              style: AppTextStyles.caption,
              children: [
                TextSpan(
                  text: '${widget.post.user.username} ',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(text: widget.post.caption),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'View all ${widget.post.commentsCount} comments',
            style: AppTextStyles.secondary,
          ),
          const SizedBox(height: 4),
          Text(
            _getTimeAgo(widget.post.timestamp),
            style: AppTextStyles.secondary.copyWith(fontSize: 10),
          ),
        ],
      ),
    );
  }

  String _getTimeAgo(DateTime timestamp) {
    final diff = DateTime.now().difference(timestamp);
    if (diff.inMinutes < 60) return '${diff.inMinutes} minutes ago';
    if (diff.inHours < 24) return '${diff.inHours} hours ago';
    return '${diff.inDays} days ago';
  }
}
