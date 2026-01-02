import 'package:flutter/material.dart';
import 'package:iconify_design_flutter/iconify_design_flutter.dart';


class CustomButtonLeft extends StatelessWidget {
  
  final VoidCallback onTap;
  const CustomButtonLeft({super.key, required this.onTap});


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
      color: Color(0xff4279FA),
      
      
      ),
      width: screenWidth*0.25,
      height: screenHeight*0.06,
      child: Center(child: IconifyIcon(icon: "mdi:arrow-left-thin", size: screenWidth*0.5, color: Colors.white,)  )),
    );
  }
}