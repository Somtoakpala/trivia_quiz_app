import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ignore: must_be_immutable
class CustomContainerTop extends StatelessWidget {
  final String firstText;
  final String? secondText;
  final String imagePath;
  final bool? isResult;
  Widget? timer;
   CustomContainerTop({super.key, required this.firstText, required this.imagePath, this.secondText, this.timer, this.isResult});

  @override
  Widget build(BuildContext context) {
    var themeColor= Theme.of(context);
     final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Container(
decoration: BoxDecoration(
color: themeColor.primaryColor,
borderRadius: BorderRadius.circular(screenHeight*0.03)

),
width:screenWidth*0.8,
height: screenHeight*0.15,
child: Row(
children: [
Padding(
  padding: EdgeInsets.only(top: screenHeight*0.02, left: screenWidth*0.05, bottom: screenHeight*0.02,),
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.start,
  children: [
  Text(firstText, style: GoogleFonts.fredoka(fontSize: screenHeight*0.03, fontWeight: FontWeight.w600,color: Colors.white),),
  
  Visibility(
    visible: secondText!=null,
    child: SizedBox(
    width: screenWidth*0.4,
    child: Text(secondText?? "", style: GoogleFonts.fredoka(fontSize: screenHeight*0.015, fontWeight: FontWeight.normal,color: Colors.white), textAlign: TextAlign.left,)),),
  
  Visibility(
    visible: timer !=null,
    child: SizedBox(
     width: screenWidth*0.25,
    child: timer),)
  ],
  
  ),
),
Spacer(),
 Image.asset(imagePath, width: screenWidth*0.3,) 
],

),
    );
  }
}