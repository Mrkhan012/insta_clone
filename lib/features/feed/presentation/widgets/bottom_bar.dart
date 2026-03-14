
import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/ui_utils.dart';

class CustomBottomBar extends StatelessWidget {
  final int currentIndex;
  const CustomBottomBar({super.key, this.currentIndex = 0});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.grey, width: 0.5)),
        color: AppColors.black,
      ),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildIcon(Icons.home_filled, 0, context),
            _buildIcon(Icons.video_collection_outlined, 1, context), // Reels icon
            _buildIconWithBadge(Icons.send_outlined, 2, context, hasBadge: true), // Direct icon with red dot
            _buildIcon(Icons.search, 3, context),
            _buildProfileIconWithBadge(4, hasBadge: true),
          ],
        ),
      ),
    );
  }

  Widget _buildIcon(IconData icon, int index, BuildContext context) {
    bool isSelected = index == currentIndex;
    return GestureDetector(
      onTap: () => showUnimplementedSnackbar(context),
      child: Icon(
        icon,
        color: isSelected ? AppColors.white : AppColors.white, // In IG dark mode they are mostly white
        size: 28,
      ),
    );
  }

  Widget _buildIconWithBadge(IconData icon, int index, BuildContext context, {bool hasBadge = false}) {
    return GestureDetector(
      onTap: () => showUnimplementedSnackbar(context),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Icon(icon, color: AppColors.white, size: 28),
          if (hasBadge)
            Positioned(
              right: -2,
              bottom: -2,
              child: Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.black, width: 1.5),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildProfileIconWithBadge(int index, {bool hasBadge = false}) {
    bool isSelected = index == currentIndex;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: isSelected ? Border.all(color: AppColors.white, width: 1.5) : null,
          ),
          child: const CircleAvatar(
            radius: 13,
            backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=me'),
          ),
        ),
        if (hasBadge)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.black, width: 1.5),
              ),
            ),
          ),
      ],
    );
  }
}
