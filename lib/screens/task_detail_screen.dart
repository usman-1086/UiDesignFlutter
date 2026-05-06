import 'package:flutter/material.dart';
import 'package:ui_design/utils/app_background.dart';

class TaskDetailScreen extends StatefulWidget {
  const TaskDetailScreen({super.key});

  @override
  State<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {

  late double screenWidth = MediaQuery.sizeOf(context).width;
  late double screenHeight = MediaQuery.sizeOf(context).height;


  @override
  Widget build(BuildContext context) {
    return AppBackground(
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: screenWidth * 0.09, vertical: screenHeight * 0.05),
          child: Column(
            children: [
              Row(
                children: [
                  
                  IconButton(onPressed: (){
                    Navigator.pop(context);
                  }, icon: Icon(Icons.arrow_back_ios,color: Colors.blueAccent,)),
                  
                  Text("Task Details",style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 20
                  ),),
                ],
              ),

              SizedBox(
                height: screenHeight * 0.08,
              ),
              
              Row(
                children: [
                  Text("Team Meeting",style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600
                  ),),
                  SizedBox(
                    width: screenWidth * 0.02,
                  ),
                  Icon(Icons.edit_note_outlined,color: Colors.white,)
                ],
              ),

              SizedBox(
                height: screenHeight * 0.01,
              ),

              Row(
                children: [
                  Icon(Icons.calendar_month,color: Colors.white.withAlpha(200),size: 16,),
                  SizedBox(
                    width: screenWidth * 0.02,
                  ),
                  Text("Today | ⏰ 20:00 pm",style: TextStyle(
                    color: Colors.white.withAlpha(200)
                  ),)
                ],
              ),

              SizedBox(
                height: screenHeight * 0.04,
              ),
              
              Divider(
                color: Colors.white.withAlpha(200),
              ),

              SizedBox(
                height: screenHeight * 0.03,
              ),


              Text("Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.",style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500
              ),),

              SizedBox(
                height: screenHeight * 0.03,
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  TaskDetailScreenButton(
                    screenHeight: screenHeight,
                    screenWidth: screenWidth,
                    title: 'Done',
                    icon: Icons.check_circle,
                    color: 0XFF49EA80,
                  ),

                  TaskDetailScreenButton(
                    screenHeight: screenHeight,
                    screenWidth: screenWidth,
                    title: 'Delete',
                    icon: Icons.restore_from_trash_outlined,
                    color: 0XFFE76666,
                  ),

                  TaskDetailScreenButton(
                    screenHeight: screenHeight,
                    screenWidth: screenWidth,
                    title: 'Pin',
                    icon: Icons.push_pin,
                    color: 0XFFFFFF00,
                  ),




                ],
              )
              
              
            ],
          ),
        )
    );
  }
}

class TaskDetailScreenButton extends StatelessWidget {
  const TaskDetailScreenButton({
    super.key,
    required this.screenHeight,
    required this.screenWidth, required this.title, required this.icon, required this.color,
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
        color: Color(0XFF05243E),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Icon(icon,color: Color(color),),
          Text(title,style: TextStyle(
            color: Colors.white
          ),)
        ],
      ),
    );
  }
}
