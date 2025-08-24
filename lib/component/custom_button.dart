import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
// Function for button
Widget customButton({required String buttonName}) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        color: Color(0xff5B9EE1)
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 10),
        child: Text(buttonName.toString(),style: GoogleFonts.outfit(fontSize: 18,color: Color(0xffFFFFFF)),),
      ),
    );
}