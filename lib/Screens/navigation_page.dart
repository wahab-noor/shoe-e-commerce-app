import 'package:flutter/material.dart';
import 'package:shoe_ecommerce/component/navigation.dart';
import 'package:shoe_ecommerce/splash_screen/cart_screen.dart';
import 'package:shoe_ecommerce/splash_screen/fav_screen.dart';
import 'package:shoe_ecommerce/splash_screen/home_screen.dart';
import 'package:shoe_ecommerce/splash_screen/notify_screen.dart';
import 'package:shoe_ecommerce/splash_screen/profile_screen.dart';

class NavigationPage extends StatefulWidget {
  const NavigationPage({super.key});

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  int index = 0;

  final listOfScreens = [
    Home2Screen(),
    FavouriteScreen(),
    CartScreen(),
    NotificationScreen(),
    ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: Color(0xff1b2631),
          body: listOfScreens[index],
          bottomNavigationBar: Stack(
            children: [
              ConcaveContainer(
                height: 116,
                color: Color(0xff161F28),
              ),
              Positioned(
                bottom: 20,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 35),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      InkWell(
                          onTap: () =>  setState(() => index = 0),
                          child: Image.asset('images/home.png', height: 30,width: 30,
                              color: index == 0 ? Color(0xff5B9EE1) : Color(0xff707B81),
                          )),
                      const SizedBox(width: 60,),
                      InkWell(
                        onTap: () =>  setState(() => index = 1),
                          child: Image.asset('images/hurt.png',height: 30,width: 30,
                            color: index == 1 ? Color(0xff5B9EE1) : Color(0xff707B81),
                          )),
                      const SizedBox(width: 170,),
                      InkWell(
                          onTap: () =>  setState(() => index = 3),
                          child: Image.asset('images/notification.png',height: 30,width: 30,
                            color: index == 3 ? Color(0xff5B9EE1) : Color(0xff707B81),
                          )),
                      const SizedBox(width: 60,),
                      InkWell(
                          onTap: () =>  setState(() => index = 4),
                          child: Image.asset('images/user.png',height: 30,width: 30,
                            color: index == 4 ? Color(0xff5B9EE1) : Color(0xff707B81),
                          )),
                    ],
                  ),
                ),
              ),
             Positioned(
               top: 0,
               left: 222,
               child: Container(
                 height: 56,
                 width: 56,
                 decoration: BoxDecoration(
                   color: Color(0xff5b9ee1),
                   shape: BoxShape.circle
                 ),
                 child: Center(
                   child:  InkWell(
                       onTap: () =>  setState(() => index = 2),
                       child: Image.asset('images/cart.png',height: 30,
                         color: index == 2 ? Color(0xffFFFFFF) : Color(0xffFFFFFF),
                       )
                   ),
                 ),
               ),
             )
            ],
          )
        ),
      ],
    );
  }
}

