
import 'package:flutter/material.dart';
import 'package:instagram_asssignment/core/theme/app_theme.dart';
import 'package:instagram_asssignment/core/utils/ui_utils.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      color: AppColors.black,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Instagram',
            style: TextStyle(
              fontFamily: 'InstagramSans', // Assuming a custom font or default if not found
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppColors.white,
            ),
          ),
          Row(
            children: [
              _buildIconWithBadge(Icons.favorite_border, context),
              _buildIcon(Icons.send_outlined, context),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildIcon(IconData icon, BuildContext context) {
    return IconButton(
      icon: Icon(icon, color: AppColors.white, size: 28),
      onPressed: () => showUnimplementedSnackbar(context),
    );
  }

  Widget _buildIconWithBadge(IconData icon, BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        IconButton(
          icon: Icon(icon, color: AppColors.white, size: 28),
          onPressed: () => showUnimplementedSnackbar(context),
        ),
        Positioned(
          top: 10,
          right: 10,
          child: Container(
            width: 8,
            height: 8,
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
