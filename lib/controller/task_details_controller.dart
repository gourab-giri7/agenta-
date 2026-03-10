import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:get/utils.dart';
import 'package:to_do_list/data/login_data.dart';
import 'package:to_do_list/model/task_model.dart';
import 'package:to_do_list/utils/widgets/snakebar.dart';

class TaskDetailsController {
  static final fireStore = FirebaseFirestore.instance;
  // -------------update function-----------
  static Future<void> udateAllTasks() async {
    List<Map<String, dynamic>> taskList = LoginData.tasks
        .map((task) => task.toJson())
        .toList();
    fireStore.collection('User').doc(LoginData.email).update({
      'tasks': taskList,
    });
  }

  // -------------delete function-----------
  static void deleteTask(TaskModel task, int index) async {
    try {
      LoginData.tasks.removeAt(index);
      await udateAllTasks();
      showCustomSnackbar(
        title: 'Deleted',
        subtitle: 'Task deleted sucrssfully',
        backgroundColor: Colors.green,
        icon: Icons.done_all_outlined,
      );
    } catch (e) {
      showCustomSnackbar(
        title: 'Error',
        subtitle: 'Somthing went worng please try again later',
        backgroundColor: Colors.red,
        icon: Icons.done_all_outlined,
      );
      log('Error in delete data $e');
    }
  }

  // -------------updateTask function-----------
  static void updateTask(
    String title,
    String description,
    String date,
    String time,
    String level,
    int index,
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
      LoginData.tasks[index] = obj;
      await udateAllTasks();
      showCustomSnackbar(
        title: 'Edited',
        subtitle: 'Task Updated sucrssfully',
        backgroundColor: Colors.green,
        icon: Icons.done_all_outlined,
      );
    } catch (e) {
      showCustomSnackbar(
        title: 'Error',
        subtitle: 'Somthing went worng please try again later',
        backgroundColor: Colors.red,
        icon: Icons.done_all_outlined,
      );
      log('Error in update data $e');
    }
  }

  // -------------complete status function-----------
  static void completeTask(TaskModel task, int index) async {
    try {
      task.isCompleted = true;
      LoginData.tasks[index] = task;
      await udateAllTasks();
      showCustomSnackbar(
        title: 'Updated',
        subtitle: 'Task status updated sucrssfully',
        backgroundColor: Colors.green,
        icon: Icons.done_all_outlined,
      );
    } catch (e) {
      showCustomSnackbar(
        title: 'Error',
        subtitle: 'Somthing went worng please try again later',
        backgroundColor: Colors.red,
        icon: Icons.done_all_outlined,
      );
      log('Error in update data $e');
    }
  }
}
