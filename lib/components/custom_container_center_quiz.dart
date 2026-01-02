import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:trivia_quiz/models/quiz_question_model.dart';

class CustomContainerCenterQuiz extends StatefulWidget {
  final String firstText;
  final int itemCount;
  final int? selectedOptionIndex;
  final List<QuizQuestion> questions;
  final int currentQuestionIndex;
  final bool isTimeUp;
  final Function(int?) onOptionSelected; // Add callback function

  const CustomContainerCenterQuiz({
    super.key, 
    required this.firstText, 
    required this.itemCount, 
    required this.selectedOptionIndex, 
    required this.questions, 
    required this.currentQuestionIndex, 
    required this.isTimeUp,
    required this.onOptionSelected, // Add this parameter
  });

  @override
  State<CustomContainerCenterQuiz> createState() => _CustomContainerCenterQuizState();
}

class _CustomContainerCenterQuizState extends State<CustomContainerCenterQuiz> {
  final int score = 0; 

  @override
  Widget build(BuildContext context) {
    bool isDisabled = widget.isTimeUp;
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    
    return Container(
      decoration: BoxDecoration(
        color: Color(0xADD7D5FF),
        borderRadius: BorderRadius.circular(screenHeight * 0.03)
      ),
      width: screenWidth * 0.8,
      height: screenHeight * 0.7,
      child: Column(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06, vertical: screenHeight * 0.05),
              child: SizedBox(
                child: Column(
                  children: [
                    Text(
                      widget.questions[widget.currentQuestionIndex].question, 
                      style: GoogleFonts.fredoka(fontSize: screenHeight * 0.03, fontWeight: FontWeight.w500), 
                      textAlign: TextAlign.center,
                    ),
                    Expanded(
                      child: RadioGroup(
                        groupValue: widget.selectedOptionIndex,
                        onChanged: (int? value) {
                          if (!isDisabled) {
                            
                            // Use the callback to update the parent state
                            widget.onOptionSelected(value);
                          }
                        },
                        child: ListView.builder(
                          itemCount: widget.itemCount,
                          itemBuilder: (context, index) {
                            return AnimatedContainer(
                              duration: Duration(milliseconds: 300),
                              margin: EdgeInsets.symmetric(vertical: 6),
                              child: Card(
                                elevation: 2,
                                /* color: isDisabled && index == widget.selectedOptionIndex
                                    ? (index == widget.questions[widget.currentQuestionIndex].correctAnswerIndex 
                                        ? Colors.green[50] 
                                        : Colors.red[50])
                                    : null, */
                                child: RadioListTile<int>(
                                  title: Text(
                                    widget.questions[widget.currentQuestionIndex].options[index],
                                    style: TextStyle(
                                      fontSize: 16,
                                      /* color: isDisabled && index == widget.questions[widget.currentQuestionIndex].correctAnswerIndex
                                          ? Colors.green
                                          : (isDisabled && index == widget.selectedOptionIndex && index != widget.questions[widget.currentQuestionIndex].correctAnswerIndex
                                              ? Colors.red
                                              : Colors.black87), */
                                    ),
                                  ),
                                  value: index,
                                  groupValue: widget.selectedOptionIndex,
                                  onChanged: isDisabled ? null : (int? value) {
                                  
                                    // Use the callback to update the parent state
                                    widget.onOptionSelected(value);
                                  },
                                  activeColor: Colors.grey,
                                  contentPadding: EdgeInsets.symmetric(horizontal: 16),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// RadioGroup widget (make sure this is properly implemented)
class RadioGroup extends StatelessWidget {
  final int? groupValue;
  final ValueChanged<int?> onChanged;
  final Widget child;

  const RadioGroup({
    Key? key,
    required this.groupValue,
    required this.onChanged,
    required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return child;
  }
}