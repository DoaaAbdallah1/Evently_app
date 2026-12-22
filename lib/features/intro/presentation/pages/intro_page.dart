import 'package:evently_app/core/constants/app_assets.dart';
import 'package:evently_app/core/constants/app_text_style.dart';
import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:evently_app/core/providers/locale_provider.dart';
import 'package:evently_app/core/providers/theme_provider.dart';
import 'package:evently_app/core/routes/app_router.dart';
import 'package:evently_app/features/intro/presentation/widgets/language_selector.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {


  // 2. Called once when the State object is created.
  @override
  void initState() {
    super.initState();
    print("InitState called");
    
  }

  // 3. Called after initState and when dependencies change.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    print("Did change dependencies called");
  }

  @override
  Widget build(BuildContext context) {
    print("Build called");
    final colorScheme = context.colorScheme;
    final selectedTheme = context.watch<ThemeProvider>().themeMode;

    final isDarkSelected =
        selectedTheme == ThemeMode.dark ||
        (selectedTheme == ThemeMode.system &&
            MediaQuery.platformBrightnessOf(context) == Brightness.dark);

    final isLightSelected =
        selectedTheme == ThemeMode.light ||
        (selectedTheme == ThemeMode.system &&
            MediaQuery.platformBrightnessOf(context) == Brightness.light);
    final selectedLanguage = Localizations.localeOf(context).languageCode;

    return Scaffold(
      appBar: AppBar(
        title: Image.asset(
          AppAssets.logo,
          color: colorScheme.primary,
          width: context.width * 0.35,
        ),
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(context.width * 0.05),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: context.width * 0.05,
                children: [
                  Image.asset(
                    AppAssets.intrImgTheme,
                    color: context.isDarkMode
                        ? colorScheme.onPrimary
                        : colorScheme.primary,
                    width: context.width,
                  ),

                  Text(
                    context.l10n.personalizeTitle,
                    style: context.textTheme.displayMedium,
                  ),

                  Text(
                    context.l10n.personalizeDescription,
                    style: AppTextStyle.regular14Line150.copyWith(
                      color: colorScheme.onSecondary,
                    ),
                  ),

                  Row(
                    children: [
                      Text(
                        context.l10n.language,
                        style: context.textTheme.headlineMedium!.copyWith(
                          color: context.isDarkMode
                              ? colorScheme.onPrimary
                              : colorScheme.primary,
                        ),
                      ),
                      const Spacer(),

                      LanguageSelector(
                        isSelected: selectedLanguage == 'en',
                        onTap: () {
                          context.read<LocaleProvider>().changeLocale(
                            const Locale('en'),
                          );
                        },
                        child: Text(context.l10n.english),
                      ),

                      SizedBox(width: context.width * 0.02),

                      LanguageSelector(
                        isSelected: selectedLanguage == 'ar',
                        onTap: () {
                          context.read<LocaleProvider>().changeLocale(
                            const Locale('ar'),
                          );
                        },
                        child: Text(context.l10n.arabic),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      Text(
                        context.l10n.theme,
                        style: context.textTheme.headlineMedium!.copyWith(
                          color: context.isDarkMode
                              ? colorScheme.onPrimary
                              : colorScheme.primary,
                        ),
                      ),
                      const Spacer(),

                      // Light Theme
                      LanguageSelector(
                        isSelected: isLightSelected,
                        onTap: () {
                          context.read<ThemeProvider>().changeTheme(
                            ThemeMode.light,
                          );
                        },
                        child: const Icon(Icons.light_mode_outlined),
                      ),

                      SizedBox(width: context.width * 0.02),

                      // Dark Theme
                      LanguageSelector(
                        isSelected: isDarkSelected,
                        onTap: () {
                          context.read<ThemeProvider>().changeTheme(
                            ThemeMode.dark,
                          );
                        },
                        child: const Icon(Icons.dark_mode_outlined),
                      ),
                    ],
                  ),

                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, AppRoutes.login);
                    },
                    child: Text(context.l10n.getStarted),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
