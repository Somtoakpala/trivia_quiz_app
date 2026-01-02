import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconify_design_flutter/iconify_design_flutter.dart';
import 'package:trivia_quiz/components/custom_result_button.dart';
import 'package:trivia_quiz/models/quiz_question_model.dart';
import 'package:trivia_quiz/screens/circular_progress.dart';
import 'package:trivia_quiz/screens/review_screen.dart';

class CustomContainerCenter extends StatelessWidget {
  final String? welcomeText;
  final bool? isResult;
  final double? finalScore;
   final List<QuizQuestion>? questions;
  final List<int?>? userAnswers;
 
  
  const CustomContainerCenter({
    super.key, 
    this.welcomeText, 
    this.isResult, 
    this.finalScore,
    this.questions,
    this.userAnswers
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final themeColor = Theme.of(context);
    
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xADD7D5FF),
        borderRadius: BorderRadius.circular(screenHeight * 0.03),
      ),
      width: screenWidth * 0.8,
      height: isResult != null ? screenHeight * 0.5 : screenHeight * 0.7,
      child: Column(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.06, 
                vertical: screenHeight * 0.05,
              ),
              child: Column(
                children: [
                  // Welcome Text Section
                  Visibility(
                    visible: welcomeText != null,
                    child: SizedBox(
                      child: Text(
                        welcomeText ?? "",
                        style: GoogleFonts.fredoka(
                          fontSize: screenHeight * 0.025,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  
                  // Result Section
                  Visibility(
                    visible: isResult != null && isResult == true,
                    child: Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          // Circular Progress
                          CircularPercent(
                            percent: finalScore != null ? finalScore! : 0.0,
                          ),
                          
                          // Stats Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              /* // Missed Quiz Container
                              _buildStatContainer(
                                context: context,
                                count: "4",
                                label: "Quiz Missed",
                                backgroundColor: Colors.white,
                                textColor: Colors.black,
                                icon: "solar:pen-bold",
                                iconColor: null,
                                screenWidth: screenWidth,
                                screenHeight: screenHeight,
                              ),
                              
                              // Completed Quiz Container
                              _buildStatContainer(
                                context: context,
                                count: "4",
                                label: "Quiz Completed",
                                backgroundColor: themeColor.primaryColor,
                                textColor: Colors.white,
                                icon: "carbon:badge",
                                iconColor: Colors.white,
                                screenWidth: screenWidth,
                                screenHeight: screenHeight,
                              ), */
                            ],
                          ),
                          
                          // Review Answers Button
                          Padding(
                            padding: EdgeInsets.only(top: screenHeight * 0.02),
                            child: CustomResultButton(
                              name: "Review Answers", 
                              onTap: () {
                                // Add navigation logic here
                              /*   if(questions != null){
print("questions is not null"); }else{print("null questions");}
                                if(userAnswers != null){
print("userAnswers is not null"); }else{print("null Answers");}
                                if(finalScore != null){
print("finalScore is not null"); }else{print("null FinalScores");} */
Navigator.push(
      context, 
      MaterialPageRoute(
        builder: (context) => ReviewScreen(
          questions: questions!,
          userAnswers: userAnswers!,
          finalScore: finalScore!,
        ),
      ),
    );

                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  // Helper method to build stat containers
  Widget _buildStatContainer({
    required BuildContext context,
    required String count,
    required String label,
    required Color backgroundColor,
    required Color textColor,
    required String icon,
    required Color? iconColor,
    required double screenWidth,
    required double screenHeight,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(screenHeight * 0.02),
      ),
      width: screenWidth * 0.3,
      height: screenHeight * 0.1,
      child: Padding(
        padding: EdgeInsets.all(screenWidth * 0.01),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    count,
                    style: GoogleFonts.fredoka(
                      color: textColor,
                      fontWeight: FontWeight.w600,
                      fontSize: screenHeight * 0.05,
                      height: 0.9,
                    ),
                  ),
                  Text(
                    label,
                    style: GoogleFonts.fredoka(
                      color: textColor,
                      fontWeight: FontWeight.normal,
                      fontSize: screenWidth * 0.025,
                      height: 0.7,
                    ),
                  ),
                ],
              ),
            ),
            IconifyIcon(
              icon: icon,
              color: iconColor,
            ),
          ],
        ),
      ),
    );
  }
}