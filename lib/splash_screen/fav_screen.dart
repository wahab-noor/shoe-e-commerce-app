import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoe_ecommerce/Screens/fav_shoe_screen.dart';
import 'package:shoe_ecommerce/component/appbar.dart';
import 'package:shoe_ecommerce/component/fav_item_container.dart';
import 'package:shoe_ecommerce/model/fav_shoe_model.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(
        passLeftWidget: Container(
          height: 44,
          width: 44,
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
        passMidWidget: Column(
          children: [
            Text(
              'Favourite',
              style: TextStyle(color: Color(0xffFFFFFF), fontSize: 20),
            ),
          ],
        ),
        passRightWidget: [

             Padding(
              padding: const EdgeInsets.only(right: 10, top: 10),
              child: Container(
                height: 44,
                width: 44,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xff161F28),
                ),
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: InkWell(
                    onTap:
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => FavShoeScreen(),
                          ),
                        ),
                    child: Image.asset(
                      'images/hurt.png',
                      fit: BoxFit.contain,
                      color: Color(0xffFFFFFF),
                    ),
                  ),
                ),
              ),
            )
        ],
        bgColor: Color(0xff1A2530),
      ),
      backgroundColor: Color(0xff1A2530),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Consumer<FavouriteShoe>(
          builder: (context, value, child) {
            return GridView.builder(
              scrollDirection: Axis.vertical,
              itemCount: value.fullListOfShoe.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                crossAxisCount: 2,
              ),
              itemBuilder: (context, index) {
                final shoe = value.fullListOfShoe[index];
                return FavItemContainer(
                  title: 'Best Seller'.toUpperCase(),
                  shoeName: shoe.shoeName,
                  shoePrice: shoe.shoePrice,
                  iconImage: InkWell(
                    onTap: () {
                      value.toggleFavourite(shoe);
                      value.addOrRemoveShoe(shoe);
                    },
                    child: Image.asset(
                      'images/hurt.png',
                      height: 20,
                      width: 20,
                      color: shoe.isFavourite ? Color(0xffF87265) : Color(0xff707B81),
                    ),
                  ),
                  imagePath: shoe.imagePath,
                );
              },
            );
          },
        ),
      ),
    );
  }
}
