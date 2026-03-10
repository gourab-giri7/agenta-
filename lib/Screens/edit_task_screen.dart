import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:to_do_list/Screens/home_screen.dart';
import 'package:to_do_list/controller/add_task_controller.dart';
import 'package:to_do_list/controller/edit_task_controller.dart';
import 'package:to_do_list/controller/getxController.dart';
import 'package:to_do_list/controller/task_details_controller.dart';
import 'package:to_do_list/data/login_data.dart';
import 'package:to_do_list/model/task_model.dart';
import 'package:to_do_list/utils/widgets/snakebar.dart';

class EditTaskScreen extends StatefulWidget {
  final TaskModel task;
  final int index;
  const EditTaskScreen({super.key, required this.task, required this.index});

  @override
  State<EditTaskScreen> createState() =>
      _EditTaskScreenState(task: task, index: index);
}

class _EditTaskScreenState extends State<EditTaskScreen> {
  final TaskModel task;
  final int index;
  _EditTaskScreenState({required this.task, required this.index});
  final getx = Get.find<Getxcontroller>();
  DateTime? date;
  TimeOfDay? time;

  @override
  void initState() {
    EditTaskController.getData(task, getx);
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    date = null;
    time = null;
    EditTaskController.clearData();
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "New Task",
          style: TextStyle(
            color: Color(0xFF0F172A),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Form(
          key: EditTaskController.taskKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Task Title',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF334155),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  // ------Title------------
                  TextFormField(
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value == '' || value == null) {
                        return 'Please enter Title';
                      }
                      return null;
                    },
                    controller: EditTaskController.title,
                    onTapOutside: (event) =>
                        FocusManager.instance.primaryFocus!.unfocus(),
                    decoration: InputDecoration(
                      hintText: 'What needs to be done?',
                      hintStyle: TextStyle(color: Color(0xFF94A3B8)),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Color(0xFFE2E8F0)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Color(0xFFE2E8F0)),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Description',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF334155),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  // ------------description------------
                  TextFormField(
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value == '' || value == null) {
                        return 'Please enter Description';
                      }
                      return null;
                    },
                    controller: EditTaskController.description,
                    maxLines: 5,
                    onTapOutside: (event) =>
                        FocusManager.instance.primaryFocus!.unfocus(),
                    decoration: InputDecoration(
                      hintText: 'Add more details...',
                      hintStyle: TextStyle(color: Color(0xFF94A3B8)),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Color(0xFFE2E8F0)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Color(0xFFE2E8F0)),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              Row(
                children: [
                  Obx(
                    () => Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(bottom: 8.0),
                            child: Text(
                              "Due Date",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF475569),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () async {
                              date = (await showDatePicker(
                                context: context,
                                firstDate: DateTime.now(),
                                lastDate: DateTime.parse('2200-01-01'),
                                initialDate: DateFormat(
                                  "dd-MM-yyyy",
                                ).parse(task.date),
                              ))!;
                              getx.date.value = DateFormat(
                                "dd-MM-yyyy",
                              ).format(date ?? DateTime.now());
                              EditTaskController.date = getx.date.value;
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(color: Color(0xFFE2E8F0)),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    getx.date.value,
                                    style: TextStyle(color: Color(0xFF64748B)),
                                  ),
                                  Icon(
                                    Icons.calendar_today_outlined,
                                    size: 20,
                                    color: Color(0xFF94A3B8),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Obx(
                    () => Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(bottom: 8.0),
                            child: Text(
                              'Time',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF475569),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () async {
                              time = await showTimePicker(
                                context: context,
                                initialTime: EditTaskController.parseTime(
                                  task.time,
                                ),
                              );

                              getx.time.value =
                                  time?.format(context).toString() ??
                                  'Select Time';
                              EditTaskController.time = getx.time.value;
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(color: Color(0xFFE2E8F0)),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    getx.time.value,
                                    style: TextStyle(color: Color(0xFF64748B)),
                                  ),
                                  Icon(
                                    Icons.access_time,
                                    size: 20,
                                    color: Color(0xFF94A3B8),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              Padding(
                padding: EdgeInsets.only(bottom: 8.0),
                child: Text(
                  "Priority Level",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF475569),
                  ),
                ),
              ),
              Row(
                children: [
                  Expanded(child: _buildPriorityButton("Low")),
                  SizedBox(width: 12),
                  Expanded(child: _buildPriorityButton("Medium")),
                  SizedBox(width: 12),
                  Expanded(child: _buildPriorityButton("High")),
                ],
              ),
              SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    if (EditTaskController.taskKey.currentState!.validate()) {
                      TaskDetailsController.updateTask(
                        EditTaskController.title.text,
                        EditTaskController.description.text,
                        EditTaskController.date,
                        EditTaskController.time,
                        EditTaskController.level,
                        index,
                      );
                      Get.offAll(
                        () => HomeScreen(email: LoginData.email),
                        transition: .fade,
                      );
                    } else {
                      showCustomSnackbar(
                        title: 'Error',
                        subtitle: 'Please fill all the fields',
                        backgroundColor: Colors.deepOrange,
                        icon: Icons.error,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF007AFF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    "Update Task",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPriorityButton(String label) {
    EditTaskController.level = EditTaskController.selectedPriority;
    bool isSelected = EditTaskController.selectedPriority == label;
    return GestureDetector(
      onTap: () {
        setState(() {
          EditTaskController.selectedPriority = label;
        });
      },
      child: Container(
        height: 50,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFFF0F7FF) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Color(0xFF007AFF) : Color(0xFFE2E8F0),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Color(0xFF007AFF) : Color(0xFF64748B),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
