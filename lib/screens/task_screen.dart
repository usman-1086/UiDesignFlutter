import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:ui_design/screens/add_task_bottom_sheet.dart';
import 'package:ui_design/screens/task_detail_screen.dart';
import 'package:ui_design/utils/app_background.dart';

import 'home_screen.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  late double screenWidth = MediaQuery.sizeOf(context).width;
  late double screenHeight = MediaQuery.sizeOf(context).height;

  final searchController = TextEditingController();

  String searchQuery = "";

  final user = FirebaseAuth.instance.currentUser;

  @override
  void dispose() {
    searchController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,

        body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.05,
            vertical: screenHeight * 0.03,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              /// SEARCH + SORT
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  /// SEARCH FIELD
                  Expanded(
                    child: Container(
                      height: screenHeight * 0.065,

                      padding: const EdgeInsets.symmetric(horizontal: 14),

                      decoration: BoxDecoration(
                        color: Colors.blueAccent.withAlpha(100),
                        borderRadius: BorderRadius.circular(14),
                      ),

                      child: TextField(
                        controller: searchController,

                        onChanged: (value) {
                          setState(() {
                            searchQuery = value.toLowerCase();
                          });
                        },

                        style: const TextStyle(color: Colors.white),

                        decoration: InputDecoration(
                          border: InputBorder.none,

                          hintText: "Search task...",

                          hintStyle: TextStyle(
                            color: Colors.white.withAlpha(180),
                          ),

                          suffixIcon: Icon(
                            Icons.search,
                            color: Colors.white.withAlpha(180),
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: screenWidth * 0.03),

                  /// SORT UI
                  Container(
                    height: screenHeight * 0.065,
                    width: screenWidth * 0.28,

                    decoration: BoxDecoration(
                      color: Colors.blueAccent.withAlpha(100),
                      borderRadius: BorderRadius.circular(14),
                    ),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,

                      children: [
                        Icon(
                          Icons.query_stats_sharp,
                          color: Colors.white.withAlpha(200),
                        ),

                        Text(
                          "Sort",
                          style: TextStyle(color: Colors.white.withAlpha(200)),
                        ),

                        Icon(
                          Icons.arrow_downward,
                          color: Colors.white.withAlpha(200),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: screenHeight * 0.04),

              /// TITLE
              const Text(
                "Task List",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
              ),

              SizedBox(height: screenHeight * 0.03),

              /// TASKS
              Expanded(
                child: StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection("users")
                      .doc(user!.uid)
                      .collection("tasks")
                      .orderBy("createdAt", descending: true)
                      .snapshots(),

                  builder: (context, snapshot) {
                    /// LOADING
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    /// ERROR
                    if (snapshot.hasError) {
                      return Center(
                        child: Text(
                          snapshot.error.toString(),
                          style: const TextStyle(color: Colors.white),
                        ),
                      );
                    }

                    /// NO TASKS
                    if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                      return const Center(
                        child: Text(
                          "No Tasks Found",
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                      );
                    }

                    /// ALL TASKS
                    final allTasks = snapshot.data!.docs;

                    /// SEARCH FILTER
                    final filteredTasks = allTasks.where((doc) {
                      final data = doc.data() as Map<String, dynamic>;

                      final title = data["title"].toString().toLowerCase();

                      final description = data["description"]
                          .toString()
                          .toLowerCase();

                      return title.contains(searchQuery) ||
                          description.contains(searchQuery);
                    }).toList();

                    /// NO SEARCH RESULT
                    if (filteredTasks.isEmpty) {
                      return const Center(
                        child: Text(
                          "No Matching Tasks",
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                      );
                    }

                    return ListView.separated(
                      itemCount: filteredTasks.length,

                      separatorBuilder: (context, index) =>
                          SizedBox(height: screenHeight * 0.025),

                      itemBuilder: (context, index) {
                        final task = filteredTasks[index];

                        final data = task.data() as Map<String, dynamic>;

                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,

                              MaterialPageRoute(
                                builder: (context) =>  TaskDetailScreen(taskData: data,),
                              ),
                            );
                          },

                          child: TaskCard(
                            screenHeight: screenHeight,
                            screenWidth: screenWidth,
                            isComplete: data["isCompleted"],
                            title: data["title"],
                            description: data["description"],
                          )
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),

        floatingActionButton: FloatingActionButton(
          onPressed: () {
            showAddTaskBottomSheet(context);
          },

          shape: const CircleBorder(),

          backgroundColor: Colors.blue,

          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
