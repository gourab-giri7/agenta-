import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:to_do_list/Screens/home_screen.dart';
import 'package:to_do_list/data/login_data.dart';
import 'package:to_do_list/model/task_model.dart';
import 'package:to_do_list/utils/widgets/snakebar.dart';

class AddTaskController {
  static final firestore = FirebaseFirestore.instance;
  static final taskKey = GlobalKey<FormState>();
  static TextEditingController title = TextEditingController();
  static TextEditingController description = TextEditingController();
  static String date = '';
  static String time = '';
  static String level = '';

  static void clearData() {
    title.clear();
    description.clear();
    date = '';
    time = '';
    level = '';
  }

  // -----------add task----------
  static Future<void> addTask(
    String title,
    String description,
    String date,
    String time,
    String level,
  ) async {
    try {
      TaskModel obj = TaskModel(
        title: title,
        description: description,
        date: date,
        time: time,
        level: level,
        isCompleted: false,
        timeStamp: Timestamp.now().toString(),
      );
      LoginData.tasks.add(obj);
      List<Map<String, dynamic>> taskList = LoginData.tasks
          .map((task) => task.toJson())
          .toList();
      firestore.collection('User').doc(LoginData.email).update({
        'tasks': taskList,
      });
      Get.offAll(() => HomeScreen(email: LoginData.email), transition: .fade);
      showCustomSnackbar(
        title: 'Task added',
        subtitle: 'Task added sucessfull',
        backgroundColor: Colors.green,
        icon: Icons.done_all,
      );
    } catch (e) {
      log('Error in add task $e');
    }
  }
}
