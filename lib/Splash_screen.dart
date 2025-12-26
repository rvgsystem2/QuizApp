import 'package:flutter/material.dart';
import 'package:quiz_app/colors.dart';
import 'package:quiz_app/screens/quiz_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return 
      Scaffold(
     body: Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,

          colors: [
          Colors.lightBlue,
          blue,
          darkBlue,
        ],)
      ),
      child: SafeArea(child: Column(
        children: [
          Image.asset("images/light-bulb.png"),
          SizedBox(height: 20,),
          Text("Welcome to Our",
          style: TextStyle(
            color: lightgrey,
            fontSize: 18,
          ),),
          Text("Quiz App",
          style: TextStyle(
            color: lightgrey,
            fontWeight: FontWeight.bold,
            fontSize: 35,
          )

          ),
          SizedBox(height: 30,),
          Align(alignment: Alignment.center,
          child: GestureDetector(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) =>QuizScreen(),), );
            },
            child: Container(
              margin: EdgeInsets.only(bottom: 25),
              alignment: Alignment.center,
              width: MediaQuery.of(context).size.width-100,
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(color: Colors.white,
              borderRadius: BorderRadius.circular(15)),
              child: Text("Get Started",style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
            ),
          ),)
        ],
      )),
     ),
    );
  
  }
}