
import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:flutter/material.dart';

class AuthHeader extends StatelessWidget {
  final String title;

  const AuthHeader({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
      
        SizedBox(height: context.height * 0.04),
        Text(
          title,
          style: context.textTheme.displayLarge!.copyWith(
            color: context.isDarkMode
                ? context.colorScheme.onPrimary
                : context.colorScheme.primary,
          ),
        ),
      ],
    );
  }
}
