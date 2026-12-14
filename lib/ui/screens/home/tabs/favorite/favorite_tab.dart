import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/models/event.dart';
import 'package:evently_app/ui/common/widgets/custom_text_field.dart';
import 'package:evently_app/ui/screens/home/tabs/widget/event_item.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class FavoriteTab extends StatelessWidget {
  const FavoriteTab({super.key});

  @override
  Widget build(BuildContext context) {
    var height = context.height;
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
          child: ListView.separated(
            itemBuilder: (context, index) {
              return EventItem(event: Event(
                id: 1,
                title: 'title', 
                desc: 'desc', 
                image: 'image', 
                eventDate: DateTime.now(), 
                eventName: 'eventName', 
                eventTime: 'eventTime'),);
            },
            separatorBuilder: (context, index) {
              return SizedBox(height: height * 0.02);
            },
            itemCount: 20,
          ),
        ),
      ],
    );
  }
}
