import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

void showAddTaskBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => const AddTaskBottomSheet(),
  );
}

class AddTaskBottomSheet extends StatefulWidget {
  const AddTaskBottomSheet({super.key});

  @override
  State<AddTaskBottomSheet> createState() => _AddTaskBottomSheetState();
}

class _AddTaskBottomSheetState extends State<AddTaskBottomSheet> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  bool isLoading = false;

  Future<void> createTask() async {
    try {
      setState(() {
        isLoading = true;
      });

      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        throw Exception("User not logged in");
      }

      final taskRef = FirebaseFirestore.instance
          .collection("users")
          .doc(user.uid)
          .collection("tasks")
          .doc();

      final taskData = {
        "taskId": taskRef.id,

        "title": titleController.text.trim(),

        "description": descriptionController.text.trim(),

        "createdAt": Timestamp.now(),

        "isCompleted": false,
      };

      await taskRef.set(taskData);

      if (mounted) {
        Navigator.pop(context);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Task created successfully"),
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

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final screenHeight = MediaQuery.sizeOf(context).height;

    final screenWidth = MediaQuery.sizeOf(context).width;

    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        top: 20,
        left: 20,
        right: 20,
      ),

      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),

            decoration: BoxDecoration(
              color: const Color(0xFF0A1931),
              borderRadius: BorderRadius.circular(8),
            ),

            child: TextField(
              controller: titleController,

              style: const TextStyle(color: Colors.white),

              decoration: const InputDecoration(
                border: InputBorder.none,
                prefixIcon: Icon(Icons.task_alt, color: Colors.white),
                hintText: 'Task',
                hintStyle: TextStyle(color: Colors.white54),
              ),
            ),
          ),

          SizedBox(height: screenHeight * 0.02),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),

            decoration: BoxDecoration(
              color: const Color(0xFF0A1931),
              borderRadius: BorderRadius.circular(8),
            ),

            child: TextField(
              controller: descriptionController,

              style: const TextStyle(color: Colors.white),

              maxLines: 4,

              decoration: const InputDecoration(
                border: InputBorder.none,
                prefixIcon: Icon(Icons.menu, color: Colors.white),
                hintText: 'Description',
                hintStyle: TextStyle(color: Colors.white54),
              ),
            ),
          ),

          SizedBox(height: screenHeight * 0.02),

          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),

                  decoration: BoxDecoration(
                    color: const Color(0xFF0A1931),
                    borderRadius: BorderRadius.circular(8),
                  ),

                  child: const Row(
                    children: [
                      Icon(Icons.calendar_today, color: Colors.white, size: 20),

                      SizedBox(width: 10),

                      Text(
                        'Current Date',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(width: screenWidth * 0.04),

              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),

                  decoration: BoxDecoration(
                    color: const Color(0xFF0A1931),
                    borderRadius: BorderRadius.circular(8),
                  ),

                  child: const Row(
                    children: [
                      Icon(Icons.access_time, color: Colors.white, size: 20),

                      SizedBox(width: 10),

                      Text(
                        'Current Time',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: screenHeight * 0.03),

          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.lightBlue, width: 2),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),

                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),

                  child: const Text(
                    'cancel',
                    style: TextStyle(
                      color: Colors.lightBlue,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              SizedBox(width: screenWidth * 0.04),

              Expanded(
                child: ElevatedButton(
                  onPressed: isLoading ? null : createTask,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lightBlue,

                    elevation: 0,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),

                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),

                  child: isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text(
                          'create',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ],
          ),

          SizedBox(height: screenHeight * 0.03),
        ],
      ),
    );
  }
}
