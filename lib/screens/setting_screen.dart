import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:ui_design/screens/signin_screen.dart';
import 'package:ui_design/utils/app_background.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {

  late double screenWidth = MediaQuery.sizeOf(context).width;
  late double screenHeight = MediaQuery.sizeOf(context).height;

  @override
  Widget build(BuildContext context) {
    return AppBackground(
        child: Column(
          children: [

            SizedBox(
              height: screenHeight * 0.02,
            ),

            Center(child: Text("Settings",style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 24
            ),),),

            SizedBox(
              height: screenHeight * 0.1,
            ),

            SettingScreenList(screenWidth: screenWidth, icon: Icons.person_pin, title: 'Profile',),

            Divider(
              color: Colors.white.withAlpha(300),
            ),

            SizedBox(
              height: screenHeight * 0.02,
            ),

            SettingScreenList(screenWidth: screenWidth, icon: Icons.chat_sharp, title: 'Conversations',),

            Divider(
              color: Colors.white.withAlpha(300),
            ),

            SizedBox(
              height: screenHeight * 0.02,
            ),

            SettingScreenList(screenWidth: screenWidth, icon: Icons.lightbulb_rounded, title: 'Projects',),

            Divider(
              color: Colors.white.withAlpha(300),
            ),

            SizedBox(
              height: screenHeight * 0.02,
            ),

            SettingScreenList(screenWidth: screenWidth, icon: Icons.policy, title: 'Terms and Policies',),

            Divider(
              color: Colors.white.withAlpha(300),
            ),

            SizedBox(
              height: screenHeight * 0.08,
            ),


            GestureDetector(
              onTap: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> SigninScreen()));
              },
              child: Center(
                child: Container(
                  height: screenHeight * 0.05,
                  width: screenWidth * 0.6,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18)
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.logout,color: Colors.red,),
                      Text("Logout",style: TextStyle(
                        color: Colors.red,
                        fontSize: 18
                      ),)
                    ],
                  ),
                ),
              ),
            )


          ],
        )
    );
  }
}

class SettingScreenList extends StatelessWidget {
  const SettingScreenList({
    super.key,
    required this.screenWidth, required this.icon, required this.title,
  });

  final double screenWidth;
  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white,size: 42,),
              SizedBox(
                width: screenWidth * 0.04,
              ),
              Text(title, style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600
              ),)
            ],
          ),
          Icon(Icons.arrow_forward,color: Colors.blue.withAlpha(200),)
        ],
      ),
    );
  }
}
