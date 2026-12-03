import 'package:evently_app/core/utils/app_assets.dart';
import 'package:evently_app/core/utils/app_routes.dart';
import 'package:evently_app/core/utils/app_styles.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/providers/app_language_provider.dart';
import 'package:evently_app/providers/app_theme_provider.dart';
import 'package:evently_app/ui/common/widgets/custom_elevated_button.dart';
import 'package:evently_app/ui/screens/onboarding/widgets/two_option_switch.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class PersonalizeScreen extends StatelessWidget {
  const PersonalizeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    var localizations = AppLocalizations.of(context)!;
    var textTheme = Theme.of(context).textTheme;
    bool isDark = themeProvider.isDarkMode();
    bool isEnglish = languageProvider.appLanguage == 'en';

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.04,
            vertical: height * 0.02,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: height * 0.02,
            children: [
              Image.asset(
                isDark ? AppAssets.eventlyDark : AppAssets.eventlyLight,
                height: height * 0.04,
              ),
              Expanded(
                child: Image.asset(
                  isDark ? AppAssets.setupDarkImage : AppAssets.setuplightImage,
                  fit: BoxFit.contain,
                ),
              ),
              Text(
                localizations.personalize_your_experience,
                style: textTheme.headlineLarge,
              ),
              Text(
                localizations.personalize_description,
                style: textTheme.bodyLarge?.copyWith(fontSize: 16),
              ),
              // Language
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(localizations.language, style: textTheme.labelMedium),
                  TwoOptionSwitch(
                    firstOption: SwitchOption(text: localizations.english),
                    secondOption: SwitchOption(text: localizations.arabic),
                    isFirstSelected: isEnglish,
                    onFirstTap: () => languageProvider.changeLanguage('en'),
                    onSecondTap: () => languageProvider.changeLanguage('ar'),
                  ),
                ],
              ),
              // Theme
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(localizations.theme, style: textTheme.labelMedium),
                  TwoOptionSwitch(
                    firstOption: const SwitchOption(
                      icon: Icons.light_mode_outlined,
                    ),
                    secondOption: const SwitchOption(
                      icon: Icons.dark_mode_outlined,
                    ),
                    isFirstSelected: !isDark,
                    onFirstTap: () =>
                        themeProvider.changeTheme(ThemeMode.light),
                    onSecondTap: () =>
                        themeProvider.changeTheme(ThemeMode.dark),
                  ),
                ],
              ),
              CustomElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(
                    context,
                    AppRoutes.onboardingRouteName,
                  );
                },
                verticalPadding: height * 0.01,
                child: Text(
                  localizations.lets_start,
                  style: AppStyles.semi20White,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
