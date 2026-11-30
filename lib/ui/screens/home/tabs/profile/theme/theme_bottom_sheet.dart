import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_styles.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/providers/app_theme_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class ThemeBottomSheet extends StatefulWidget {
  const ThemeBottomSheet({super.key});

  @override
  State<ThemeBottomSheet> createState() => _ThemeBottomSheetState();
}

class _ThemeBottomSheetState extends State<ThemeBottomSheet> {
  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    // bool isEnglish = languageProvider.appLanguage == 'en';

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: height * 0.03,
      ),
      child: Column(
        spacing: height * 0.04,
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: () {
              themeProvider.changeTheme(ThemeMode.dark);
            },
            child: themeProvider.isDarkMode()
                ? _builtSelectedThemeItem(
                    theme: AppLocalizations.of(context)!.dark,
                  )
                : _builtUnselectedThemeItem(
                    theme: AppLocalizations.of(context)!.dark,
                  ),
          ),
          InkWell(
            onTap: () {
              themeProvider.changeTheme(ThemeMode.light);
            },
            child:( !themeProvider.isDarkMode())
                ? _builtSelectedThemeItem(
                    theme: AppLocalizations.of(context)!.light,
                  )
                : _builtUnselectedThemeItem(
                    theme: AppLocalizations.of(context)!.light,
                  ),
          ),
        ],
      ),
    );
  }

  Widget _builtSelectedThemeItem({required String theme}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          theme,
          style: AppStyles.semi14MainLightColor,
        ),
        Icon(
          Icons.check,
          size: 30,
          color: AppColors.mainLightColor,
        ),
      ],
    );
  }

  Widget _builtUnselectedThemeItem({required String theme}) {
    return Text(
      theme,
      style: AppStyles.semi20Black,
    );
  }
}