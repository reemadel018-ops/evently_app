import 'package:evently_app/core/utils/app_styles.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/providers/app_language_provider.dart';
import 'package:evently_app/providers/app_theme_provider.dart';
import 'package:evently_app/providers/home_provider.dart';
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

    return ChangeNotifierProvider(
      create: (context) => HomeProvider(),
      builder: (context, child) {
        return Column(
          spacing: height * 0.02,
          children: [HeaderSection(), EventsSection(), EventListSection()],
        );
      },
    );
  }
}
