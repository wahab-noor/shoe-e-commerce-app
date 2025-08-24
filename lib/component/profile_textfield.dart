import 'package:flutter/material.dart';

class ProfileTextfield extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final bool obsecureText;

  const ProfileTextfield({super.key, required this.hintText,required this.controller, required this.obsecureText});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xff101828),
        borderRadius: BorderRadius.circular(30)
      ),
      padding: EdgeInsets.all(6),
      child: TextFormField(
        obscureText: obsecureText,
          style: TextStyle(color: Color(0xffffffff)),
        controller: controller,
        cursorHeight: 20,
        cursorColor: Color(0xffFFFFFF),
        decoration: InputDecoration(
          fillColor: Color(0xff101828),
          filled: true,
          hintText: hintText,
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(color: Color(0xffF87265)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
        ),

      ),
    );
  }
}
