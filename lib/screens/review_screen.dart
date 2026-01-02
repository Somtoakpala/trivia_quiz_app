import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:trivia_quiz/models/quiz_question_model.dart';
import 'package:trivia_quiz/screens/welcome_screen.dart';

class ReviewScreen extends StatelessWidget {
  final List<QuizQuestion> questions;
  final List<int?> userAnswers;
  final double finalScore;

  const ReviewScreen({
    super.key,
    required this.questions,
    required this.userAnswers,
    required this.finalScore,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Container(
        width: screenWidth,
        height: screenHeight,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/Pattn.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            // Header with "Review Page" title
            Padding(
              padding: EdgeInsets.only(
                top: screenHeight * 0.05,
                left: screenWidth * 0.05,
                right: screenWidth * 0.05,
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        "Review Page", // Changed from "Review Answers"
                        style: GoogleFonts.fredoka(
                          fontSize: screenHeight * 0.03,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  // Empty container for balance
                  SizedBox(width: screenWidth * 0.1),
                ],
              ),
            ),

            // Score Summary
            Container(
              margin: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.05,
                vertical: screenHeight * 0.02,
              ),
              padding: EdgeInsets.all(screenWidth * 0.04),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(screenHeight * 0.02),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildScoreItem(
                    context: context,
                    label: "Score",
                    value: "${(finalScore * 100).toStringAsFixed(1)}%",
                    color: _getScoreColor(finalScore),
                  ),
                  _buildScoreItem(
                    context: context,
                    label: "Correct",
                    value: "${_getCorrectCount()}/${questions.length}",
                    color: Colors.green,
                  ),
                  _buildScoreItem(
                    context: context,
                    label: "Incorrect",
                    value: "${_getIncorrectCount()}/${questions.length}",
                    color: Colors.red,
                  ),
                ],
              ),
            ),

            // Questions List
            Expanded(
              child: Container(
                margin: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.05,
                  vertical: screenHeight * 0.01,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(screenHeight * 0.02),
                ),
                child: ListView.builder(
                  padding: EdgeInsets.all(screenWidth * 0.04),
                  itemCount: questions.length,
                  itemBuilder: (context, index) {
                    return _buildQuestionReview(
                      context: context,
                      question: questions[index],
                      questionNumber: index + 1,
                      userAnswer: userAnswers[index],
                    );
                  },
                ),
              ),
            ),

            // Try Again Button
            Container(
              margin: EdgeInsets.only(
                bottom: screenHeight * 0.03,
                left: screenWidth * 0.05,
                right: screenWidth * 0.05,
              ),
              child: ElevatedButton(
                onPressed: () {
                  _navigateToWelcomeScreen(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C63FF),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(screenHeight * 0.02),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.1,
                    vertical: screenHeight * 0.02,
                  ),
                  elevation: 5,
                  shadowColor: Colors.black.withOpacity(0.3),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.refresh,
                      size: screenHeight * 0.025,
                    ),
                    SizedBox(width: screenWidth * 0.02),
                    Text(
                      "Try Again",
                      style: GoogleFonts.fredoka(
                        fontSize: screenHeight * 0.022,
                        fontWeight: FontWeight.w600,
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

  void _navigateToWelcomeScreen(BuildContext context) {
    // This will clear all routes and start fresh from WelcomeScreen
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const WelcomeScreen()),
      (route) => false, // Remove all previous routes
    );
  }

  Widget _buildScoreItem({
    required BuildContext context,
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.fredoka(
            fontSize: MediaQuery.of(context).size.height * 0.025,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.fredoka(
            fontSize: MediaQuery.of(context).size.height * 0.016,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildQuestionReview({
    required BuildContext context,
    required QuizQuestion question,
    required int questionNumber,
    required int? userAnswer,
  }) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isCorrect = userAnswer == question.correctAnswerIndex;

    return Container(
      margin: EdgeInsets.only(bottom: screenHeight * 0.02),
      padding: EdgeInsets.all(screenWidth * 0.04),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(screenHeight * 0.015),
        border: Border.all(
          color: isCorrect ? Colors.green.withOpacity(0.3) : Colors.red.withOpacity(0.3),
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Question Header
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.03,
                  vertical: screenHeight * 0.005,
                ),
                decoration: BoxDecoration(
                  color: isCorrect ? Colors.green : Colors.red,
                  borderRadius: BorderRadius.circular(screenHeight * 0.01),
                ),
                child: Text(
                  "Q$questionNumber",
                  style: GoogleFonts.fredoka(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: screenHeight * 0.016,
                  ),
                ),
              ),
              SizedBox(width: screenWidth * 0.02),
              Text(
                isCorrect ? "Correct" : "Incorrect",
                style: GoogleFonts.fredoka(
                  color: isCorrect ? Colors.green : Colors.red,
                  fontWeight: FontWeight.w500,
                  fontSize: screenHeight * 0.016,
                ),
              ),
              const Spacer(),
              Icon(
                isCorrect ? Icons.check_circle : Icons.cancel,
                color: isCorrect ? Colors.green : Colors.red,
                size: screenHeight * 0.025,
              ),
            ],
          ),

          SizedBox(height: screenHeight * 0.01),

          // Question Text
          Text(
            question.question,
            style: GoogleFonts.fredoka(
              fontSize: screenHeight * 0.02,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),

          SizedBox(height: screenHeight * 0.015),

          // Options
          Column(
            children: List.generate(question.options.length, (optionIndex) {
              final isUserAnswer = userAnswer == optionIndex;
              final isCorrectAnswer = optionIndex == question.correctAnswerIndex;
              
              Color backgroundColor = Colors.transparent;
              Color textColor = Colors.black87;
              Color borderColor = Colors.grey[300]!;
              String prefix = "";

              if (isUserAnswer && isCorrectAnswer) {
                // User selected the correct answer
                backgroundColor = Colors.green.withOpacity(0.1);
                borderColor = Colors.green;
                textColor = Colors.green;
                prefix = "✓ Your Answer";
              } else if (isUserAnswer && !isCorrectAnswer) {
                // User selected wrong answer
                backgroundColor = Colors.red.withOpacity(0.1);
                borderColor = Colors.red;
                textColor = Colors.red;
                prefix = "✗ Your Answer";
              } else if (isCorrectAnswer) {
                // Correct answer that user didn't select
                backgroundColor = Colors.green.withOpacity(0.1);
                borderColor = Colors.green;
                textColor = Colors.green;
                prefix = "✓ Correct Answer";
              }

              return Container(
                width: double.infinity,
                margin: EdgeInsets.only(bottom: screenHeight * 0.008),
                padding: EdgeInsets.all(screenWidth * 0.03),
                decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: BorderRadius.circular(screenHeight * 0.01),
                  border: Border.all(color: borderColor, width: 1.5),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Option Letter
                    Container(
                      width: screenHeight * 0.025,
                      height: screenHeight * 0.025,
                      decoration: BoxDecoration(
                        color: borderColor,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          String.fromCharCode(65 + optionIndex), // A, B, C, D
                          style: GoogleFonts.fredoka(
                            color: Colors.white,
                            fontSize: screenHeight * 0.014,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    
                    SizedBox(width: screenWidth * 0.02),
                    
                    // Option Text
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (prefix.isNotEmpty)
                            Text(
                              prefix,
                              style: GoogleFonts.fredoka(
                                color: textColor,
                                fontSize: screenHeight * 0.012,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          Text(
                            question.options[optionIndex],
                            style: GoogleFonts.fredoka(
                              color: textColor,
                              fontSize: screenHeight * 0.018,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  int _getCorrectCount() {
    int count = 0;
    for (int i = 0; i < questions.length; i++) {
      if (userAnswers[i] == questions[i].correctAnswerIndex) {
        count++;
      }
    }
    return count;
  }

  int _getIncorrectCount() {
    int count = 0;
    for (int i = 0; i < questions.length; i++) {
      if (userAnswers[i] != null && userAnswers[i] != questions[i].correctAnswerIndex) {
        count++;
      }
    }
    return count;
  }

  Color _getScoreColor(double score) {
    if (score >= 0.8) return Colors.green;
    if (score >= 0.6) return Colors.blue;
    if (score >= 0.4) return Colors.orange;
    return Colors.red;
  }
}