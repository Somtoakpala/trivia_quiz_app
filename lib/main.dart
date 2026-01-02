import 'package:flutter/material.dart';
import 'package:trivia_quiz/screens/welcome_screen.dart';
import 'package:trivia_quiz/screens/quiz_screen.dart';
import 'package:trivia_quiz/screens/splash_screen.dart';

void main() {
  runApp(const TriviaQuiz());
}

class TriviaQuiz extends StatelessWidget {
  const TriviaQuiz({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Trivia Quiz',
      theme: ThemeData(
      
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        primaryColor: Color(0xff4279FA),
        secondaryHeaderColor: Color(0xffC13DB5),
        
      ),
      home: SplashScreen(),

      routes: {
        "/welcome": (context) => WelcomeScreen(),
        "/quiz": (context)=> QuizScreen(),
       /*  "/result": (context)=> ResultScreen(finalScore: 0,), */


      },
    );
  }
}

