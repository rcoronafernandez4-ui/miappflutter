import 'package:flutter/material.dart';
import '../models/user_model.dart';

class UserProvider extends ChangeNotifier {
  UserModel? _user;

  UserModel? get user => _user;

  void login(String name) {
    _user = UserModel(name: name);
    notifyListeners();
  }

  void addPoints(int value) {
    if (_user != null) {
      _user!.points += value;
      notifyListeners();
    }
  }
}