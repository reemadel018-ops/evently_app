import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/firebase_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/models/category.dart';
import 'package:evently_app/models/event.dart';
import 'package:evently_app/providers/app_language_provider.dart';
import 'package:evently_app/providers/app_theme_provider.dart';
import 'package:evently_app/ui/common/widgets/dialog_utils.dart';
import 'package:evently_app/ui/screens/edit_event/edit_event_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class EventDetailsScreen extends StatelessWidget {
  final Event event;

  const EventDetailsScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    var local = AppLocalizations.of(context)!;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    var width = context.width;
    var height = context.height;
    var textTheme = Theme.of(context).textTheme;

    return StreamBuilder(
      stream: FirebaseUtils.getEventStream(event.eventId),
      builder: (context, snapshot) {
      
        final Event? currentEvent = snapshot.hasData
            ? snapshot.data!.data()
            : event;

       
        if (currentEvent == null) {
          return const Scaffold();
        }

        final category = Category.getAllCategories().firstWhere(
          (c) => c.id == currentEvent.id,
          orElse: () => Category.getCategories().first,
        );

        return Scaffold(
          appBar: AppBar(
            title: Text(local.event_details, style: textTheme.titleSmall),
            leading: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.02,
                vertical: height * 0.01,
              ),
              child: IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: Theme.of(context).highlightColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: BorderSide(
                      color: Theme.of(context).dividerColor,
                      width: 2,
                    ),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(
                  Icons.arrow_back_ios_new_outlined,
                  color: themeProvider.isDarkMode()
                      ? AppColors.whiteColor
                      : AppColors.mainLightColor,
                ),
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => EditEventScreen(event: currentEvent),
                    ),
                  );
                },
                icon: Icon(
                  Icons.edit_outlined,
                  color: Theme.of(context).primaryColor,
                ),
              ),
              IconButton(
                onPressed: () {
                  showDeleteDialog(context, currentEvent);
                },
                icon: Icon(Icons.delete_outline, color: AppColors.redColor),
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.04,
                vertical: height * 0.02,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: height * 0.02,
                children: [
                  Container(
                    height: height * 0.25,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        width: 2,
                        color: Theme.of(context).dividerColor,
                      ),
                      image: DecorationImage(
                        fit: BoxFit.fill,
                        image: AssetImage(
                          category.getCategoryImage(themeProvider.isDarkMode()),
                        ),
                      ),
                    ),
                  ),
                  Text(currentEvent.title, style: textTheme.headlineMedium),
                  Container(
                    padding: EdgeInsets.all(width * 0.03),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Theme.of(context).highlightColor,
                      border: Border.all(
                        color: Theme.of(context).dividerColor,
                        width: 2,
                      ),
                    ),
                    child: Row(
                      spacing: width * 0.03,
                      children: [
                        Container(
                          padding: EdgeInsets.all(width * 0.025),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Theme.of(
                              context,
                            ).primaryColor.withValues(alpha: 0.15),
                          ),
                          child: Icon(
                            Icons.calendar_month_outlined,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              DateFormat(
                                'd MMMM',
                                languageProvider.appLanguage,
                              ).format(currentEvent.eventDate),
                              style: textTheme.bodySmall,
                            ),
                            Text(
                              currentEvent.eventTime,
                              style: textTheme.bodyLarge,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Text(local.description, style: textTheme.headlineMedium),
                  Container(
                    padding: EdgeInsets.all(width * 0.04),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Theme.of(context).highlightColor,
                      border: Border.all(
                        color: Theme.of(context).dividerColor,
                        width: 2,
                      ),
                    ),
                    child: Text(currentEvent.desc, style: textTheme.bodySmall),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void showDeleteDialog(BuildContext context, Event event) {
    var local = AppLocalizations.of(context)!;
    DialogUtils.showMessage(
      context: context,
      title: local.delete_event,
      message: local.delete_event_message,
      posActionName: local.yes,
      onPosAction: () {
        deleteEvent(context, event);
      },
      negActionName: local.no,
    );
  }

  void deleteEvent(BuildContext context, Event event) async {
    try {
      DialogUtils.showLoading(context: context, loadingMessage: 'Loading...');
      await FirebaseUtils.deleteEvent(event.eventId);
      DialogUtils.hideLoading(context: context);

      Navigator.pop(context);
    } catch (e) {
      DialogUtils.hideLoading(context: context);
      DialogUtils.showMessage(
        context: context,
        message: e.toString(),
        title: 'Error',
        posActionName: 'Ok',
      );
    }
  }
}