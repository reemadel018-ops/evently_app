import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/ui/screens/home/tabs/widget/event_item.dart';
import 'package:flutter/widgets.dart';

class EventListSection extends StatelessWidget {
  const EventListSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        itemBuilder: (context, index) {
          return EventItem();
        },
        separatorBuilder: (context, index) {
          return SizedBox(height: context.height * 0.02);
        },
        itemCount: 20,
      ),
    );
  }
}