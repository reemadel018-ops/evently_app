import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/firebase_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/models/event.dart';
import 'package:evently_app/providers/user_provider.dart';
import 'package:evently_app/ui/common/widgets/custom_text_field.dart';
import 'package:evently_app/ui/screens/home/tabs/widget/event_item.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class FavoriteTab extends StatelessWidget {
  FavoriteTab({super.key});
  late UserProvider userProvider;

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    userProvider = Provider.of<UserProvider>(context);

    return Column(
      spacing: height * 0.02,
      children: [
        CustomTextField(
          hintText: AppLocalizations.of(context)!.search_event,
          hintStyle: Theme.of(context).textTheme.bodyLarge,
          suffixIcon: Icon(
            Icons.search,
            size: 30,
            color: Theme.of(context).primaryColor,
          ),
        ),

        Expanded(
          child: StreamBuilder(
            stream: getFavEvents(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text(snapshot.error.toString()));
              } else {
                var events = snapshot.data ?? [];
                if (events.isEmpty) {
                  return Center(
                    child: Text(
                      AppLocalizations.of(context)!.no_favorite_events_found,
                    ),
                  );
                }

                return ListView.separated(
                  itemBuilder: (context, index) {
                    return EventItem(event: events[index]);
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: height * 0.02);
                  },
                  itemCount: events.length,
                );
              }
            },
          ),
        ),
      ],
    );
  }

  Stream<List<Event>> getFavEvents() {
    String userId = userProvider.currentUser!.id;
    var collection = FirebaseUtils.getEventCollection();
    Stream<QuerySnapshot<Event>> stream;

    stream = collection.where('usersFav', arrayContains: userId).snapshots();

    return stream.map((event) {
      return event.docs.map((e) => e.data()).toList();
    });
  }
}
