import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:to_do_list/Screens/edit_task_screen.dart';
import 'package:to_do_list/Screens/home_screen.dart';
import 'package:to_do_list/controller/getxController.dart';
import 'package:to_do_list/controller/task_details_controller.dart';
import 'package:to_do_list/data/login_data.dart';
import 'package:to_do_list/model/task_model.dart';
import 'package:to_do_list/utils/widgets/alertDialog.dart';

class TaskDetailsScreen extends StatefulWidget {
  final TaskModel taskData;
  final int index;
  const TaskDetailsScreen({
    super.key,
    required this.taskData,
    required this.index,
  });

  @override
  State<TaskDetailsScreen> createState() =>
      _TaskDetailsScreenState(taskData: taskData, index: index);
}

class _TaskDetailsScreenState extends State<TaskDetailsScreen> {
  final getx = Get.find<Getxcontroller>();
  final TaskModel taskData;
  final int index;
  _TaskDetailsScreenState({required this.taskData, required this.index});
  @override
  Widget build(BuildContext context) {
    getx.iscompleted.value = taskData.isCompleted;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Task Details",
          style: TextStyle(
            color: Color(0xFF0F172A),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(color: Colors.grey.shade100, height: 1),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: _getPriorityTextColor(taskData.level).withAlpha(50),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                "${taskData.level.toUpperCase()} PRIORITY",
                style: TextStyle(
                  color: _getPriorityTextColor(taskData.level),
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 16),

            Text(
              taskData.title,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0F172A),
                height: 1.2,
              ),
            ),
            SizedBox(height: 16),

            Text(
              taskData.description,
              style: TextStyle(
                fontSize: 15,
                color: Color(0xFF64748B),
                height: 1.5,
              ),
            ),
            const SizedBox(height: 32),
            // ------------------ Date time ------------
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.calendar_today_outlined,
                    color: const Color(0xFF64748B),
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Due Date",
                            style: const TextStyle(
                              color: Color(0xFF94A3B8),
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            taskData.date,
                            style: const TextStyle(
                              color: Color(0xFF1E293B),
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "Time",
                            style: const TextStyle(
                              color: Color(0xFF94A3B8),
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            taskData.time,
                            style: const TextStyle(
                              color: Color(0xFF1E293B),
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        height: 150,
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              child:
                  // -----complete button-------------
                  SizedBox(
                    height: 55,
                    child: Obx(
                      () => TextButton.icon(
                        onPressed: getx.iscompleted.value
                            ? null
                            : () {
                                coustomDialog('Are you sure ?', context, () {
                                  getx.iscompleted.value = true;
                                  TaskDetailsController.completeTask(
                                    taskData,
                                    index,
                                  );
                                  Get.off(
                                    () => HomeScreen(email: LoginData.email),
                                  );
                                });
                              },
                        icon: Icon(
                          Icons.check_circle_outline,
                          color: getx.iscompleted.value
                              ? Colors.green
                              : Colors.white,
                          size: 20,
                        ),
                        label: Text(
                          getx.iscompleted.value
                              ? 'Completed'
                              : "Mark as Complete",
                          style: TextStyle(
                            color: getx.iscompleted.value
                                ? Colors.green
                                : Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: TextButton.styleFrom(
                          backgroundColor: getx.iscompleted.value
                              ? Colors.green[100]
                              : Colors.lightBlue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                  ),
            ),

            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child:
                      // -----edit button-------------
                      SizedBox(
                        height: 55,
                        child: TextButton.icon(
                          onPressed: getx.iscompleted.value
                              ? () {}
                              : () {
                                  Get.to(
                                    () => EditTaskScreen(
                                      task: taskData,
                                      index: index,
                                    ),
                                  );
                                },
                          icon: Icon(
                            Icons.edit_outlined,
                            color: getx.iscompleted.value
                                ? Colors.black26
                                : const Color(0xFF475569),
                            size: 20,
                          ),
                          label: Text(
                            "Edit Task",
                            style: TextStyle(
                              color: getx.iscompleted.value
                                  ? Colors.black26
                                  : const Color(0xFF475569),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: TextButton.styleFrom(
                            backgroundColor: Color(0xFFE4E8EC),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  // -----delete button-------------
                  child: SizedBox(
                    height: 55,
                    child: TextButton.icon(
                      onPressed: () {
                        TaskDetailsController.deleteTask(taskData, index);
                        Get.offAll(() => HomeScreen(email: LoginData.email));
                      },
                      icon: Icon(
                        Icons.delete_outline,
                        color: const Color(0xFFEF4444),
                        size: 20,
                      ),
                      label: Text(
                        "Delete",
                        style: TextStyle(
                          color: const Color(0xFFEF4444),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: TextButton.styleFrom(
                        backgroundColor: const Color(0xFFFFE4E6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, String status) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: Color(0xFF94A3B8),
            letterSpacing: 1.1,
          ),
        ),
        Text(
          status,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: Color(0xFF007AFF),
          ),
        ),
      ],
    );
  }

  Widget _buildChecklistItem(String text, bool isDone) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            isDone ? Icons.check_box : Icons.check_box_outline_blank,
            color: isDone ? const Color(0xFF007AFF) : const Color(0xFFCBD5E1),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: isDone
                    ? const Color(0xFF94A3B8)
                    : const Color(0xFF475569),
                decoration: isDone ? TextDecoration.lineThrough : null,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrimaryButton(String label, IconData icon) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: Icon(icon, color: Colors.white),
        label: Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF007AFF),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 0,
        ),
      ),
    );
  }

  Color _getPriorityTextColor(String priority) {
    if (priority == "High") return Colors.red;
    if (priority == "Medium") return Colors.orange;
    return Colors.blue;
  }
}
