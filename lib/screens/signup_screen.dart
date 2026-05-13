import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:ui_design/bottom_nav_bar.dart';
import 'package:ui_design/screens/signin_screen.dart';
import 'package:ui_design/screens/verification_screen.dart';
import 'package:ui_design/utils/app_background.dart';
import 'package:ui_design/utils/my_textfield.dart';

import '../utils/my_button.dart';
import '../utils/social_button.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  late double screenHeight = MediaQuery.sizeOf(context).height;
  late double screenWidth = MediaQuery.sizeOf(context).width;




  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final _auth = FirebaseAuth.instance;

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
    fullNameController.dispose();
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
                  text: 'Welcome to ',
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

                  Text("create an account and Join us now!",style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700
                  ),),

                  SizedBox(
                    height: screenHeight * 0.03,
                  ),

                  MyTextField(
                      controller: fullNameController,
                      hintText: "Full Name",
                      prefixIcon: Icons.person
                  ),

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

                  MyButton(title : "sign up" ,screenHeight: screenHeight * 0.04, onTap: () async {
                    try {
                      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
                          email: emailController.text.trim(),
                          password: passwordController.text.trim()
                      );

                      await userCredential.user!.updateDisplayName(
                        fullNameController.text.trim(),
                      );


                      await userCredential.user!.sendEmailVerification();

                      if (mounted) {
                        showSuccessDialog(context, emailController.text.trim(), fullNameController.text.trim());
                      }
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
                      );
                    }
                  },),

                  SizedBox(
                    height: screenHeight * 0.03,
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Already have an account?",style:TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold
                      ),),
                      TextButton(onPressed: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const SigninScreen()),
                        );
                      }, child: Text("sign in",style: TextStyle(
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
                      Text("Sign Up with :",style: TextStyle(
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



void showSuccessDialog(BuildContext context, String email, String fullName) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      Future.delayed(const Duration(seconds: 4), () {
        if (Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) =>  VerificationScreen(email: email, fullName: fullName,)),
          );

        }
      });

      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  color: Color(0xFFD4EDDA),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  size: 50,
                  color: Color(0xFF28A745),
                ),
              ),
              const SizedBox(height: 24),

              const Text(
                'Your account has been created\nsuccessfully',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 16),

              const Text(
                'You gonna receive a verification code in your email',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}