
import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:flutter/material.dart';

class AuthNavigationText extends StatelessWidget {
  final String title;
  final String actionText;
  final VoidCallback onTap;

  const AuthNavigationText({
    super.key,
    required this.title,
    required this.actionText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 4,
        children: [
          Text(
            title,
            style: context.textTheme.bodyMedium!.copyWith(
              color: context.colorScheme.onSecondary,
            ),
          ),
          GestureDetector(
            onTap: onTap,
            child: Text(
              actionText,
              style: context.textTheme.labelLarge?.copyWith(
                color: context.colorScheme.primary,
                decoration: TextDecoration.underline,
                decorationColor: context.colorScheme.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
