import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/models/category.dart';
import 'package:evently_app/ui/screens/home/tabs/widget/category_item.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class EventsSection extends StatefulWidget {
  EventsSection({super.key});

  @override
  State<EventsSection> createState() => _EventsSectionState();
}

class _EventsSectionState extends State<EventsSection> {
  List<Category> categoriesList = Category.getAllCategories();

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    var width = context.width;
    return DefaultTabController(
      length: categoriesList.length,
      child: TabBar(
        onTap: (index) {
          selectedIndex = index;
          setState(() {
            
          });
        },
        tabAlignment: TabAlignment.start,
        labelPadding: EdgeInsets.symmetric(horizontal: width * 0.02),
        dividerColor: AppColors.transparentColor,
        indicatorColor: AppColors.transparentColor,
        isScrollable: true,
        tabs: categoriesList.map((Category) {
          return CategoryItem(
            isSelected: selectedIndex==categoriesList.indexOf(Category), 
            category: Category);
        }).toList(),
      ),
    );
  }
}
