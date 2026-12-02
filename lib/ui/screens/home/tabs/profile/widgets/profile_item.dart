// import 'package:evently_app/core/utils/size_utils.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class ProfileItem extends StatelessWidget {
  final String text;
  final Widget item;
  const ProfileItem({super.key, required this.text,required this.item});

  @override
  Widget build(BuildContext context) {
    // var height = context.height;
    // var width = context.widget;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Theme.of(context).highlightColor,
        border: Border.all(color: Theme.of(context).disabledColor, width: 2),
      ),
      child: ListTile(
        title: Text(text, style: Theme.of(context).textTheme.headlineMedium),
        trailing: item,
      ),
    );
  }
}
