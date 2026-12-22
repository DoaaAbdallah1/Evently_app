import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:evently_app/core/providers/locale_provider.dart';
import 'package:evently_app/core/providers/theme_provider.dart';
import 'package:evently_app/features/main/presentation/widgets/custom_item_data.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

class Header extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final themeProvider = context.watch<ThemeProvider>();
    final localeProvider = context.watch<LocaleProvider>();

    final isDark = context.isDarkMode;
    final currentLanguage = Localizations.localeOf(context).languageCode;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.l10n.welcome,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSecondary,
                ),
              ),
              Text(
                'Doaa Abdallah',
                style: context.textTheme.headlineMedium?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ),

        IconButton(
          onPressed: () {
            themeProvider.changeTheme(
              isDark ? ThemeMode.light : ThemeMode.dark,
            );
          },
          icon: Icon(
            isDark ? Iconsax.sun_1 : Iconsax.moon,
            color: colorScheme.primary,
          ),
        ),
        GestureDetector(
          onTap: () {
            localeProvider.changeLocale(
              Locale(currentLanguage == 'en' ? 'ar' : 'en'),
            );
          },
          child: CustomItemData(
            bgColor: colorScheme.primary,
            child: Text(
              currentLanguage.toUpperCase(),
              style: context.textTheme.labelLarge!.copyWith(
                color: colorScheme.onPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
