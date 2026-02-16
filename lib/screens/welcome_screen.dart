import 'package:flutter/material.dart';
import 'package:untitled9/screens/login_screen.dart';
import 'package:untitled9/screens/register_screen.dart';
import 'package:untitled9/widgets/auth_button.dart';

class WelcomeScreen extends StatefulWidget {
  static const String screenRoute = 'welcome_screen';
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  bool _isHovered = false; // Track hover state
  @override
  Widget build(BuildContext context) {
    return Scaffold(
         body:Stack(
           children: [
             Container(
             decoration: BoxDecoration(
               gradient: LinearGradient(
                 colors: [
                   Colors.deepOrange[900]!,
                   Colors.deepOrange[600]!,
                   // Colors.deepOrange[200]!,
                   Colors.orange[200]!,
                   // Colors.amber[200]!,
                 ],
                 begin: Alignment.topLeft,
                 end: Alignment.bottomRight,
               ),
               // color: Colors.white38,
             ),
               child: Column(
                 mainAxisAlignment: MainAxisAlignment.center,
                 crossAxisAlignment: CrossAxisAlignment.stretch,
                 children: [
                   Container(
                     height: 150,
                     child: Image.asset('assets/images/logo.png'),
                   ),
                   SizedBox(height: 40),
                   Column(
                     children: [
                       AuthButton(color:Colors.orange[200]!, borderColor: Colors.deepOrange[900]!, title: "Log In", textColor: Colors.deepOrange[900]!,
                           onPressed:() {
                             Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => LoginScreen(),));
                           } ),
                       SizedBox(height: 15),
                       AuthButton(color: Colors.deepOrange[900]!, borderColor: Colors.orange[200]!, title: "Register", textColor: Colors.orange[200]!,
                           onPressed: () {
                         Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => RegisterScreen(),));
                           }),
                     ],
                   ),
                 ],
               ),
           ),
           ],)
      );

  }
}
