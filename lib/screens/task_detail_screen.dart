import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ui_design/utils/app_background.dart';

class TaskDetailScreen extends StatefulWidget {
  const TaskDetailScreen({super.key, required this.taskData});

  final Map<String, dynamic> taskData;

  @override
  State<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {


  late TextEditingController titleController;


  late TextEditingController descriptionController;

  late double screenWidth = MediaQuery.sizeOf(context).width;

  late double screenHeight = MediaQuery.sizeOf(context).height;

  bool isLoading = false;

  final user = FirebaseAuth.instance.currentUser;


  Future<void> updateTask() async {

    try {

      setState(() {
        isLoading = true;
      });

      await FirebaseFirestore.instance
          .collection("users")
          .doc(user!.uid)
          .collection("tasks")
          .doc(widget.taskData["taskId"])
          .update({

        "title": titleController.text.trim(),

        "description":
        descriptionController.text.trim(),

      });

      if (mounted) {

        ScaffoldMessenger.of(context)
            .showSnackBar(
          const SnackBar(
            content:
            Text("Task updated successfully"),
            backgroundColor: Colors.green,
          ),
        );
      }

    } catch (e) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );

    } finally {

      setState(() {
        isLoading = false;
      });

    }

  }



  Future<void> markAsDone() async {
    try {
      setState(() {
        isLoading = true;
      });

      await FirebaseFirestore.instance
          .collection("users")
          .doc(user!.uid)
          .collection("tasks")
          .doc(widget.taskData["taskId"])
          .update({"isCompleted": true});

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Task marked as completed"),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> deleteTask() async {
    try {
      setState(() {
        isLoading = true;
      });

      await FirebaseFirestore.instance
          .collection("users")
          .doc(user!.uid)
          .collection("tasks")
          .doc(widget.taskData["taskId"])
          .delete();

      if (mounted) {
        Navigator.pop(context);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Task deleted successfully"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }


  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(
      text: widget.taskData["title"],
    );

    descriptionController = TextEditingController(
      text: widget.taskData["description"],
    );
  }

  @override
  void dispose() {

    titleController.dispose();
    descriptionController.dispose();

    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    final Timestamp timestamp = widget.taskData["createdAt"];

    final DateTime createdAt = timestamp.toDate();

    final formattedDate = DateFormat("dd MMM yyyy").format(createdAt);

    final formattedTime = DateFormat("hh:mm a").format(createdAt);

    return AppBackground(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.09,
          vertical: screenHeight * 0.05,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  icon: const Icon(
                    Icons.arrow_back_ios,
                    color: Colors.blueAccent,
                  ),
                ),

                const Text(
                  "Task Details",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                  ),
                ),
              ],
            ),

            SizedBox(height: screenHeight * 0.08),

            /// TITLE
            Row(
              children: [
                Expanded(
                  child: TextField(

                    controller: titleController,

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),

                    decoration: const InputDecoration(
                      border: InputBorder.none,
                    ),
                  ),
                ),

                const Icon(Icons.edit_note_outlined, color: Colors.white),
              ],
            ),

            SizedBox(height: screenHeight * 0.01),

            Row(
              children: [
                Icon(
                  Icons.calendar_month,
                  color: Colors.white.withAlpha(200),
                  size: 16,
                ),

                SizedBox(width: screenWidth * 0.02),

                Text(
                  "$formattedDate | ⏰ $formattedTime",

                  style: TextStyle(color: Colors.white.withAlpha(200)),
                ),
              ],
            ),

            SizedBox(height: screenHeight * 0.04),

            Divider(color: Colors.white.withAlpha(200)),

            SizedBox(height: screenHeight * 0.03),

            TextField(

              controller: descriptionController,

              maxLines: 6,

              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),

              decoration: const InputDecoration(
                border: InputBorder.none,
              ),
            ),

            SizedBox(height: screenHeight * 0.05),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),

              decoration: BoxDecoration(
                color: widget.taskData["isCompleted"]
                    ? Colors.green
                    : Colors.orange,

                borderRadius: BorderRadius.circular(12),
              ),

              child: Text(
                widget.taskData["isCompleted"] ? "Completed" : "Pending",

                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: screenHeight * 0.05),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                GestureDetector(
                  onTap: isLoading ? null : markAsDone,

                  child: TaskDetailScreenButton(
                    screenHeight: screenHeight,

                    screenWidth: screenWidth,

                    title: 'Done',

                    icon: Icons.check_circle,

                    color: 0XFF49EA80,
                  ),
                ),

                GestureDetector(
                  onTap: isLoading ? null : deleteTask,

                  child: TaskDetailScreenButton(
                    screenHeight: screenHeight,

                    screenWidth: screenWidth,

                    title: 'Delete',

                    icon: Icons.restore_from_trash_outlined,

                    color: 0XFFE76666,
                  ),
                ),

                GestureDetector(

                  onTap: isLoading
                      ? null
                      : updateTask,

                  child: TaskDetailScreenButton(

                    screenHeight: screenHeight,

                    screenWidth: screenWidth,

                    title: 'Save',

                    icon: Icons.save,

                    color: 0XFF4DA6FF,
                  ),
                ),


              ],
            ),
          ],
        ),
      ),
    );
  }
}

class TaskDetailScreenButton extends StatelessWidget {
  const TaskDetailScreenButton({
    super.key,
    required this.screenHeight,
    required this.screenWidth,
    required this.title,
    required this.icon,
    required this.color,
  });

  final double screenHeight;
  final double screenWidth;
  final String title;
  final IconData icon;
  final int color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: screenHeight * 0.08,
      width: screenWidth * 0.2,

      decoration: BoxDecoration(
        color: const Color(0XFF05243E),
        borderRadius: BorderRadius.circular(12),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,

        children: [
          Icon(icon, color: Color(color)),

          Text(title, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
