import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Widget myButton ({required String buttonName,required double buttonWidth}){
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        height: 55,
        width: buttonWidth,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: Color(0xff5B9EE1),
        ),
        child: Center(child: Text(buttonName.toString(),style: GoogleFonts.outfit(fontSize: 22,color: Color(0xffFFFFFF)),)),
      ),
    );
}