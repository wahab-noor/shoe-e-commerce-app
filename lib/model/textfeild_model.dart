import 'package:flutter/material.dart';

InputDecoration fieldDecoration (String hintText,Widget? passSuffixIcon){
  return InputDecoration(
    hintText: hintText,
    suffixIcon: passSuffixIcon,
    hintStyle: const TextStyle(
        color: Color(0xffD9D9D9), fontSize: 15,fontFamily: 'Poppins SemiBold'),
    fillColor: const Color(0xff161F28),
    filled: true,
    enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25),
        borderSide: BorderSide.none
    ),
    focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25),
        borderSide: BorderSide.none
    ),
  );
}