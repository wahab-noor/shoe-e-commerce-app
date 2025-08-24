import 'package:flutter/material.dart';
import 'package:shoe_ecommerce/Screens/setting_and_account.dart';
import 'package:shoe_ecommerce/splash_screen/cart_screen.dart';
import 'package:shoe_ecommerce/splash_screen/fav_screen.dart';
import 'package:shoe_ecommerce/splash_screen/profile_screen.dart';

Widget myDrawer(BuildContext context) {
  return Drawer(
    child: Container(
      color: Color(0xff1A242F),
      child: ListView(
          children: [
          SizedBox(height: 70,),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left:15.0),
                child: CircleAvatar(
                  radius: 40,
                  backgroundColor: Color(0xff2D3B48),
                ),
              ),
            ],
          ),
         SizedBox(height: 15,),
         Padding(
           padding: const EdgeInsets.only(left: 15.0),
           child: Text('Abdul Wahab Noor',style: TextStyle(fontSize: 20,color: Color(0xffFFFFFF),fontWeight: FontWeight.bold),),
         ),
          SizedBox(height: 25,),
         ListTile(
           leading: Image.asset('images/user.png',height: 24,width: 24,color: Color(0xff707B81),),
           title: Text('Profile',style: TextStyle(fontSize: 18,color: Color(0xffFFFFFF)),),
           onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileScreen()));},
         ),
          ListTile(
            leading: Image.asset('images/home.png',height: 24,width: 24,color: Color(0xff707B81),),
            title: Text('Home Page',style: TextStyle(fontSize: 18,color: Color(0xffFFFFFF)),),
            onTap: (){},
          ),
          ListTile(
            leading: Image.asset('images/cart.png',height: 24,width: 24,color: Color(0xff707B81),),
            title: Text('My Cart',style: TextStyle(fontSize: 18,color: Color(0xffFFFFFF)),),
            onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context) => CartScreen()));},
          ),
          ListTile(
            leading: Image.asset('images/hurt.png',height: 24,width: 24,color: Color(0xff707B81),),
            title: Text('Favourite',style: TextStyle(fontSize: 18,color: Color(0xffFFFFFF)),),
            onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context) => FavouriteScreen()));},
          ),
          ListTile(
            leading: Image.asset('images/order.png',height: 24,width: 24,color: Color(0xff707B81),),
            title: Text('Orders',style: TextStyle(fontSize: 18,color: Color(0xffFFFFFF)),),
            onTap: (){},
          ),
          ListTile(
            leading: Image.asset('images/notification.png',height: 24,width: 24,color: Color(0xff707B81),),
            title: Text('Notification',style: TextStyle(fontSize: 18,color: Color(0xffFFFFFF)),),
            onTap: (){},
          ),
          ListTile(
            leading: Image.asset('images/setting.png',height: 24,width: 24,color: Color(0xff707B81),),
            title: Text('Settings',style: TextStyle(fontSize: 18,color: Color(0xffFFFFFF)),),
            onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context) => SettingAndAccount()));},
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Divider(color: Color(0xff2D3B48),),
          ),
          ListTile(
            leading: Image.asset('images/sign_out.png',height: 24,width: 24,color: Color(0xff707B81),),
            title: Text('Sign Out',style: TextStyle(fontSize: 18,color: Color(0xffFFFFFF)),),
            onTap: (){},
          ),
      ])));
}