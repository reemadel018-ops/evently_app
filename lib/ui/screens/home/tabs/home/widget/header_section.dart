import 'package:evently_app/core/utils/app_styles.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/providers/app_language_provider.dart';
import 'package:evently_app/providers/app_theme_provider.dart';
import 'package:evently_app/providers/user_provider.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    var userProvider = Provider.of<UserProvider>(context);

    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context)!.welcome_back,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            Text(
              userProvider.currentUser!.name,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
        Spacer(),
        Icon(
          themeProvider.isDarkMode()
              ? Icons.dark_mode_outlined
              : Icons.wb_sunny_outlined,
          color: Theme.of(context).primaryColor,
          size: 30,
        ),
        Container(
          padding: EdgeInsets.symmetric(
            vertical: context.height * 0.007,
            horizontal: context.width * 0.02,
          ),
          margin: EdgeInsetsDirectional.only(start: context.width * 0.02),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Theme.of(context).primaryColor,
          ),
          child: Text(
            languageProvider.appLanguage.toUpperCase(),
            style: AppStyles.semi14White,
          ),
        ),
      ],
    );
   
  }
}