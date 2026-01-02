import 'package:flutter/material.dart';
import 'package:trivia_quiz/components/custom_container_center.dart';

import 'package:trivia_quiz/components/custom_container_top.dart';
import 'package:trivia_quiz/models/quiz_question_model.dart';
import 'package:trivia_quiz/screens/circular_progress.dart';

class ResultScreen extends StatelessWidget {
   final List<QuizQuestion> questions;
  final List<int?> userAnswers;
  final double finalScore;

  const ResultScreen({super.key, required this.finalScore, required this.questions, required this.userAnswers });

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: Container(
                width: screenWidth,
                height: screenHeight,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("images/Pattn.png"),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: screenHeight * 0.01,
                  children: [
                    CustomContainerTop(imagePath: "images/Success.png", firstText: "Quiz Result",),
                    Stack(
                      children: [
                        
                        CustomContainerCenter(isResult: true,finalScore: finalScore, questions: questions, userAnswers: userAnswers,),

                          
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
