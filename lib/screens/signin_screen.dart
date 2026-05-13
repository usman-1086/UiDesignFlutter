import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:ui_design/bottom_nav_bar.dart';
import 'package:ui_design/screens/signup_screen.dart';
import 'package:ui_design/utils/app_background.dart';
import 'package:ui_design/utils/my_textfield.dart';

import '../utils/my_button.dart';
import '../utils/social_button.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {

  late double screenHeight = MediaQuery.sizeOf(context).height;
  late double screenWidth = MediaQuery.sizeOf(context).width;


  final emailController = TextEditingController();
  final passwordController = TextEditingController();


  Future<User?> signInWithGoogle() async {

    try {

      final GoogleSignIn googleSignIn = GoogleSignIn();

      final GoogleSignInAccount? googleUser =
      await googleSignIn.signIn();

      if (googleUser == null) {
        throw Exception("Google Sign-In aborted by user");
      }

      final GoogleSignInAuthentication googleAuth =
      await googleUser.authentication;

      final AuthCredential credential =
      GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential =
      await FirebaseAuth.instance
          .signInWithCredential(credential);

      return userCredential.user;

    } on FirebaseAuthException catch (e) {

      throw Exception(e.message);

    } catch (e) {

      throw Exception(e.toString());

    }

  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppBackground(
            child: Padding(
              padding:  EdgeInsets.symmetric(horizontal: screenWidth * 0.08),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  SizedBox(
                    height: screenHeight * 0.03,
                  ),

                  Center(child: Image.asset("assets/images/checkmark.png", scale:3,)),

                  SizedBox(
                    height: screenHeight * 0.03,
                  ),

                  RichText(
                    text: const TextSpan(
                      text: 'Welcome back to ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                      children: <TextSpan>[
                        TextSpan(
                          text: 'DO IT',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                          ),
                        ),
                      ],
                    ),),

                  SizedBox(
                    height: screenHeight * 0.01,
                  ),

                  Text("Have an other productive day !",style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700
                  ),),

                  SizedBox(
                    height: screenHeight * 0.03,
                  ),

                  MyTextField(
                      controller: emailController,
                      hintText: "E-mail",
                      prefixIcon: Icons.email
                  ),

                  SizedBox(
                    height: screenHeight * 0.03,
                  ),

                  MyTextField(
                      controller: passwordController,
                      hintText: "Password",
                      prefixIcon: Icons.lock
                  ),

                  SizedBox(
                    height: screenHeight * 0.03,
                  ),

                  Row(mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text("forget password?",style: TextStyle(
                        color: Colors.white.withAlpha(200),
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.white.withAlpha(200),
                        fontWeight: FontWeight.bold
                      ),)
                    ],
                  ),

                  SizedBox(
                    height: screenHeight * 0.03,
                  ),

                  MyButton(title : "sign in" ,screenHeight: screenHeight * 0.04, onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const MyBottomNavBar()),
                    );
                  },),

                  SizedBox(
                    height: screenHeight * 0.03,
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Don't have an account?",style:TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold
                      ),),
                      TextButton(onPressed: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const SignupScreen()),
                        );
                      }, child: Text("sign up",style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold
                      ),))
                    ],
                  ),

                  SizedBox(
                    height: screenHeight * 0.05,
                  ),

                  Row(
                    children: [
                      Text("Sign in with :",style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold
                      ),),

                      SizedBox(
                        width: screenWidth * 0.05,
                      ),


                      SocialButton(
                          onTap: (){},
                          imagePath : "assets/images/apple.png" ,
                          screenHeight: screenHeight * 0.06,
                          screenWidth: screenWidth*0.12
                      ),

                      SizedBox(
                        width: screenWidth * 0.03,
                      ),


                      SocialButton(
                          onTap: () async {
                            await signInWithGoogle();
                            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> MyBottomNavBar()));
                          },
                          imagePath : "assets/images/google.png" ,
                          screenHeight: screenHeight * 0.06,
                          screenWidth: screenWidth*0.12
                      ),


                    ],
                  )

                ],
              ),
            )

        );
  }
}


