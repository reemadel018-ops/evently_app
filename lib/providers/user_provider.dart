import 'package:evently_app/models/my_user.dart';
import 'package:material_ui/material_ui.dart';

class UserProvider extends ChangeNotifier {
  MyUser? currentUser;

  void updateUser(MyUser newUser) {
    currentUser = newUser;
    notifyListeners();
  }
}
