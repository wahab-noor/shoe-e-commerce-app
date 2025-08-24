import 'dart:ui';

import 'package:flutter/cupertino.dart';

class ShoeBrand {
  final String name ;
  final String image ;
  final Color? shoeColor ;
  ShoeBrand({required this.name, required this.image, this.shoeColor});
}

  List <ShoeBrand> listOfShoe = [
    ShoeBrand(name: 'Nike', image: 'images/nike.png',shoeColor: Color(0xffFFFFFF)),
    ShoeBrand(name: 'Puma', image: 'images/puma.png'),
    ShoeBrand(name: 'Armour', image: 'images/armour.png'),
    ShoeBrand(name: 'Adidas', image: 'images/adidas.png'),
    ShoeBrand(name: 'Converse', image: 'images/converse.png')

  ];