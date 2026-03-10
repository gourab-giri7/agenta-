import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:to_do_list/controller/getxController.dart';
import 'package:to_do_list/model/task_model.dart';

class EditTaskController {
  static final firestore = FirebaseFirestore.instance;
  static final taskKey = GlobalKey<FormState>();
  static TextEditingController title = TextEditingController();
  static TextEditingController description = TextEditingController();
  static String selectedPriority = '';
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

  static void getData(TaskModel data, Getxcontroller getx) {
    title.text = data.title;
    description.text = data.description;
    selectedPriority = data.level;
    date = data.date;
    time = data.time;
    getx.date.value = data.date;
    getx.time.value = data.time;
  }

  static TimeOfDay parseTime(String time) {
    final format = time.split(" ");
    final hm = format[0].split(":");

    int hour = int.parse(hm[0]);
    int minute = int.parse(hm[1]);

    if (format[1] == "PM" && hour != 12) {
      hour += 12;
    }
    if (format[1] == "AM" && hour == 12) {
      hour = 0;
    }

    return TimeOfDay(hour: hour, minute: minute);
  }
}
