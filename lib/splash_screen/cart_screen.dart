import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoe_ecommerce/component/cart_container.dart';
import 'package:shoe_ecommerce/model/best_seller.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<Shoe>(context);
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Padding(
            padding: const EdgeInsets.only(top: 10.0),
            child: Text('My Cart',style: TextStyle(
              fontSize: 20,
              color: Color(0xffFFFFFF)
            ),),
          ),
        ),
        backgroundColor: Color(0xff1A2530),
        leading: Padding(
          padding: const EdgeInsets.only(top: 15.0,left: 15),
          child: Container(
            height: 56,
            width: 56, // half of 44
            decoration: BoxDecoration(
              color: Color(0xff161F28),
              shape: BoxShape.circle,
            ),
            child: Image.asset('images/back_arrow.png',width: 15,height: 15,),
          ),
        ),
      ),
      backgroundColor: Color(0xff1b2631),
        body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: ListView.builder(
                itemCount: provider.cartList.length,
                itemBuilder: (context,index){
                  final shoe = provider.cartList[index];
                  return CartContainer(
                      image: shoe.shoeImagePath,
                      shoeName: shoe.shoeName,
                      shoePrice: shoe.shoePrice,
                      decrement: () { provider.removeItemFromCart(shoe);
                      },
                      increment: ()  {
                        provider.addItemToCart(shoe);
                      },
                      shoeQty:  shoe.quantity.toString(),
                      shoeSizeInLetter: 'L',
                      removeFunc: (){provider.removeEntireItem(shoe);

                      } );
                })
        )
    );
  }
}
