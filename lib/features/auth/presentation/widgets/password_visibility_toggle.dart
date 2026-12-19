
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class PasswordVisibilityToggle extends StatelessWidget {
  final bool isVisible;
  final VoidCallback onTap;
  final Color? color;

  const PasswordVisibilityToggle({
    super.key,
    required this.isVisible,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      splashRadius: 20,
      icon: Icon(
        isVisible ? Iconsax.eye : Iconsax.eye_slash,
        color: color ?? Theme.of(context).colorScheme.onSurfaceVariant,
        size: 20,
      ),
    );
  }
}
