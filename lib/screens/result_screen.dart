// import 'package:flutter/material.dart';
// import 'package:quiz_app/Splash_screen.dart';
// import 'package:quiz_app/colors.dart';

// class ResultScreen extends StatelessWidget {
//   final int correctAnswer;
//   final int incorrect_answers;
//   final int totalQuestion;

//   const ResultScreen({
//     super.key,
//     required this.correctAnswer,
//     required this.incorrect_answers,
//     required this.totalQuestion,
//   });

//   @override
//   Widget build(BuildContext context) {
//     double correctPercentage = (correctAnswer/totalQuestion*100);
//     return  Container(
//       padding: EdgeInsets.all(15),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,

//           colors: [
//           Colors.lightBlue,
//           blue,
//           darkBlue,
//         ],)
//       ),

//       child: Center(
//         child: Column(
//           children: [Text("Congratulation", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,
//           color: Colors.white),
//          ),
//          Text("${correctPercentage.toStringAsFixed(1)}%", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold,
//           color: Colors.white)),
//           Text("Correct Answer: $correctAnswer", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,
//           color: Colors.green),
//          ),
//            Text("Incorrect Answer: $incorrect_answers", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,
//           color: Colors.red),
//          ),
//          SizedBox(height: 20,),
//          ElevatedButton(onPressed: (){
//           Navigator.push(context, MaterialPageRoute(builder: (context) => SplashScreen(),),);
//          }, child: Text("Back to Home"),)
//          ],
//         ),
//       ),
//     );

//   }
// }