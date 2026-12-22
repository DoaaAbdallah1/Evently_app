import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class HomeBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const HomeBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      backgroundColor: context.isDarkMode
          ? context.colorScheme.surface
          : context.colorScheme.secondary,
      onTap: onTap,
      items: [
        BottomNavigationBarItem(
          icon: const Icon(Iconsax.home),
          activeIcon: const Icon(Iconsax.home_15),
          label: context.l10n.home,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Iconsax.heart),
          activeIcon: const Icon(Iconsax.heart5),
          label: context.l10n.favorite,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Iconsax.user),
          activeIcon: const Icon(Iconsax.user),
          label: context.l10n.profile,
        ),
      ],
    );
  }
}
