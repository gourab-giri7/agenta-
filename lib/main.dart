import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:to_do_list/Screens/add_Task.dart';
import 'package:to_do_list/Screens/home_screen.dart';
import 'package:to_do_list/Screens/logIn_Screen.dart';
import 'package:to_do_list/Screens/sign_up_screen.dart';
import 'package:to_do_list/Screens/task_details_screen.dart';
import 'package:to_do_list/controller/getxController.dart';
import 'package:to_do_list/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  Get.put(Getxcontroller());
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

late SharedPreferences pref;

class _MyAppState extends State<MyApp> {
  final getx = Get.find<Getxcontroller>();
  @override
  void initState() {
    initPref();
    // TODO: implement initState
    super.initState();
  }

  Future initPref() async {
    pref = await SharedPreferences.getInstance();
    // await pref.remove('isLogined');
    getx.isLogined.value = pref.getBool('isLogined') ?? false;
    getx.email.value = pref.getString('email') ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: Obx(
        () => Material(
          child: getx.isLogined.value
              ? HomeScreen(email: getx.email.value)
              : LoginScreen(),
        ),
      ),
    );
  }
}
