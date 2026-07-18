import 'dart:ui';

import 'package:flutter/material.dart';
import '../screens/home_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 217, 209, 218),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/welcome.png',
              fit: BoxFit.cover,
              alignment: Alignment.bottomCenter,
              ),
            ),

          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
            child: Container(
              color: Colors.black.withValues(alpha: 0.3),
            ) ,
            )
            ),
 
      Center(
       child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 100),
          Icon(Icons.photo_library , size: 100, color: Colors.white60,),
          const SizedBox(height: 30),
          const Text(
            "Welcome to the 'Cool Gurl'z' Photo Collection ",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 150),

        Align( 
        alignment: Alignment.bottomRight,
        child:Padding(
          padding: const EdgeInsetsGeometry.only(right: 100, bottom: 20 ),
          child: SizedBox(
            height: 70,
            width: 250,
         child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 234, 242, 235),
            padding: const EdgeInsets.symmetric(horizontal: 40 , vertical: 10),
            alignment: Alignment.bottomRight,
            side: BorderSide(
              color: const Color.fromARGB(250, 70, 89, 72),
              width: 4
            ),
            shape : RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20)
            )
          ),
          onPressed: (){
            Navigator.pushReplacement(
              context, 
              MaterialPageRoute (builder: (context) => HomeScreen()
              )
            );
          },
           
           label: const Text(
            'Enter Gallery\n➠ ',
            
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color.fromARGB(255, 65, 42, 54),
              fontSize: 25,
            ),
           ),
           
      
      )
        )
        )
        )
        ]
      )
      )
        ]
      )
    );
  }
}