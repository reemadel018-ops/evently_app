import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/firebase_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/models/event.dart';
import 'package:evently_app/providers/home_provider.dart';
import 'package:evently_app/ui/screens/home/tabs/widget/event_item.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class EventListSection extends StatelessWidget {
  EventListSection({super.key});

  List<Event> events = [];

  // @override
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<HomeProvider>(context);

    var height = context.height;
    return Expanded(
      child: StreamBuilder(
        stream: getEventsStream(provider.tabIndex),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          } else {
            var eventsList = snapshot.data ?? [];
            if (eventsList.isEmpty) {
              return Center(
                child: Text(AppLocalizations.of(context)!.no_events_found),
              );
            }
            return ListView.separated(
              itemBuilder: (context, index) {
                return EventItem(event: eventsList[index]);
              },
              separatorBuilder: (context, index) {
                return SizedBox(height: height * 0.02);
              },
              itemCount: eventsList.length,
            );
          }
        },
      ),
    );
  }

  Stream<List<Event>> getEventsStream(int id) {
    var collection = FirebaseUtils.getEventCollection();
    Stream<QuerySnapshot<Event>> stream;
    if (id == 0) {
      stream = collection.snapshots();
    } else {
      stream = collection.where('id', isEqualTo: id).snapshots();
    }
    return stream.map((event) {
      return event.docs.map((e) => e.data()).toList();
    });
  }
}
