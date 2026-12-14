import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/models/category.dart';
import 'package:evently_app/providers/home_provider.dart';
import 'package:evently_app/ui/screens/home/tabs/widget/category_item.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class EventsSection extends StatelessWidget {
  EventsSection({super.key});

  List<Category> categoriesList = Category.getAllCategories();

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<HomeProvider>(context);
    var width = context.width;
    return DefaultTabController(
      length: categoriesList.length,
      child: TabBar(
        onTap: provider.changeTabIndex,
        tabAlignment: TabAlignment.start,
        labelPadding: EdgeInsets.symmetric(horizontal: width * 0.02),
        dividerColor: AppColors.transparentColor,
        indicatorColor: AppColors.transparentColor,
        isScrollable: true,
        tabs: categoriesList.map((Category) {
          return CategoryItem(
            isSelected: provider.tabIndex == categoriesList.indexOf(Category),
            category: Category,
          );
        }).toList(),
      ),
    );
  }
}
