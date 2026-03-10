import 'dart:convert';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:to_do_list/controller/getxController.dart';
import 'package:to_do_list/data/login_data.dart';
import 'package:to_do_list/model/task_model.dart';

class HomeScreenController {
  static final fireStore = FirebaseFirestore.instance;
  static TextEditingController searchText = TextEditingController();
  // ---get datas-------
  static Future<List<TaskModel>> getData(String email) async {
    LoginData.email = email;
    var data = await fireStore.collection('User').doc(email).get();
    LoginData.name = data['name'];
    List tasks = data['tasks'];
    LoginData.tasks = tasks.map((e) => TaskModel.fromJson(e)).toList();
    log(LoginData.tasks.toString());
    return LoginData.tasks;
  }

  // static void findTask(Getxcontroller getx, String searchText) {
  //   List list = [];
  //   for (int i = 0; i < LoginData.tasks.length; i++) {
  //     if (LoginData.tasks[i].title.contains(searchText)) {
  //       list.add(LoginData.tasks[i]);
  //     }
  //   }
  //   getx.taskList.value = list;
  // }
}
