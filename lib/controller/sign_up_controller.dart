import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:get/utils.dart';
import 'package:to_do_list/Screens/home_screen.dart';
import 'package:to_do_list/controller/getxController.dart';
import 'package:to_do_list/main.dart';
import 'package:to_do_list/utils/widgets/snakebar.dart';

class SignUpController {
  static final signUpKey = GlobalKey<FormState>();
  static TextEditingController name = TextEditingController();
  static TextEditingController email = TextEditingController();
  static TextEditingController password = TextEditingController();
  static TextEditingController confirmPassword = TextEditingController();
  static final fireStore = FirebaseFirestore.instance;
  // --------------Sign up-----------
  static Future<void> signUp(Getxcontroller getx) async {
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: email.text.trim(),
            password: password.text.trim(),
          );
      // firestore
      fireStore.collection('User').doc(email.text.trim()).set({
        'name': name.text.trim(),
        'tasks': [],
      });
      pref.setString('email', email.text.trim());
      pref.setBool('isLogined', true);
      showCustomSnackbar(
        title: 'Done',
        subtitle: 'Sign Up sucessfull',
        backgroundColor: Colors.green,
        icon: Icons.login,
      );
      Get.off(() => HomeScreen(email: email.text.trim()), transition: .fade);
      log("User registered: ${userCredential.user?.email}");
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        getx.isLoddingSignUp.value = false;
        showCustomSnackbar(
          title: 'Failed to sign up ',
          subtitle: 'User with already exists for this email',
          backgroundColor: Colors.red,
          icon: Icons.error,
        );
        log('The account already exists for that email.');
      }
    } catch (e) {
      getx.isLoddingSignUp.value = false;
      showCustomSnackbar(
        title: 'Failed to sign up ',
        subtitle: 'Somthing went wrong please try again later',
        backgroundColor: Colors.red,
        icon: Icons.error,
      );
      log("Failed to register: $e");
    }
  }
}
