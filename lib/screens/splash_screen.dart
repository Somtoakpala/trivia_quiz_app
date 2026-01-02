import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:trivia_quiz/components/custom_button.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
     // Get screen dimensions
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    var themeColor = Theme.of(context);
    return Scaffold(

      body: Column(
        children: [
          Expanded(
            child: Container(
              width: screenWidth,
              height: screenHeight,
              decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage("images/Pattn.png"), fit: BoxFit.cover )
                
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
              Text('Trivia Quiz', style: GoogleFonts.fredoka(fontSize: screenHeight*0.08, fontWeight: FontWeight.w600, color: themeColor.primaryColor),),
              SizedBox(
            width: screenWidth,
            height: screenHeight*0.5,
            child: Image.asset("images/splash_img.png"),
            
              ),
            
              SizedBox(
                
                child: Column(
                  children: [
                    Text('Ready to Play?', style: GoogleFonts.fredoka(fontSize: screenHeight*0.04, fontWeight: FontWeight.w500, color: themeColor.secondaryHeaderColor),),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: screenWidth*0.2,),
                      child: Text('A world of trivia awaits. How much do you really know?', style: GoogleFonts.fredoka(fontSize: screenHeight*0.03, fontWeight: FontWeight.normal), textAlign: TextAlign.center,),
                    ),
                  ],
                ),
              ),
                
                Padding(
                  padding: EdgeInsets.symmetric(vertical: screenHeight*0.02),
                  child: CustomButton(name: "Start Now", onTap: (){ Navigator.pushNamed(context, "/welcome");}),
                )
              
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}