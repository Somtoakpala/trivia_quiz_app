import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconify_design_flutter/iconify_design_flutter.dart';


class CustomSubmitButton extends StatelessWidget {
  
  final VoidCallback onTap;
  const CustomSubmitButton({super.key, required this.onTap});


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
      width: screenWidth*0.25,
      height: screenHeight*0.06,
      child: Center(child: Text("Submit", style: GoogleFonts.fredoka(color: Colors.white, fontSize: screenWidth*0.04),) )),
    );
  }
}