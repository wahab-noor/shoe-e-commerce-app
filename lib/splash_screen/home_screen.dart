import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shoe_ecommerce/Screens/men_shoes.dart';
import 'package:shoe_ecommerce/Screens/see_all.dart';
import 'package:shoe_ecommerce/authentication/sign_in.dart';
import 'package:shoe_ecommerce/component/appbar.dart';
import 'package:shoe_ecommerce/component/drawer.dart';
import 'package:shoe_ecommerce/model/best_seller.dart';
import 'package:shoe_ecommerce/model/shoe_brand_model.dart';
import 'package:shoe_ecommerce/splash_screen/cart_screen.dart';

class Home2Screen extends StatefulWidget {
  const Home2Screen({super.key});

  @override
  State<Home2Screen> createState() => _Home2ScreenState();
}

class _Home2ScreenState extends State<Home2Screen> {
  FirebaseAuth auth = FirebaseAuth.instance;

  void logout() async {
    try {
      await auth.signOut();
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => SignInScreen()),
            (value) => false,
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  int isSelectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    List<BestSeller> providerLisOfShoe = Provider.of<Shoe>(context).shoeList;
    String lengthOfCart =
        Provider.of<Shoe>(context, listen: false).cartList.length.toString();
    return Scaffold(
      appBar: customAppBar(
        passLeftWidget: Builder(
          builder: (context) => InkWell(
            onTap: () {
              Scaffold.of(context).openDrawer(); //  open drawer manually
            },
            child: Container(
              decoration: BoxDecoration(
                color: Color(0xff161F28),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Image.asset(
                  'images/menu.png',
                  height: 24,
                  width: 24,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ),
        passMidWidget: Column(
          children: [
            Text(
              'Store Location',
              style: TextStyle(color: Color(0xffFFFFFF), fontSize: 16),
            ),
          ],
        ),
        passRightWidget: [
          Padding(
            padding: EdgeInsets.only(right: 10, top: 10),
            child: InkWell(
              onTap:
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CartScreen()),
                  ),
              child: Container(
                height: 44,
                width: 44, // half of 44
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xff161F28),
                ),
                child: Center(
                  child: Badge(
                    alignment: Alignment.topRight,
                    largeSize: 15,
                    label: Text(lengthOfCart),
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
      drawer: myDrawer(context),
      backgroundColor: Color(0xff1b2631),
      body: Column(
        children: [
          //SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: TextFormField(
              cursorColor: Color(0xffFFFFFF),
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide(color: Color(0xff161F28)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide(color: Color(0xff161F28)),
                ),
                prefixIcon: Icon(Icons.search, color: Color(0xff707B81)),
                hintText: 'Looking for shoes',
                helperStyle: GoogleFonts.outfit(color: Color(0xff707B81)),
              ),
            ),
          ),
          SizedBox(
            height: 60,
            width: double.maxFinite,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: listOfShoe.length,
              itemBuilder: (context, index) {
                final shoe = listOfShoe[index];
                final isSelected = isSelectedIndex == index;
                return Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            isSelectedIndex = index;
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: isSelected ? Colors.blue : Color(0xff161F28),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          height: 50,

                          child: Row(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(left: 6),
                                child: Container(
                                  height: 40,
                                  width: 40,
                                  decoration: BoxDecoration(
                                    color:
                                        isSelected
                                            ? Colors.white
                                            : Color(0xff161f28),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Image.asset(
                                      shoe.image,
                                      height: 14,
                                      width: 25,
                                      color:
                                          isSelected
                                              ? Colors.black
                                              : shoe.shoeColor,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 8),
                              if (isSelected)
                                Padding(
                                  padding: const EdgeInsets.only(
                                    right: 10.0,
                                    top: 10,
                                    bottom: 10,
                                  ),
                                  child: Text(
                                    shoe.name,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(left: 15.0, right: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Popular Shoes',
                  style: TextStyle(fontSize: 18, color: Color(0xffFFFFFF)),
                ),
                InkWell(
                  onTap: () {
                    setState(() {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SeeAll()),
                      );
                    });
                  },
                  child: Text(
                    'See all',
                    style: TextStyle(fontSize: 15, color: Color(0xff5B9EE1)),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          SizedBox(
            height: 175,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: providerLisOfShoe.length,
              itemBuilder: (context, index) {
                final shoe = providerLisOfShoe[index];
                return Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: InkWell(
                    onTap: () {
                      //print('Shoename: ${shoeList[index].shoeImagePath}');
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => BestChoice(
                                shoeName: shoe.shoeName,
                                shoeImagePath: shoe.shoeImagePath,
                                shoePrice: shoe.shoePrice,
                              ),
                        ),
                      );
                    },
                    child: Container(
                      height: 175,
                      width: 160,
                      decoration: BoxDecoration(
                        color: Color(0xff161F28),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SizedBox(height: 7),
                          Image.asset(shoe.shoeImagePath, height: 80),
                          SizedBox(height: 14),
                          Padding(
                            padding: const EdgeInsets.only(left: 10.0),
                            child: Text(
                              'Best Seller',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xff5B9EE1),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 10.0),
                            child: Text(
                              shoe.shoeName,
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                          Spacer(),
                          Padding(
                            padding: const EdgeInsets.only(left: 10.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  shoe.shoePrice.toString(),
                                  style: TextStyle(color: Colors.white),
                                ),
                                Container(
                                  height: 35,
                                  width: 35,
                                  decoration: BoxDecoration(
                                    color: Colors.blue,
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(10),
                                      bottomRight: Radius.circular(10),
                                    ),
                                  ),
                                  child: Center(
                                    child: IconButton(
                                      onPressed: () {
                                        Provider.of<Shoe>(
                                          context,
                                          listen: false,
                                        ).addItemToCart(shoe);
                                      },
                                      icon: Icon(
                                        Icons.add,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 17),
          Padding(
            padding: const EdgeInsets.only(left: 15.0, right: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'New Arrivals',
                  style: TextStyle(fontSize: 18, color: Color(0xffFFFFFF)),
                ),
                InkWell(
                  onTap: () {},
                  child: Text(
                    'See all',
                    style: TextStyle(fontSize: 15, color: Color(0xff5B9EE1)),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 12.0, right: 12),
            child: Container(
              height: 115,
              width: double.maxFinite,
              decoration: BoxDecoration(
                color: Color(0xff161F28),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.only(left: 30.0, top: 10),
                        child: Text(
                          'BEST CHOICE',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xff5B9EE1),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 30.0),
                        child: Text(
                          'Nike Air Jordan',
                          style: TextStyle(
                            fontSize: 22,
                            color: Color(0xffFFFFFF),
                          ),
                        ),
                      ),
                      SizedBox(height: 5),
                      Padding(
                        padding: const EdgeInsets.only(left: 30.0),
                        child: Text(
                          '849.69',
                          style: TextStyle(
                            fontSize: 18,
                            color: Color(0xffFFFFFF),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 70.0),
                    child: Image(
                      height: 80,
                      image: AssetImage('images/nike6.png'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
