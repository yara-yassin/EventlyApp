import 'package:evently_app/core/model/user_model.dart';
import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  UserModel? currentUser;

  void updateUser(UserModel newUser) {
    currentUser = newUser;
    notifyListeners();
  }

  void clearUser() {
    currentUser = null;
    notifyListeners();
  }
}
