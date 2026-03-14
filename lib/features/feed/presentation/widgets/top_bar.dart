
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
              IconButton(
                icon: const Icon(Icons.favorite_border, color: AppColors.white),
                onPressed: () => showUnimplementedSnackbar(context),
              ),
              IconButton(
                icon: const Icon(Icons.send_outlined, color: AppColors.white),
                onPressed: () => showUnimplementedSnackbar(context),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
