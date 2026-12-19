
import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:flutter/material.dart';

class AuthDivider extends StatelessWidget {
  const AuthDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: context.width * 0.04,
      children: [
        Expanded(
          child: Divider(
            height: 2,
            color: context.colorScheme.outline,
          ),
        ),
        Text(
          context.l10n.or,
          style: context.textTheme.titleMedium!.copyWith(
            color: context.colorScheme.primary,
          ),
        ),
        Expanded(
          child: Divider(
            height: 2,
            color: context.colorScheme.outline,
          ),
        ),
      ],
    );
  }
}
