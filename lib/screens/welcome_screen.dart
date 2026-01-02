import 'package:flutter/material.dart';

import 'package:trivia_quiz/components/custom_button_circular.dart';
import 'package:trivia_quiz/components/custom_container_center.dart';

import 'package:trivia_quiz/components/custom_container_top.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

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
                    CustomContainerTop(imagePath: "images/Techy.png", firstText: "Hello!, Techy", secondText: "Are you ready to prove your genius?",),
                    Stack(
                      children: [
                        CustomContainerCenter(welcomeText: "Welcome to the arena of the mind! You will face 10 questions from a galaxy of topics.\n\nThink you can score a perfect 100%? Let's find out.\n\nYour quest for trivia glory starts... NOW!",),
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: CustomButtonCircular(
                            name: "GO",
                            onTap: () {
                              Navigator.pushNamedAndRemoveUntil(
                                context,
                                "/quiz",
                                (route) => route.isFirst,
                              );
                            },
                          ),
                        ),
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
