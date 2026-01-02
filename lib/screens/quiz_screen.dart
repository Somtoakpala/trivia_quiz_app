import 'dart:async';

import 'package:flutter/material.dart';
import 'package:trivia_quiz/components/custom_container_center_quiz.dart';
import 'package:trivia_quiz/components/custom_container_top.dart';
import 'package:trivia_quiz/components/custom_left_button.dart';
import 'package:trivia_quiz/components/custom_right_button.dart';
import 'package:trivia_quiz/components/custom_submit_button.dart';
import 'package:trivia_quiz/models/quiz_question_model.dart';
import 'package:trivia_quiz/screens/result_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  // Variables
  int currentQuestionIndex = 0;
  int? selectedOptionIndex;
  int score = 0;
  late Timer _timer;
  int _timeRemaining = 30; // 2 minutes total for all questions
  bool _isTimeUp = false;

  // Store user answers for all questions
  List<int?> userAnswers = [];

  final List<QuizQuestion> questions = [
    QuizQuestion(
      question: "What does the 'HTTP' in a web address stand for?",
      options: [
        "Hyper Text Transfer Protocol",
        "High-Level Text Transmission Program",
        "Home Tool Transfer Platform",
        "Hyperlink Transfer Text Process",
      ],
      correctAnswerIndex: 0,
    ),
    QuizQuestion(
      question: "In what year was the first iPhone released?",
      options: ["2005", "2007", "2009", "2010"],
      correctAnswerIndex: 1,
    ),
    QuizQuestion(
      question: "What does 'GPU' stand for?",
      options: [
        "Graphics Processing Unit",
        "General Processing Unit",
        "Graphical Power Unit",
        "General Performance Unit",
      ],
      correctAnswerIndex: 0,
    ),
    QuizQuestion(
      question: "Which of these is NOT a valid programming language?",
      options: ["Python", "Java", "C++", "Salmon"],
      correctAnswerIndex: 3,
    ),
    QuizQuestion(
      question: "What does 'SSD' stand for in computing?",
      options: [
        "Solid State Drive",
        "Super Speed Disk",
        "System Storage Device",
        "Serial Storage Drive",
      ],
      correctAnswerIndex: 0,
    ),
    QuizQuestion(
      question: 'Which company was originally called "Cadabra" and changed its name after its founder was advised it sounded too much like "cadaver"',
      options: [
        "Google",
        "eBay",
        "Amazon",
        "Netflix",
      ],
      correctAnswerIndex: 2,
    ),
    QuizQuestion(
      question: 'What is the name of the cute, ghost-like creature that famously appears when you try to copy a DVD on a Mac?',
      options: [
        "The Mac Ghost",
        "The Video Phantom",
        "The DVD Sprite",
        "The Video Pirate",
      ],
      correctAnswerIndex: 2,
    ),
    QuizQuestion(
      question: 'The "@" symbol used in email addresses has a common name in English. What is it?',
      options: [
        "Atmark",
        "Atsign",
        "Atmark",
        "At symbol",
      ],
      correctAnswerIndex: 3,
    ),
    QuizQuestion(
      question: 'What is the name for a malicious software that disguises itself as legitimate software?',
      options: [
        "Trojan Horse",
        "Worm",
        "Virus",
        "Spyware",
      ],
      correctAnswerIndex: 0,
    ),
    QuizQuestion(
      question: 'What was the original name of the social media platform now known as "X"?',
      options: [
        "Twitter",
        "Chirper",
        "Chatter",
        "Twttr",
      ],
      correctAnswerIndex: 0,
    ),
  ];

  @override
  void initState() {
    super.initState();
    // Initialize userAnswers list with null values
    userAnswers = List<int?>.filled(questions.length, null);
    _startTimer();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timeRemaining = 30;
    _isTimeUp = false;

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (_timeRemaining > 0) {
          _timeRemaining--;
        } else {
          _isTimeUp = true;
          _timer.cancel();
          _handleTimeUp();
        }
      });
    });
  }

  void _handleTimeUp() {
    // Store current answer before moving
    _storeAnswer();

    // If it's NOT the last question, move to next question
    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        // Restore previously selected answer for this question if exists
        selectedOptionIndex = userAnswers[currentQuestionIndex];
        // Reset timer for the next question
        _startTimer();
      });
    } else {
      // If it's the last question, calculate final score and submit
      double finalScore = _calculateFinalScore();
      _submission(finalScore, questions, userAnswers);
    }
  }

  // Store the selected answer for current question
  void _storeAnswer() {
    if (selectedOptionIndex != null) {
      userAnswers[currentQuestionIndex] = selectedOptionIndex;
    }
  }

  // Calculate final score based on stored answers
  double _calculateFinalScore() {
    int finalScore = 0;
    for (int i = 0; i < questions.length; i++) {
      if (userAnswers[i] != null &&
          userAnswers[i] == questions[i].correctAnswerIndex) {
        finalScore++;
      }
    }
    double finalScorePercent = finalScore / questions.length;
    return finalScorePercent;
  }

  void _nextQuestion() {
    // Store current answer before moving
    _storeAnswer();

    // Cancel current timer since we're moving manually
    _timer.cancel();

    // Move to next question or show results
    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        // Restore previously selected answer for this question if exists
        selectedOptionIndex = userAnswers[currentQuestionIndex];
      });
      // Restart timer for the next question
      _startTimer();
    } 
  }

  void _previousQuestion() {
    // Store current answer before moving
    _storeAnswer();

    // Cancel current timer since we're moving manually
    _timer.cancel();

    if (currentQuestionIndex > 0) {
      setState(() {
        currentQuestionIndex--;
        // Restore previously selected answer for this question
        selectedOptionIndex = userAnswers[currentQuestionIndex];
      });
      // Restart timer for the previous question
      _startTimer();
    }
  }

  void _submission(double finalScore, List<QuizQuestion> questions, List<int?> userAnswers) {
    _isTimeUp = true;
    _timer.cancel();
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          finalScore: finalScore,
          questions: questions,
          userAnswers: userAnswers,
         
        ),
      ),
    );
  }

  void _showResults() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(_isTimeUp ? "Time's Up!" : "Quiz Completed!"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Your score: $score out of ${questions.length}"),
              SizedBox(height: 10),
              Text(
                "Performance: ${_getPerformanceText()}",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: _getPerformanceColor(),
                ),
              ),
              SizedBox(height: 10),
              if (_isTimeUp)
                Text(
                  "Time expired! Your answers have been automatically submitted.",
                  style: TextStyle(
                    fontStyle: FontStyle.italic,
                    color: Colors.grey[600],
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _resetQuiz();
              },
              child: Text("Play Again"),
            ),
          ],
        );
      },
    );
  }

  String _getPerformanceText() {
    double percentage = score / questions.length;
    if (percentage >= 0.8) return "Excellent! 🎉";
    if (percentage >= 0.6) return "Good Job! 👍";
    if (percentage >= 0.4) return "Not Bad! 🙂";
    return "Keep Practicing! 💪";
  }

  Color _getPerformanceColor() {
    double percentage = score / questions.length;
    if (percentage >= 0.8) return Colors.green;
    if (percentage >= 0.6) return Colors.blue;
    if (percentage >= 0.4) return Colors.orange;
    return Colors.red;
  }

  void _resetQuiz() {
    setState(() {
      currentQuestionIndex = 0;
      selectedOptionIndex = null;
      score = 0;
      _timeRemaining = 30;
      _isTimeUp = false;
      userAnswers = List<int?>.filled(questions.length, null);
    });
    _startTimer();
  }

  String _formatTime(int seconds) {
    return '${(seconds ~/ 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}';
  }

  Color _getTimerColor() {
    if (_timeRemaining > 20) return Colors.green;
    if (_timeRemaining > 10) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(vertical: screenHeight * 0.05),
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
                  children: [
                    CustomContainerTop(
                      imagePath: "images/quiz.png",
                      firstText: "Quiz ${currentQuestionIndex + 1}",
                      timer: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: screenHeight * 0.005,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: _getTimerColor()),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              _isTimeUp ? Icons.timer_off : Icons.timer,
                              color: _getTimerColor(),
                              size: 20,
                            ),
                            SizedBox(width: 8),
                            Text(
                              _formatTime(_timeRemaining),
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: _getTimerColor(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Stack(
                        children: [
                          CustomContainerCenterQuiz(
                            firstText: questions[currentQuestionIndex].question,
                            itemCount:
                                questions[currentQuestionIndex].options.length,
                            currentQuestionIndex: currentQuestionIndex,
                            questions: questions,
                            selectedOptionIndex: selectedOptionIndex,
                            isTimeUp: _isTimeUp,
                            onOptionSelected: (int? newValue) {
                              setState(() {
                                selectedOptionIndex = newValue;
                                // Automatically store answer when user selects an option
                                _storeAnswer();
                              });
                            },
                          ),
                          Visibility(
                            visible:
                                currentQuestionIndex < questions.length - 1,
                            child: Positioned(
                              right: screenWidth * 0.05,
                              bottom: 1,
                              child: CustomButtonRight(onTap: _nextQuestion),
                            ),
                          ),
                          Visibility(
                            visible:
                                currentQuestionIndex == questions.length - 1,
                            child: Positioned(
                              right: screenWidth * 0.05,
                              bottom: 1,
                              child: CustomSubmitButton(
                                onTap: () {
                                  _storeAnswer();
                                  double finalScore = _calculateFinalScore();
                                  _submission(finalScore, questions, userAnswers);
                                },
                              ),
                            ),
                          ),
                          Visibility(
                            visible: currentQuestionIndex > 0,
                            child: Positioned(
                              left: screenWidth * 0.05,
                              bottom: 1,
                              child: CustomButtonLeft(onTap: _previousQuestion),
                            ),
                          ),
                        ],
                      ),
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