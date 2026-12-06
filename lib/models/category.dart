import 'package:evently_app/core/utils/app_assets.dart';
import 'package:material_ui/material_ui.dart';

class Category {
  int id;
  String nameAr;
  String nameEn;
  String imageDark;
  String imageLight;
  IconData icon;

  Category({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.imageDark,
    required this.imageLight,
    required this.icon,
  });

  static List<Category> getAllCategories() {
    return [
      Category(
        id: 0,
        nameAr: 'الكل',
        nameEn: 'All',
        imageDark: '',
        imageLight: '',
        icon: Icons.grid_view_outlined,
      ),

      Category(
        id: 1,
        nameAr: 'الرياضة',
        nameEn: 'Sport',
        imageDark: AppAssets.sportDarkImage,
        imageLight: AppAssets.sportLightImage,
        icon: Icons.directions_bike_outlined,
      ),

      Category(
        id: 2,
        nameAr: 'عيد الميلاد',
        nameEn: 'Birthday',
        imageDark: AppAssets.birthdayDarkImage,
        imageLight: AppAssets.birthdayLightImage,
        icon: Icons.cake_rounded,
      ),

      Category(
        id: 3,
        nameAr: 'اجتماع',
        nameEn: 'Meeting',
        imageDark: AppAssets.meetingDarkImage,
        imageLight: AppAssets.meetingLightImage,
        icon: Icons.laptop_mac,
      ),

      Category(
        id: 4,
        nameAr: 'المعرض',
        nameEn: 'Exhibition',
        imageDark: AppAssets.exhibitionDarkImage,
        imageLight: AppAssets.exhibitionlightImage,
        icon: Icons.menu_book_rounded,
      ),

      Category(
        id: 5,
        nameAr: 'نادي الكتاب',
        nameEn: 'Book Club',
        imageDark: AppAssets.bookClubDarkImage,
        imageLight: AppAssets.bookClubLightImage,
        icon: Icons.bookmark_outline_outlined,
      ),
    ];
  }

  static List<Category> getCategories() => getAllCategories().sublist(1);

  String getCategoryName(String languageCode) =>
      languageCode == 'ar' ? nameAr : nameEn;

  String getCategoryImage(bool isDark) => isDark ? imageDark : imageLight;
}