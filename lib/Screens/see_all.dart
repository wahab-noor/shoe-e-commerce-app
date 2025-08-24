import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoe_ecommerce/component/appbar.dart';
import 'package:shoe_ecommerce/model/best_seller.dart';

class SeeAll extends StatefulWidget {
  const SeeAll({super.key});

  @override
  State<SeeAll> createState() => _SeeAllState();
}

class _SeeAllState extends State<SeeAll> {
  @override
  Widget build(BuildContext context) {
    List<BestSeller> providerListOfShoe = Provider.of<Shoe>(context).shoeList;
    return Scaffold(
      backgroundColor: Color(0xff1b2631),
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
                'images/back_arrow.png',
                height: 24,
                width: 24,
                fit: BoxFit.contain,
              ),
            ),
          ),
          passMidWidget:  Column(
            children: [
              Text(
                'Best Sellers',
                style: TextStyle(color: Color(0xffFFFFFF), fontSize: 16),
              ),
            ],
          ),
          passRightWidget: [
            Padding(
            padding: EdgeInsets.only(right: 10, top: 10),
            child: Image.asset(
              'images/filter.png',
              height: 24,
              width: 24,
              fit: BoxFit.contain,
            ),
          ),
            Padding(
              padding: EdgeInsets.only(right: 10,top: 10),child: Image(
              image: AssetImage('images/search.png'),
              height: 24,
              width: 24,),)
          ],
        bgColor: Color(0xff1A2530)
      ),
      body: Column(
        children: [
          SizedBox(height: 10),
          Expanded(
            child: GridView.builder(
              itemCount: providerListOfShoe.length,
              scrollDirection: Axis.vertical,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                mainAxisSpacing: 10,
                crossAxisCount: 2,
              ),
              itemBuilder: (context, index) {
                final shoes = providerListOfShoe[index];
                return Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Container(
                    height: 70,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      color: Color(0xff161F28),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: 15),
                        Image(
                          image: AssetImage(shoes.shoeImagePath),
                          height: 60,
                        ),
                        SizedBox(height: 20),
                        Padding(
                          padding: EdgeInsets.only(left: 20),
                          child: Text(
                            'BEST SELLER',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xff5B9EE1),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 20),
                          child: Text(
                            shoes.shoeName,
                            style: TextStyle(
                              color: Color(0xffFFFFFF),
                              fontSize: 20,
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 20),
                          child: Text(
                            'Mens Shoes',
                            style: TextStyle(
                              color: Color(0xff707B81),
                              fontSize: 12,
                            ),
                          ),
                        ),
                        SizedBox(height: 15),
                        Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(left: 20),
                              child: Text(
                                shoes.shoePrice.toString(),
                                style: TextStyle(color: Color(0xffFFFFFF)),
                              ),
                            ),
                            SizedBox(width: 80),
                            CircleAvatar(
                              radius: 8,
                              backgroundColor: Color(0xff656B7E),
                            ),
                            SizedBox(width: 8),
                            CircleAvatar(
                              radius: 8,
                              backgroundColor: Color(0xff92CAFF),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
