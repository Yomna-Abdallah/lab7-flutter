import 'dart:convert';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:day3/data/models/user_models.dart';
import 'package:day3/data/servecis/auth_servicies.dart';

class UserProvider with ChangeNotifier {
  final formKey = GlobalKey<FormBuilderState>();
  final usernmaeController = TextEditingController();
  final passwordController = TextEditingController();
  AuthServicies authServises = AuthServicies();
  UserModel? userModel;

  UserProvider() {
    loadData();
  }

  Future<void> loadData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? data = prefs.getString("userData");

    if (data != null) {
      print(data);
      final decoded = jsonDecode(data) as Map<String, dynamic>;
      userModel = UserModel.fromJson(decoded);
    } else {
      userModel = null;
    }
    notifyListeners();
  }

  Future<void> login(BuildContext context) async {
    if (formKey.currentState?.saveAndValidate() ?? false) {
      userModel = await authServises.login(
        usernmaeController.text,
        passwordController.text,
      );

      if (userModel != null) {
        final prefs = await SharedPreferences.getInstance();
        prefs.setString("userData", jsonEncode(userModel!.toJson()));
        prefs.setBool('isLogin', true);

        Navigator.pushReplacementNamed(context, "/home");
      }

      notifyListeners();
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    userModel = null;
    notifyListeners();
  }
}
