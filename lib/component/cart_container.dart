import 'package:flutter/material.dart';

class CartContainer extends StatefulWidget {
  final String image;
  final String shoeName;
  final double shoePrice;
  final void Function()? decrement;
  final void Function()? increment;
  final String shoeQty;
  final String shoeSizeInLetter;
  final void Function()? removeFunc;
  const CartContainer({
    required this.image,
    required this.shoeName,
    required this.shoePrice,
    required this.decrement,
    required this.increment,
    required this.shoeQty,
    required this.shoeSizeInLetter,
    required this.removeFunc,
    super.key,
  });

  @override
  State<CartContainer> createState() => _CartContainerState();
}

class _CartContainerState extends State<CartContainer> {
  bool isHoveringDelete = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 30,),
       Row(
         children: [
           Container(
             margin: EdgeInsets.only(bottom: 12),
             height: 85,
             width: 87,
             decoration: BoxDecoration(
               borderRadius: BorderRadius.circular(20),
               color: Color(0xff161F28),
             ),
             child: Center(child: Image.asset(widget.image, height: 36, width: 75)),
           ),
           SizedBox(width: 15,),
           Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               Text(widget.shoeName,style: TextStyle(
                 fontSize: 16,
                 color: Color(0xffFFFFFF)
               ),),
               Text(widget.shoePrice.toString(),style: TextStyle(
                   fontSize: 16,
                   color: Color(0xffFFFFFF))),
               Row(
                 mainAxisAlignment: MainAxisAlignment.start,
                 children: [
                   InkWell(
                     onTap: widget.decrement,
                     child: Container(
                       height: 24,
                       width: 24,
                       decoration: BoxDecoration(
                         shape: BoxShape.circle,
                         color: Color(0xff161F28),
                       ),
                       child: Icon(Icons.remove,size: 10,color: Color(0xff828A89),),
                     ),
                   ),
                   SizedBox(width: 15,),
                   Text(widget.shoeQty,style: TextStyle(
                     fontSize: 12,
                     color: Color(0xffFFFFFF),
                   ),),
                   SizedBox(width: 15,),
                   InkWell(
                     onTap: widget.increment,
                     child: Container(
                       height: 24,
                       width: 24,
                       decoration: BoxDecoration(
                         shape: BoxShape.circle,
                         color: Color(0xff161F28),
                       ),
                       child: Icon(Icons.add,size: 10,color: Color(0xff828A89),),
                     ),
                   ),
                 ],
               )
             ],
           ),
           Spacer(),
           Column(
             children: [
               Text(widget.shoeSizeInLetter,style: TextStyle(
                 fontSize: 20,
                 color: Color(0xffFFFFFF),
               ),),
               SizedBox(height: 8,),
               MouseRegion(
                 onEnter: (_) => setState(() => isHoveringDelete = true),
                 onExit: (_) => setState(() => isHoveringDelete = false),
                 child: InkWell(
                     onTap: widget.removeFunc,
                     child: Image.asset('images/delete_icon.png',height: 22,width: 20,
                       color: isHoveringDelete ? Color(0xffF87265) : Color(0xff707B81))),
               )
             ],
           )
         ],
       )
      ],
    );
  }
}
