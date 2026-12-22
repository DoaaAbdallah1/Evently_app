import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:flutter/material.dart';

class ProfileSettingTile extends StatelessWidget {
  final String title;
  final Widget child;
  final VoidCallback? onTap;

  const ProfileSettingTile({
    super.key,
    required this.title,
    required this.child,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color:context.isDarkMode?colorScheme.secondary: colorScheme.onPrimary,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: colorScheme.outline),
        ),
        child: Row(
          children: [
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
            child,
          ],
        ),
      ),
    );
  }
}