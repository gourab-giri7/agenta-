import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:to_do_list/Screens/logIn_Screen.dart';
import 'package:to_do_list/controller/logInController.dart';
import 'package:to_do_list/data/login_data.dart';

void profileDialog(context) {
  Get.dialog(
    transitionCurve: Curves.easeInOutBack,
    transitionDuration: Duration(milliseconds: 500),
    AlertDialog(
      insetPadding: EdgeInsets.all(0),
      contentPadding: EdgeInsets.all(0),
      content: Container(
        padding: EdgeInsets.all(10),
        height: MediaQuery.heightOf(context) / 3,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: .spaceAround,
          children: [
            Container(
              height: 130,
              width: 130,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(100)),
                image: DecorationImage(
                  image: AssetImage('assets/profile.jpeg'),
                ),
                border: Border.all(color: Colors.blue, width: 4),
              ),
            ),
            Column(
              children: [
                Text(
                  LoginData.name,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  LoginData.email,
                  style: TextStyle(
                    color: Colors.black.withValues(alpha: .5),
                    fontSize: 15,
                  ),
                ),
              ],
            ),
            InkWell(
              onTap: () {
                Logincontroller.logOut();
                Get.offAll(() => LoginScreen(), transition: .fade);
              },
              child: Container(
                height: 45,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(0, 0),
                      blurRadius: 2,
                      color: Colors.blue,
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    'Log Out',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
