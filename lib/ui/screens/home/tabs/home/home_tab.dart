import 'package:evently_app/core/utils/app_styles.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/providers/app_language_provider.dart';
import 'package:evently_app/providers/app_theme_provider.dart';
import 'package:evently_app/ui/screens/home/tabs/home/widget/event_list_section.dart';
import 'package:evently_app/ui/screens/home/tabs/home/widget/events_section.dart';
import 'package:evently_app/ui/screens/home/tabs/home/widget/header_section.dart';
import 'package:evently_app/ui/screens/home/tabs/widget/event_item.dart';
import 'package:evently_app/ui/screens/onboarding/widgets/two_option_switch.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  late AppThemeProvider themeProvider;
  late AppLanguageProvider languageProvider;
  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;
    themeProvider = Provider.of<AppThemeProvider>(context);
    languageProvider = Provider.of<AppLanguageProvider>(context);

    return Column(
      spacing: height * 0.02,
      children: [
        HeaderSection(), 
        EventsSection(), 
        EventListSection()],
    );
  }

  //   Widget _builtHeaderSection() {
  //     return Row(
  //       children: [
  //         Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             Text(
  //               AppLocalizations.of(context)!.welcome_back,
  //               style: Theme.of(context).textTheme.bodyLarge,
  //             ),
  //             Text(
  //               'Route Academy',
  //               style: Theme.of(context).textTheme.titleMedium,
  //             ),
  //           ],
  //         ),
  //         Spacer(),
  //         Icon(
  //           themeProvider.isDarkMode()
  //               ? Icons.dark_mode_outlined
  //               : Icons.wb_sunny_outlined,
  //           color: Theme.of(context).primaryColor,
  //           size: 30,
  //         ),
  //         Container(
  //           padding: EdgeInsets.symmetric(
  //             vertical: context.height * 0.007,
  //             horizontal: context.width * 0.02,
  //           ),
  //           margin: EdgeInsetsDirectional.only(start: context.width * 0.02),
  //           decoration: BoxDecoration(
  //             borderRadius: BorderRadius.circular(8),
  //             color: Theme.of(context).primaryColor,
  //           ),
  //           child: Text(
  //             languageProvider.appLanguage.toUpperCase(),
  //             style: AppStyles.semi14White,
  //           ),
  //         ),
  //       ],
  //     );
  //   }

  //   Widget _builtEventListSection() {
  //     return Expanded(
  //       child: ListView.separated(
  //         itemBuilder: (context, index) {
  //           return EventItem();
  //         },
  //         separatorBuilder: (context, index) {
  //           return SizedBox(height: context.height * 0.02);
  //         },
  //         itemCount: 20,
  //       ),
  //     );
  //   }
}
