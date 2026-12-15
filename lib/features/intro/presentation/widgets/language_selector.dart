import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:flutter/material.dart';

class LanguageSelector extends StatelessWidget {
  final Widget child;
  final bool isSelected;
  final VoidCallback onTap;

  const LanguageSelector({
    super.key,
    required this.child,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    final foregroundColor = isSelected
        ? colorScheme.onPrimary
        : context.isDarkMode
            ? colorScheme.onPrimary
            : colorScheme.primary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? colorScheme.primary
              : colorScheme.secondary,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: colorScheme.outline),
        ),
        alignment: Alignment.center,
        child: IconTheme(
          data: IconThemeData(color: foregroundColor),
          child: DefaultTextStyle(
            style: Theme.of(context).textTheme.labelLarge!.copyWith(
              color: foregroundColor,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}