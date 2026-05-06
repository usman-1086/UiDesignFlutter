import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:ui_design/utils/app_background.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late double screenHeight = MediaQuery.sizeOf(context).height;
  late double screenWidth = MediaQuery.sizeOf(context).width;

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
          
          
              TaskCard(screenHeight: screenHeight, screenWidth: screenWidth, isComplete: false,),
          
              SizedBox(
                height: screenHeight * 0.02,
              ),
          
              TaskCard(screenHeight: screenHeight, screenWidth: screenWidth, isComplete: false,),
          
              SizedBox(
                height: screenHeight * 0.02,
              ),
          
              TaskCard(screenHeight: screenHeight, screenWidth: screenWidth, isComplete: false,),
          
              SizedBox(
                height: screenHeight * 0.02,
              ),
          
              Text("Complete Tasks",style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16
              ),),
          
              SizedBox(
                height: screenHeight * 0.02,
              ),

              TaskCard(screenHeight: screenHeight, screenWidth: screenWidth, isComplete: true,),
          
          
              SizedBox(
                height: screenHeight * 0.02,
              ),
          
          
              TaskCard(screenHeight: screenHeight, screenWidth: screenWidth, isComplete: true,),
          
          
              SizedBox(
                height: screenHeight * 0.02,
              ),

              TaskCard(screenHeight: screenHeight, screenWidth: screenWidth, isComplete: true,),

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
    required this.screenWidth, required this.isComplete,
  });

  final double screenHeight;
  final double screenWidth;
  final bool isComplete;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: screenHeight * 0.07,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6)
      ),
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal: screenWidth * 0.03),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            Row(
              children: [

                isComplete
                    ? Icon(Icons.check_circle,color: Colors.green,)
                    : SizedBox.shrink(),

                SizedBox(
                  width: screenWidth * 0.03,
                ),

                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Client Meeting",style:TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 18
                    ),),
                    Text("Tomorrow | 10:30 pm",style: TextStyle(
                        fontSize: 12
                    ),)
                  ],
                ),


              ],
            ),

            Icon(Icons.arrow_forward,color: Colors.blue,)

          ],
        ),
      ),
    );
  }
}

class HeaderSection extends StatelessWidget {
  const HeaderSection({
    super.key,
    required this.screenWidth,
  });

  final double screenWidth;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              const CircleAvatar(
                radius: 26,
                backgroundColor: Colors.white24,
                child: Icon(Iconsax.user, size: 24, color: Colors.white),
              ),

              SizedBox(width: screenWidth * 0.03),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Usman Ahmad",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: screenWidth * 0.008),
                  Text(
                    "usmanahmad@gmail.com",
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
