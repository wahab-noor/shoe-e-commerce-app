import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoe_ecommerce/component/appbar.dart';
import 'package:shoe_ecommerce/model/fav_shoe_model.dart';

class FavShoeScreen extends StatefulWidget {

  const FavShoeScreen({super.key});

  @override
  State<FavShoeScreen> createState() => _FavShoeScreenState();
}

class _FavShoeScreenState extends State<FavShoeScreen> {
  @override
  Widget build(BuildContext context) {
    final favProvider = Provider.of<FavouriteShoe>(context);
    return Scaffold(
      appBar: customAppBar(
        passLeftWidget: Container(
          height: 44,
          width: 44, // half of 44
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
              'Favourite Cart Shoe',
              style: TextStyle(color: Color(0xffFFFFFF), fontSize: 20,),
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
                padding: EdgeInsets.all(10), // space inside the circle
                child: InkWell(
                  onTap: () {},
                  child: Image.asset(
                    'images/hurt.png',
                    fit: BoxFit.contain,
                    color: Color(0xffFFFFFF),// scales image without distortion
                  ),
                ),
              ),
            ),
          ),
        ],

        bgColor: Color(0xff1A2530),
      ),
        backgroundColor: Color(0xff1A2530),
      body: Expanded(
        child: Consumer<FavouriteShoe>(
          builder: (context, favShoeProvider, child) {
            if (favShoeProvider.listOfFavShoe.isEmpty) {
              return Center(
                child: Text(
                  'No favourite shoes yet!',
                  style: TextStyle(color: Colors.white),
                ),
              );
            }
            return ListView.builder(
              itemCount: favShoeProvider.listOfFavShoe.length,
              itemBuilder: (context, index) {
                final shoe = favShoeProvider.listOfFavShoe[index];
                return Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Card(
                    color: Color(0xff364153),
                    child: ListTile(
                      onTap: (){
                        favProvider.toggleFavourite(shoe);
                        favProvider.addOrRemoveShoe(shoe);
                      },
                      leading: Image.asset(shoe.imagePath),
                      subtitle: Text('Best Seller',style: TextStyle(
                        color: Color(0xff5B9EE1),
                        fontSize: 16,

                      ),
                      ),
                      title: Text(shoe.shoeName,style: TextStyle(color: Color(0xffFFFFFF)),),
                      trailing: Column(
                        children: [
                          Image.asset('images/hurt.png',height: 20,width: 20,
                            color: shoe.isFavourite? Color(0xffF87265): Color(0xff707B81),
                          ),
                          SizedBox(height: 10),
                          Text('\$${shoe.shoePrice.toString()}',style: TextStyle(color: Colors.white),)
                        ],
                      ),
                    )
                  ),
                );
              },
            );
          },
        ),
      ),

    );
  }
}
