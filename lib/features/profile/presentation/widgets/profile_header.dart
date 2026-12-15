import 'package:evently_app/core/constants/app_assets.dart';
import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:evently_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 55,
          backgroundImage: AssetImage(AppAssets.profileImg),
        ),

        SizedBox(height: context.width * 0.04),

        Text('Your Name', style: context.textTheme.displayMedium),

        SizedBox(height: context.width * 0.015),

        Text(
          'email@example.com',
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.isDarkMode
                ? context.colorScheme.onSecondary
                : AppColors.lightSecondaryText,
          ),
        ),
      ],
    );
  }
}
