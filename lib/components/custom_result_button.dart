import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';



class CustomResultButton extends StatelessWidget {
  final String name;
  final VoidCallback onTap;
  const CustomResultButton({super.key, required this.onTap, required this.name});


  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    /* var themeProvider = Provider.of<ThemeProvider>(context).themeData; */
    return GestureDetector(
      onTap:  onTap,

      child: Container(
      decoration: BoxDecoration(
        
      borderRadius: BorderRadius.circular(20),
      color: Color(0xffFA4242),
      
      
      ),
      width: screenWidth*0.4,
      height: screenHeight*0.04,
      child: Center(child: Text(name, style: GoogleFonts.fredoka(color: Colors.white, fontWeight: FontWeight.w600, fontSize: screenHeight*0.02),) )),
    );
  }
}