import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_styles.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/firebase_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/models/category.dart';
import 'package:evently_app/models/event.dart';
import 'package:evently_app/providers/app_language_provider.dart';
import 'package:evently_app/providers/app_theme_provider.dart';
import 'package:evently_app/ui/common/widgets/custom_elevated_button.dart';
import 'package:evently_app/ui/common/widgets/custom_text_field.dart';
import 'package:evently_app/ui/common/widgets/dialog_utils.dart';
import 'package:evently_app/ui/screens/add_event/widget/custom_date_time_widget.dart';
import 'package:evently_app/ui/screens/home/tabs/widget/category_item.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class EditEventScreen extends StatefulWidget {
  final Event event;

  const EditEventScreen({super.key, required this.event});

  @override
  State<EditEventScreen> createState() => _EditEventScreenState();
}

class _EditEventScreenState extends State<EditEventScreen> {
  late List<Category> categoriesList;
  late int selectedIndex;
  late TextEditingController titleController;
  late TextEditingController descriptionController;
  late DateTime selectedDate;
  TimeOfDay? selectedTime;
  late String formatTime;
  late AppLanguageProvider languageProvider;
  var formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    categoriesList = Category.getCategories();
    selectedIndex = categoriesList.indexWhere((c) => c.id == widget.event.id);
    if (selectedIndex == -1) selectedIndex = 0;
    titleController = TextEditingController(text: widget.event.title);
    descriptionController = TextEditingController(text: widget.event.desc);
    selectedDate = widget.event.eventDate;
    
    formatTime = widget.event.eventTime;
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var local = AppLocalizations.of(context)!;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    languageProvider = Provider.of<AppLanguageProvider>(context);
    var width = context.width;
    var height = context.height;
    var formatDate = DateFormat(
      'MMM d, yyyy',
      languageProvider.appLanguage,
    ).format(selectedDate);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          local.edit_event,
          style: Theme.of(context).textTheme.titleSmall,
        ),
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
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.02,
            vertical: height * 0.02,
          ),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: height * 0.01,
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
                        categoriesList[selectedIndex].getCategoryImage(
                          themeProvider.isDarkMode(),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: height * 0.06,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          selectedIndex = index;
                          setState(() {});
                        },
                        child: CategoryItem(
                          isSelected: selectedIndex == index,
                          category: categoriesList[index],
                        ),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(width: width * 0.02);
                    },
                    itemCount: categoriesList.length,
                  ),
                ),
                Text(
                  local.title,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                CustomTextField(
                  controller: titleController,
                  hintText: local.event_title,
                  hintStyle: Theme.of(context).textTheme.bodyLarge,
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return local.please_enter_title;
                    }
                    return null;
                  },
                ),
                Text(
                  local.description,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                CustomTextField(
                  controller: descriptionController,
                  hintText: local.event_description,
                  hintStyle: Theme.of(context).textTheme.bodyLarge,
                  maxLines: 6,
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return local.please_enter_description;
                    }
                    return null;
                  },
                ),
                CustomDateTimeWidget(
                  icon: Icons.date_range_outlined,
                  eventDateOrTime: local.event_date,
                  chooseDateOrTime: formatDate,
                  onPressed: chooseDate,
                ),
                CustomDateTimeWidget(
                  icon: Icons.timer_outlined,
                  eventDateOrTime: local.event_time,
                  chooseDateOrTime: formatTime,
                  onPressed: chooseTime,
                ),
                CustomElevatedButton(
                  verticalPadding: height * 0.01,
                  onPressed: updateEvent,
                  child: Text(
                    local.update_event,
                    style: AppStyles.medium20WhiteDarkColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void chooseDate() async {
    var chosenDate = await showDatePicker(
      context: context,
      locale: Locale(languageProvider.appLanguage),
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (chosenDate != null) {
      selectedDate = chosenDate;
      setState(() {});
    }
  }

  void chooseTime() async {
    var chosenTime = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
    );
    if (chosenTime != null) {
      selectedTime = chosenTime;
      formatTime = chosenTime.format(context);
      setState(() {});
    }
  }

  void updateEvent() async {
    if (formKey.currentState?.validate() != true) return;

    var local = AppLocalizations.of(context)!;
    var category = categoriesList[selectedIndex];
    var isDark = Provider.of<AppThemeProvider>(
      context,
      listen: false,
    ).isDarkMode();

    var updatedEvent = Event(
      eventId: widget.event.eventId,
      id: category.id,
      title: titleController.text.trim(),
      desc: descriptionController.text.trim(),
      image: category.getCategoryImage(isDark),
      eventDate: selectedDate,
      eventName: category.getCategoryName(languageProvider.appLanguage),
      eventTime: formatTime,
      usersFav: widget.event.usersFav,
    );

    try {
      DialogUtils.showLoading(context: context, loadingMessage: 'Loading...');
      await FirebaseUtils.updateEvent(updatedEvent);
      DialogUtils.hideLoading(context: context);
      DialogUtils.showMessage(
        context: context,
        message: local.event_updated_successfully,
        title: 'Success',
        posActionName: 'Ok',
        onPosAction: () {
          
          Navigator.pop(context);
        },
      );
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