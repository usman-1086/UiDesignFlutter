import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:ui_design/screens/task_detail_screen.dart';
import 'package:ui_design/utils/app_background.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final user = FirebaseAuth.instance.currentUser;

  late double screenHeight = MediaQuery.sizeOf(context).height;
  late double screenWidth = MediaQuery.sizeOf(context).width;

  Stream<QuerySnapshot> incompleteTasksStream() {

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Stream.empty();
    }

    return FirebaseFirestore.instance
        .collection("users")
        .doc(user.uid)
        .collection("tasks")
        .where("isCompleted", isEqualTo: false)
        .snapshots();
  }

  Stream<QuerySnapshot> completedTasksStream() {

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Stream.empty();
    }

    return FirebaseFirestore.instance
        .collection("users")
        .doc(user.uid)
        .collection("tasks")
        .where("isCompleted", isEqualTo: true)
        .snapshots();
  }

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
        child: SingleChildScrollView(
          padding: EdgeInsets.only(bottom: screenHeight * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HeaderSection(screenWidth: screenWidth),
          
              SizedBox(
                height: screenHeight * 0.03,
              ),
              
              Text("Group Tasks",style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18
              ),),
          
              SizedBox(
                height: screenHeight * 0.02,
              ),
          
              SizedBox(
                height: screenHeight * 0.13,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    GroupTaskCard(screenHeight: screenHeight, screenWidth: screenWidth),
                    SizedBox(width: screenWidth * 0.03),
                    GroupTaskCard(screenHeight: screenHeight, screenWidth: screenWidth),
                    SizedBox(width: screenWidth * 0.03),
                    GroupTaskCard(screenHeight: screenHeight, screenWidth: screenWidth),
                    SizedBox(width: screenWidth * 0.03),
                    GroupTaskCard(screenHeight: screenHeight, screenWidth: screenWidth),
                  ],
                ),
              ),
          
              SizedBox(
                height: screenHeight * 0.03,
              ),
          
              Text("Incomplete Tasks",style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 16
              ),),
          
              SizedBox(
                height: screenHeight * 0.02,
              ),


              StreamBuilder<QuerySnapshot>(
                stream: incompleteTasksStream(),
                builder: (context, snapshot) {

                  if (!snapshot.hasData) {
                    return const CircularProgressIndicator();
                  }

                  final tasks = snapshot.data!.docs;

                  if (tasks.isEmpty) {
                    return const Text(
                      "No Incomplete Tasks",
                      style: TextStyle(color: Colors.white),
                    );
                  }

                  return Column(
                    children: tasks.map((doc) {

                      final data = doc.data() as Map<String, dynamic>;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => TaskDetailScreen(
                                  taskData: data,
                                ),
                              ),
                            );
                          },
                          child: TaskCard(
                            screenHeight: screenHeight,
                            screenWidth: screenWidth,
                            isComplete: data["isCompleted"],
                            title: data["title"],
                            description: data["description"],
                          ),
                        )
                      );
                    }).toList(),
                  );
                },
              ),



          
              Text("Complete Tasks",style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16
              ),),
          
              SizedBox(
                height: screenHeight * 0.02,
              ),

              StreamBuilder<QuerySnapshot>(
                stream: completedTasksStream(),
                builder: (context, snapshot) {

                  if (!snapshot.hasData) {
                    return const CircularProgressIndicator();
                  }

                  final tasks = snapshot.data!.docs;

                  if (tasks.isEmpty) {
                    return const Text(
                      "No Completed Tasks",
                      style: TextStyle(color: Colors.white),
                    );
                  }

                  return Column(
                    children: tasks.map((doc) {

                      final data = doc.data() as Map<String, dynamic>;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => TaskDetailScreen(
                                  taskData: data,
                                ),
                              ),
                            );
                          },
                          child: TaskCard(
                            screenHeight: screenHeight,
                            screenWidth: screenWidth,
                            isComplete: data["isCompleted"],
                            title: data["title"],
                            description: data["description"],
                          ),
                        )
                      );
                    }).toList(),
                  );
                },
              )


            ],
          ),
        ),
      ),
    );
  }
}

class TaskCard extends StatelessWidget {

  const TaskCard({
    super.key,
    required this.screenHeight,
    required this.screenWidth,
    required this.isComplete,
    required this.title,
    required this.description,
  });

  final double screenHeight;
  final double screenWidth;
  final bool isComplete;

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {

    return Container(

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(
            height: screenHeight * 0.01,
          ),

          Text(
            description,
            style: TextStyle(
              color: Colors.grey.shade700,
            ),
          ),

          SizedBox(
            height: screenHeight * 0.02,
          ),

          Row(
            children: [

              Icon(
                isComplete
                    ? Icons.check_circle
                    : Icons.pending,
                color: isComplete
                    ? Colors.green
                    : Colors.orange,
              ),

              SizedBox(
                width: screenWidth * 0.02,
              ),

              Text(
                isComplete
                    ? "Completed"
                    : "Pending",
              ),

            ],
          ),
        ],
      ),
    );
  }
}

class HeaderSection extends StatelessWidget {
  HeaderSection({
    super.key,
    required this.screenWidth,
  });

  final double screenWidth;

  final user = FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundImage: user?.photoURL != null
                    ? NetworkImage(user!.photoURL!)
                    : null,
                child: user?.photoURL == null
                    ? const Icon(Icons.person)
                    : null,
              ),
              SizedBox(width: screenWidth * 0.03),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user?.displayName ?? "User",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  SizedBox(height: screenWidth * 0.008),

                  Text(
                    user?.email ?? "",
                    style: TextStyle(
                      color: Colors.white.withAlpha(150),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        Stack(
          children: [
            IconButton(
              icon: const Icon(
                Icons.notifications,
                color: Colors.white,
                size: 28,
              ),
              onPressed: () {},
            ),
            Positioned(
              right: 6,
              top: 6,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                child: const Text(
                  "2",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class GroupTaskCard extends StatelessWidget {
  const GroupTaskCard({
    super.key,
    required this.screenHeight,
    required this.screenWidth,
  });

  final double screenHeight;
  final double screenWidth;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: screenWidth * 0.60,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.05,
          vertical: screenHeight * 0.012,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Design Meeting",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 2),
            const Text(
              "Tomorrow | 10:30 pm",
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
            SizedBox(
              height: screenHeight * 0.01,
            ),
            Row(
              children: [
                const CircleAvatar(radius: 12, backgroundColor: Colors.blue),
                Transform.translate(
                  offset: const Offset(-8, 0),
                  child: const CircleAvatar(radius: 12, backgroundColor: Colors.red),
                ),
                Transform.translate(
                  offset: const Offset(-16, 0),
                  child: const CircleAvatar(radius: 12, backgroundColor: Colors.green),
                ),
                Transform.translate(
                  offset: const Offset(-24, 0),
                  child: const CircleAvatar(radius: 12, backgroundColor: Colors.orange),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
