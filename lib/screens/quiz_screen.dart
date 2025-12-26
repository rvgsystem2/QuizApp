import 'dart:async';

import 'package:flutter/material.dart';
import 'package:quiz_app/colors.dart';
import 'package:quiz_app/services/api_services.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late Future<dynamic> quiz;

  @override
  void initState() {
    super.initState();
    quiz = getQuizData();
    startTimer();
  }

  int seconds = 60;
  int currentIndexOfQuestion = 0;
  Timer? timer;
  bool isLoading = false;
  List optionList = [];

  int correctAnswer = 0;
  int incorrect_answers = 0;

  List<Color> optionColor = [
    Colors.white,
    Colors.white,
    Colors.white,
    Colors.white,
  ];

  void resetColor() {
    optionColor = List.generate(4, (_) => Colors.white);
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (seconds > 0) {
        setState(() {
          seconds--;
        });
      } else {
        if (currentIndexOfQuestion < 9) {
          gotoNextQuestion();
        } else {
          timer.cancel();
        }
      }
    });
  }

  void gotoNextQuestion() {
    timer?.cancel();

    setState(() {
      isLoading = false;
      resetColor();
      currentIndexOfQuestion++;
       timer?.cancel();
      seconds = 60;
        startTimer();
    });

  
  }

  @override
  void dispose() {
   
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: const EdgeInsets.all(15),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.lightBlue,
              blue,
              darkBlue,
            ],
          ),
        ),
        child: FutureBuilder(
          future: quiz,
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            if (snapshot.hasData) {
              var data = snapshot.data["results"];

              if (!isLoading) {
                optionList = [];
                optionList.addAll(
                  data[currentIndexOfQuestion]['incorrect_answers'],
                );
                optionList.add(
                  data[currentIndexOfQuestion]['correct_answer'],
                );
                optionList.shuffle();
                resetColor();
                isLoading = true;
              }

              return SafeArea(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              border: Border.all(
                                color: lightgrey,
                                width: 2,
                              ),
                            ),
                            child: IconButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              icon: const Icon(Icons.close),
                              color: Colors.white,
                              iconSize: 30,
                            ),
                          ),
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              Text(
                                "$seconds",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 25,
                                ),
                              ),
                              SizedBox(
                                height: 70,
                                width: 70,
                                child: CircularProgressIndicator(
                                  value: seconds / 60,
                                  valueColor:
                                      const AlwaysStoppedAnimation(Colors.white),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                      const SizedBox(height: 20),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Question ${currentIndexOfQuestion + 1} of ${data.length}",
                          style: const TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        data[currentIndexOfQuestion]['question'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: optionList.length,
                        itemBuilder: (BuildContext context, int index) {
                          var correctAnswer =
                              data[currentIndexOfQuestion]['correct_answer'];

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                if (optionList[index].toString() ==
                                    correctAnswer.toString()) {
                                  optionColor[index] = Colors.green;
                                } else {
                                  optionColor[index] = Colors.red;
                                }
                              });

                              if (currentIndexOfQuestion < data.length - 1) {
                                Future.delayed(const Duration(seconds: 1), () {
                                  gotoNextQuestion();
                                });
                              } else {
                                timer?.cancel();
                              }
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 20),
                              alignment: Alignment.center,
                              width:
                                  MediaQuery.of(context).size.width - 100,
                              padding: const EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                color: optionColor[index],
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                optionList[index].toString(),
                                style: const TextStyle(
                                  fontSize: 18,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            } else {
              return const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation(Colors.white),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
