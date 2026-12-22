import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/firebase_utils.dart';
import 'package:evently_app/models/category.dart';
import 'package:evently_app/models/event.dart';
import 'package:evently_app/providers/app_theme_provider.dart';
import 'package:evently_app/providers/user_provider.dart';
import 'package:evently_app/ui/screens/event_details/event_details_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class EventItem extends StatelessWidget {
  Event event;
  EventItem({super.key, required this.event});
  late UserProvider userProvider;

  @override
  Widget build(BuildContext context) {
    var width = context.width;
    var height = context.height;
    AppThemeProvider themeProvider = Provider.of<AppThemeProvider>(context);
    userProvider = Provider.of<UserProvider>(context);
    bool isFav = event.usersFav.contains(userProvider.currentUser!.id);

    final category = Category.getAllCategories().firstWhere(
      (c) => c.id == event.id,
      orElse: () => Category.getCategories().first,
    );

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => EventDetailsScreen(event: event),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Theme.of(context).dividerColor, width: 2),
          image: DecorationImage(
            image: AssetImage(
              category.getCategoryImage(themeProvider.isDarkMode()),
            ),
          ),
        ),
        height: height * 0.25,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              margin: EdgeInsets.symmetric(
                horizontal: width * 0.02,
                vertical: height * 0.01,
              ),
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.02,
                vertical: height * 0.01,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Theme.of(context).highlightColor,
                border: Border.all(
                  color: Theme.of(context).dividerColor,
                  width: 2,
                ),
              ),
              child: Text(
                DateFormat('dd/MMM').format(event.eventDate),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(
                horizontal: width * 0.02,
                vertical: height * 0.01,
              ),
              padding: EdgeInsets.symmetric(horizontal: width * 0.02),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Theme.of(context).highlightColor,
                border: Border.all(
                  color: Theme.of(context).dividerColor,
                  width: 2,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      event.title,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  Text(event.usersFav.length.toString()),
                  IconButton(
                    onPressed: () {
                      //todo:add to favorite
                      toggleFav(event);
                    },
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border_outlined,
                      color: Theme.of(context).primaryColor,
                      size: 25,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void toggleFav(Event event) async {
    var collection = FirebaseUtils.getEventCollection();
    String userId = userProvider.currentUser!.id;
    if (event.usersFav.contains(userId)) {
      event.usersFav.remove(userId);
    } else {
      event.usersFav.add(userId);
    }
    await collection.doc(event.eventId).update(event.toMap());
  }
}