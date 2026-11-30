import 'package:material_ui/material_ui.dart';

class AppLanguageProvider extends ChangeNotifier {
  String appLanguage = "en";

  void changeLanguage(String newLanguage) {
    if (appLanguage == newLanguage) {
      return;
    } else {
      appLanguage = newLanguage;
      notifyListeners(); 
    }
  }
}
