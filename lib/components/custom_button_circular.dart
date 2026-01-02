import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class CustomButtonCircular extends StatelessWidget {
  final String name;
  final VoidCallback onTap;
  const CustomButtonCircular({super.key, required this.name, required this.onTap});


  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    /* var themeProvider = Provider.of<ThemeProvider>(context).themeData; */
    return GestureDetector(
      onTap:  onTap,

      child: Container(
      decoration: BoxDecoration(

   shape: BoxShape.circle,
      color: Color(0xff4279FA),
      
      
      ),
      width: screenWidth*0.2,
      height: screenWidth*0.2,
      child: Center(child: Text(name.toUpperCase(), style: GoogleFonts.fredoka(color: Colors.white, fontSize: screenHeight*0.02, fontWeight: FontWeight.w600, letterSpacing: screenHeight*0.01),
      
      
        )  )),
    );
  }
}