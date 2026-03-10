import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:intl/intl.dart';
import 'package:to_do_list/Screens/add_Task.dart';
import 'package:to_do_list/Screens/task_details_screen.dart';
import 'package:to_do_list/controller/getxController.dart';
import 'package:to_do_list/controller/home_screen_controller.dart';
import 'package:to_do_list/data/login_data.dart';
import 'package:to_do_list/model/task_model.dart';
import 'package:to_do_list/utils/widgets/profileDialog.dart';

class HomeScreen extends StatefulWidget {
  final String email;
  const HomeScreen({super.key, required this.email});

  @override
  State<HomeScreen> createState() => _HomeScreenState(email: email);
}

class _HomeScreenState extends State<HomeScreen> {
  final String email;
  bool load = true;
  _HomeScreenState({required this.email});
  final getx = Get.find<Getxcontroller>();

  @override
  Widget build(BuildContext context) {
    final String today = DateFormat('dd MMM yyyy').format(DateTime.now());

    return Scaffold(
      backgroundColor: Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.amber,
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: AssetImage('assets/agenta p.jpeg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        titleSpacing: 0,
        title: RichText(
          text: TextSpan(
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 24,
            ),
            children: [
              TextSpan(text: "Agenta "),
              TextSpan(
                text: "+",
                style: TextStyle(color: Colors.blue),
              ),
            ],
          ),
        ),

        actions: [
          GestureDetector(
            onTap: () => profileDialog(context),
            child: Padding(
              padding: EdgeInsets.only(right: 15),
              child: CircleAvatar(
                maxRadius: 25,
                backgroundColor: Color(0xFFFFD1B3),
                backgroundImage: AssetImage('assets/profile.jpeg'),
              ),
            ),
          ),
        ],
      ),
      body: FutureBuilder(
        future: HomeScreenController.getData(email),
        builder: (context, asyncSnapshot) {
          if (asyncSnapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (asyncSnapshot.data!.isEmpty) {
            return Center(
              child: Text(
                'No tasks added',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: .bold,
                  fontSize: 20,
                ),
              ),
            );
          }
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.0),
                  child: Text(
                    today,
                    style: TextStyle(
                      color: Colors.blueGrey,
                      fontSize: 16,
                      fontWeight: .bold,
                    ),
                  ),
                ),
                SizedBox(height: 16),

                // ------------------Task List-----------------
                Expanded(
                    child: ListView.builder(
                      itemCount: LoginData.tasks.length,
                      itemBuilder: (context, index) =>
                          _buildTaskCard(LoginData.tasks[index], index),
                    ),
                  ),
                
              ],
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(() => AddTaskScreen(), transition: .fade);
        },
        backgroundColor: Color(0xFF007AFF),
        child: Icon(Icons.add, color: Colors.white, size: 30),
      ),
    );
  }

  Widget _buildTaskCard(TaskModel task, int index) {
    return GestureDetector(
      onTap: () =>
          Get.to(() => TaskDetailsScreen(taskData: task, index: index)),
      child: Container(
        margin: EdgeInsets.only(bottom: 12),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(50),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            task.isCompleted
                ? CircleAvatar(
                    backgroundColor: Colors.green[100],
                    child: Icon(Icons.done_all_outlined, color: Colors.green),
                  )
                : CircleAvatar(
                    backgroundColor: Colors.orange[100],
                    child: Icon(Icons.pending, color: Colors.deepOrange),
                  ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      decoration: task.isCompleted
                          ? TextDecoration.lineThrough
                          : null,
                      color: task.isCompleted ? Colors.grey : Colors.black87,
                    ),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.calendar_today, size: 14, color: Colors.grey),
                      SizedBox(width: 4),
                      Text(
                        task.date,
                        style: TextStyle(color: Colors.grey, fontSize: 13),
                      ),
                      SizedBox(width: 5),
                      Text(
                        task.time,
                        style: TextStyle(color: Colors.grey, fontSize: 13),
                      ),
                      SizedBox(width: 12),
                    ],
                  ),
                ],
              ),
            ),
            task.isCompleted
                ? Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.green[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Completed',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  )
                : Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: _getPriorityTextColor(task.level).withAlpha(50),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      task.level.toUpperCase(),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: _getPriorityTextColor(task.level),
                      ),
                    ),
                  ),
          ],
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
