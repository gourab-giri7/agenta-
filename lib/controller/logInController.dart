import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:to_do_list/Screens/home_screen.dart';
import 'package:to_do_list/controller/getxController.dart';
import 'package:to_do_list/main.dart';
import 'package:to_do_list/utils/widgets/snakebar.dart';

class Logincontroller {
  static final loginKey = GlobalKey<FormState>();
  static TextEditingController email = TextEditingController();
  static TextEditingController password = TextEditingController();
  // -------------login----------
  static Future<void> login(Getxcontroller getx) async {
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
            email: email.text.trim(),
            password: password.text.trim(),
          );
      pref.setString('email', email.text.trim());
      pref.setBool('isLogined', true);
      showCustomSnackbar(
        title: 'Done',
        subtitle: 'Login sucessfull',
        backgroundColor: Colors.green,
        icon: Icons.login,
      );
      Get.off(() => HomeScreen(email: email.text.trim()), transition: .fade);
      log("User logged in: ${userCredential.user?.email}");
    } catch (e) {
      getx.isLoddingLogin.value = false;
      showCustomSnackbar(
        title: 'Failed to login ',
        subtitle: 'Please check the id password and try again',
        backgroundColor: Colors.red,
        icon: Icons.error,
      );
      log("Failed to login: $e");
    }
  }

  static void logOut() async {
    try {
      await FirebaseAuth.instance.signOut();
      showCustomSnackbar(
        title: 'Done',
        subtitle: 'Log out sucessfull',
        backgroundColor: Colors.green,
        icon: Icons.login,
      );
      pref.setBool('isLogined', false);
    } catch (e) {
      showCustomSnackbar(
        title: 'Failed to log out ',
        subtitle: 'Somthing went worng please try again later.',
        backgroundColor: Colors.red,
        icon: Icons.error,
      );
      log("Failed to login: $e");
    }
  }

  static void forgotPassword() {}
}
