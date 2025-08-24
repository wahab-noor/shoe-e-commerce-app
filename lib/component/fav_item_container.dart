
import 'package:flutter/material.dart';
import 'package:shoe_ecommerce/Screens/fav_shoe_screen.dart';

class FavItemContainer extends StatefulWidget {
  final String title;
  final String shoeName;
  final Widget iconImage;
  final double shoePrice;
  final String imagePath;
  const FavItemContainer({super.key,required this.title, required this.shoeName,required this.iconImage ,required this.shoePrice,  required this.imagePath});

  @override
  State<FavItemContainer> createState() => _FavItemContainerState();
}

class _FavItemContainerState extends State<FavItemContainer> {

  @override
  Widget build(BuildContext context) {

    return Container(
      height: 203,
      width: 156,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Color(0xff161F28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 18.0,left: 15),
            child: widget.iconImage,
          ),
          Center(child: Image.asset(widget.imagePath,height: 75, width: 120,)),
          SizedBox(height: 15,),
          Padding(
            padding: const EdgeInsets.only(left:15.0),
            child: Text(widget.title,style: TextStyle(color: Color(0xff5B9EE1)),),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: Text(widget.shoeName,style: TextStyle(color: Color(0xffFFFFFF)),),
          ),
          SizedBox(height: 10,),
         Padding(
           padding: const EdgeInsets.only(right: 10.0),
           child: Row(
             children: [
               Padding(
                 padding: const EdgeInsets.only(left: 15.0),
                 child: Text('\$${widget.shoePrice.toStringAsFixed(2)}',style: TextStyle(color: Color(0xffFFFFFF)),),
               ),
               Spacer(),
               Container(
                 height: 15,
                 width: 15,
                 decoration: BoxDecoration(
                   shape: BoxShape.circle,
                   color: Color(0xff656B7E),
                 ),
               ),
               SizedBox(width: 8,),
               Container(
                 height: 15,
                 width: 15,
                 decoration: BoxDecoration(
                   shape: BoxShape.circle,
                   color: Color(0xff6CCFC0),
                 ),
               ),
             ],
           ),
         )
        ],
      ),

    );
  }
}
