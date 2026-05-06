import 'package:flutter/material.dart';
import 'package:ui_design/screens/add_task_bottom_sheet.dart';
import 'package:ui_design/screens/home_screen.dart';
import 'package:ui_design/screens/task_detail_screen.dart';
import 'package:ui_design/utils/app_background.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {

  late double screenWidth = MediaQuery.sizeOf(context).width;
  late double screenHeight = MediaQuery.sizeOf(context).height;

  @override
  Widget build(BuildContext context) {
    return AppBackground(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Padding(
            padding:  EdgeInsets.symmetric(horizontal: screenWidth * 0.05, vertical: screenHeight * 0.03),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Container(
                      height: screenHeight * 0.055,
                      width: screenWidth * 0.5,
                      decoration: BoxDecoration(
                        color: Colors.blueAccent.withAlpha(100),
                        borderRadius: BorderRadius.circular(14)
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text("Search task by title",style: TextStyle(
                            color: Colors.white.withAlpha(200)
                          ),),
                          Icon(Icons.search,color: Colors.white.withAlpha(200),)
                        ],
                      ),
                    ),
                    Container(
                      height: screenHeight * 0.055,
                      width: screenHeight * 0.15,
                      decoration: BoxDecoration(
                          color: Colors.blueAccent.withAlpha(100),
                          borderRadius: BorderRadius.circular(14)
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Icon(Icons.query_stats_sharp,color: Colors.white.withAlpha(200),),
                          Text("Sort By:",style: TextStyle(
                            color: Colors.white.withAlpha(200)
                          ),),
                          Icon(Icons.arrow_downward,color: Colors.white.withAlpha(200),)
                        ],
                      ),

                    )
                  ],
                ),
          
                SizedBox(
                  height: screenHeight * 0.04,
                ),
          
                Text("Task List",style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 18
                ),),
          
                SizedBox(
                  height: screenHeight * 0.03,
                ),
          
                GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const TaskDetailScreen()));
                  },
                    child: TaskCard(
                        screenHeight: screenHeight,
                        screenWidth: screenWidth,
                        isComplete: false
                    )
                ),
          
                SizedBox(
                  height: screenHeight * 0.03,
                ),

                GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const TaskDetailScreen()));
                    },
                    child: TaskCard(
                        screenHeight: screenHeight,
                        screenWidth: screenWidth,
                        isComplete: false
                    )
                ),

                SizedBox(
                  height: screenHeight * 0.03,
                ),

                GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const TaskDetailScreen()));
                    },
                    child: TaskCard(
                        screenHeight: screenHeight,
                        screenWidth: screenWidth,
                        isComplete: false
                    )
                ),

                SizedBox(
                  height: screenHeight * 0.03,
                ),

                GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const TaskDetailScreen()));
                    },
                    child: TaskCard(
                        screenHeight: screenHeight,
                        screenWidth: screenWidth,
                        isComplete: false
                    )
                ),

              ],
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: (){
              showAddTaskBottomSheet(context);
            },
            shape: CircleBorder(),
            backgroundColor: Colors.blue,
            child: Icon(Icons.add),
          ),
        ),
    );
  }
}
