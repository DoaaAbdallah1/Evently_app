
import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:evently_app/core/providers/locale_provider.dart';
import 'package:evently_app/core/providers/theme_provider.dart';
import 'package:evently_app/features/profile/presentation/widgets/language_option.dart';
import 'package:evently_app/features/profile/presentation/widgets/profile_header.dart';
import 'package:evently_app/features/profile/presentation/widgets/profile_setting_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';

class ProfilePage extends StatelessWidget {
  final VoidCallback onLogout;

  const ProfilePage({
    super.key,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final selectedTheme = context.watch<ThemeProvider>().themeMode;

    final isDarkMode = selectedTheme == ThemeMode.dark ||
        (selectedTheme == ThemeMode.system &&
            Theme.of(context).brightness == Brightness.dark);

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.profile),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(context.width * 0.05),
          child: Column(
            children: [
              SizedBox(height: context.width * 0.05),

              const ProfileHeader(),

              SizedBox(height: context.width * 0.08),

              // Theme setting
              ProfileSettingTile(
                title: context.l10n.darkMode,
                child: Switch(
                  value: isDarkMode,
                  materialTapTargetSize:
                      MaterialTapTargetSize.shrinkWrap,
                  onChanged: (value) {
                    context.read<ThemeProvider>().changeTheme(
                      value ? ThemeMode.dark : ThemeMode.light,
                    );
                  },
                ),
              ),

              SizedBox(height: context.width * 0.03),

              // Language setting
              ProfileSettingTile(
                title: context.l10n.language,
                onTap: () => _showLanguageBottomSheet(context),
                child: Icon(
                  context.isRTL
                      ? Iconsax.arrow_left_2
                      : Iconsax.arrow_right_3,
                  color: colorScheme.primary,
                ),
              ),

              SizedBox(height: context.width * 0.03),

              // Logout
              ProfileSettingTile(
                title: context.l10n.logout,
                onTap: onLogout,
                child: Icon(
                  context.isRTL
                      ? Iconsax.logout
                      : Iconsax.logout_1,
                  color: colorScheme.error,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLanguageBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (bottomSheetContext) {
        return Consumer<LocaleProvider>(
          builder: (context, provider, child) {
            final selectedLanguage =
                Localizations.localeOf(context).languageCode;

            return Padding(
              padding: EdgeInsets.all(context.width * 0.05),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    context.l10n.language,
                    style: context.textTheme.titleLarge,
                  ),

                  SizedBox(height: context.width * 0.05),

                  LanguageOption(
                    title: 'English',
                    isSelected: selectedLanguage == 'en',
                    onTap: () {
                      provider.changeLocale(const Locale('en'));
                      Navigator.pop(bottomSheetContext);
                    },
                  ),

                  LanguageOption(
                    title: 'العربية',
                    isSelected: selectedLanguage == 'ar',
                    onTap: () {
                      provider.changeLocale(const Locale('ar'));
                      Navigator.pop(bottomSheetContext);
                    },
                  ),

                  SizedBox(height: context.width * 0.03),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
