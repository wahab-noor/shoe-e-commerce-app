import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shoe_ecommerce/component/appbar.dart';
import 'package:shoe_ecommerce/model/best_seller.dart';
import 'package:shoe_ecommerce/model/new_gallery.dart';
import 'package:shoe_ecommerce/model/shoe_size.dart';
import 'package:shoe_ecommerce/splash_screen/cart_screen.dart';

class BestChoice extends StatefulWidget {
  final String shoeImagePath;
  final String shoeName;
  final double shoePrice;
  const BestChoice({
    required this.shoeName,
    required this.shoeImagePath,
    required this.shoePrice,
    super.key,
  });

  @override
  State<BestChoice> createState() => _BestChoiceState();
}

class _BestChoiceState extends State<BestChoice> {
  int index = 0;
  int shoeSizeIndex = 2;

  Map<int, double> shoePrices = {
    38: 800.00,
    39: 820.00,
    40: 850.00,
    41: 900.00,
    42: 920.00,
    43: 950.00,
  };
  int? selectedSize;
  double? selectedPrice;

  void updatePrice(int size) {
    setState(() {
      selectedSize = size;
      selectedPrice = shoePrices[size];
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Shoe>(context);

    return Scaffold(
      backgroundColor: Color(0xff1A2530),
      appBar: customAppBar(
        passLeftWidget: Container(
          height: 56,
          width: 56, // half of 44
          decoration: BoxDecoration(
            color: Color(0xff161F28),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Image.asset(
              'images/back.png',
              height: 20,
              width: 20,
              fit: BoxFit.contain,
            ),
          ),
        ),
        passMidWidget: Column(
          children: [
            Text(
              'Mens Shoes',
              style: TextStyle(color: Color(0xffFFFFFF), fontSize: 16),
            ),
          ],
        ),
        passRightWidget: [
          Padding(
            padding: EdgeInsets.only(right: 10, top: 10),
            child: Badge(
              alignment: Alignment.topRight,
              label: Text('${provider.cartList.length}',style: TextStyle(fontSize: 12),),
              largeSize: 15,
              backgroundColor: Color(0xffD13213),
              child: InkWell(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => CartScreen()));
                },
                child: Container(
                  height: 44,
                  width: 44, // half of 44
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xff161F28),
                  ),
                  child: Center(
                    child: Image.asset(
                      'images/cart.png',
                      height: 24,
                      width: 24,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),

            ),
          ),
        ],
        bgColor: Color(0xff1A2530),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 260,
              child: Stack(
                children: [
                  Positioned(
                    top: 20,
                    left: 90,
                    child: Image(
                      image: AssetImage(widget.shoeImagePath),
                      height: 200,
                    ),
                  ),
                  Positioned(
                    left: 90,
                    top: 180,
                    child: Image(
                      image: AssetImage('images/circle.png'),
                      height: 50,
                      width: 310,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: double.maxFinite,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                color: Color(0xff161F28),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.only(left: 20.0, top: 10),
                    child: Text(
                      'BEST SELLER',
                      style: TextStyle(color: Color(0xff5B9EE1), fontSize: 15),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: Text(
                      widget.shoeName,
                      style: TextStyle(color: Color(0xffFFFFFF), fontSize: 20),
                    ),
                  ),
                  SizedBox(height: 7),
                  Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: Text(
                      '\$${widget.shoePrice}',
                      style: TextStyle(color: Color(0xffFFFFFF), fontSize: 20),
                    ),
                  ),
                  SizedBox(height: 7),
                  Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: Text(
                      'Air Jordan is an American brand of basketball\nshoes athletic, casual, and style clothing\nproduced by Nike....',
                      style: TextStyle(color: Color(0xff707B81), fontSize: 18),
                    ),
                  ),
                  SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: Text(
                      'Gallery',
                      style: TextStyle(color: Color(0xffFFFFFF), fontSize: 22),
                    ),
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    height: 55,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20.0),
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: newGallery.length,
                        itemBuilder: (context, index) {
                          final gallery = newGallery[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8.0,
                            ),
                            child: Container(
                              width: 56,
                              decoration: BoxDecoration(
                                color: Color(0xff1A2530),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceAround,
                                children: [
                                  Image(
                                    image: AssetImage(gallery.shoeImage),
                                    height: 21,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 20.0),
                        child: Text(
                          'Size',
                          style: TextStyle(
                            color: Color(0xffFFFFFF),
                            fontSize: 22,
                          ),
                        ),
                      ),
                      Spacer(),
                      InkWell(
                        onTap: () {
                          setState(() {
                            index = 0;
                          });
                        },
                        child: Text(
                          'EU',
                          style: TextStyle(
                            fontSize: 20,
                            color:
                            index == 0 ? Colors.white : Color(0xff707B81),
                          ),
                        ),
                      ),
                      SizedBox(width: 14),
                      InkWell(
                        onTap: () {
                          setState(() {
                            index = 1;
                          });
                        },
                        child: Text(
                          'US',
                          style: TextStyle(
                            fontSize: 20,
                            color:
                            index == 1 ? Colors.white : Color(0xff707B81),
                          ),
                        ),
                      ),
                      SizedBox(width: 14),
                      InkWell(
                        onTap: () {
                          setState(() {
                            index = 2;
                          });
                        },
                        child: Text(
                          'UK',
                          style: TextStyle(
                            fontSize: 20,
                            color:
                            index == 2 ? Colors.white : Color(0xff707B81),
                          ),
                        ),
                      ),
                      SizedBox(width: 14),
                    ],
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    height: 50,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20.0),
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: europeShoeList.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 13.0,
                            ),
                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  shoeSizeIndex = index;
                                });
                              },
                              child: Container(
                                //height: 45,
                                width: 50,
                                decoration: BoxDecoration(
                                  color:
                                  shoeSizeIndex == index
                                      ? Color(0xff5B9EE1)
                                      : Color(0xff1A2530),
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: InkWell(
                                    onTap: () {
                                      setState(() {
                                        shoeSizeIndex = index;
                                      });
                                    },
                                    child: Text(
                                      europeShoeList[index].shoeSize.toString(),
                                      style: TextStyle(
                                        color:
                                        shoeSizeIndex == index
                                            ? Color(0xffFFFFFF)
                                            : Color(0xff707B81),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    height: 95,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      color: Color(0xff17202a),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20.0, right: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              Text('Price', style: TextStyle(
                                fontSize: 20,
                                color: Color(0xff707B81),
                              ),),
                              const SizedBox(height: 10,),
                              Text('900.00', style: TextStyle(fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xffFFFFFF)),)
                            ],
                          ),
                          InkWell(
                            onTap: (){
                              final shoe = BestSeller(
                                  shoeImagePath: widget.shoeImagePath,
                                  shoeName: widget.shoeName,
                                  shoePrice: widget.shoePrice);
                              Provider.of<Shoe>(context,listen: false).addItemToCart(shoe);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(40),
                                  color: Color(0xff5B9EE1)
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 10),
                                child: Text('Add to Cart',style: GoogleFonts.outfit(fontSize: 18,color: Color(0xffFFFFFF)),),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}