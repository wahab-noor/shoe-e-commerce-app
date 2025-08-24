import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoe_ecommerce/component/appbar.dart';
import 'package:shoe_ecommerce/model/dark_theme_provider.dart';
import 'package:shoe_ecommerce/model/switch_provider.dart';

class SettingAndAccount extends StatefulWidget {
  const SettingAndAccount({super.key});

  @override
  State<SettingAndAccount> createState() => _SettingAndAccountState();
}

class _SettingAndAccountState extends State<SettingAndAccount> {

  @override
  Widget build(BuildContext context) {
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
                  'images/back_arrow.png',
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
              'Account & Setting',
              style: TextStyle(color: Color(0xffFFFFFF), fontSize: 16),
            ),
          ],
        ),
        passRightWidget: [],
        bgColor: Color(0xff1A2530),
      ),
      backgroundColor: Color(0xff1A2530),
      body: ListView(
        children: [
          SizedBox(height: 50,),
          Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: Text('Account',style: TextStyle(
                fontSize: 20,
                color: Color(0xffFFFFFF),
                fontWeight: FontWeight.bold
            ),),
          ),
          SizedBox(height: 10,),
          ListTile(
            leading: Image.asset('images/notification_setting.png',height: 24,width: 24,color: Color(0xff707B81),),
            title: Text('Notification Settings',style: TextStyle(
                fontSize: 18,
                color: Color(0xffFFFFFF)
            ),),
            onTap: (){},
            trailing: Image.asset('images/forward_arrow.png',height: 20,width: 20,color: Color(0xff707B81),),
          ),
          ListTile(
            leading: Image.asset('images/shopping.png',height: 24,width: 24,color: Color(0xff707B81),),
            title: Text('Shipping Address',style: TextStyle(
                fontSize: 18,
                color: Color(0xffFFFFFF)
            ),),
            onTap: (){},
            trailing: Image.asset('images/forward_arrow.png',height: 20,width: 20,color: Color(0xff707B81),),
          ),
          ListTile(
            leading: Image.asset('images/payment.png',height: 24,width: 24,color: Color(0xff707B81),),
            title: Text('Payment Info',style: TextStyle(
                fontSize: 18,
                color: Color(0xffFFFFFF)
            ),),
            onTap: (){},
            trailing: Image.asset('images/forward_arrow.png',height: 20,width: 20,color: Color(0xff707B81),),
          ),
          ListTile(
            leading: Image.asset('images/delete_icon.png',height: 24,width: 24,color: Color(0xff707B81),),
            title: Text('Delete Account',style: TextStyle(
                fontSize: 18,
                color: Color(0xffFFFFFF)
            ),),
            onTap: (){},
            trailing: Image.asset('images/forward_arrow.png',height: 20,width: 20,color: Color(0xff707B81),),
          ),
          SizedBox(height: 50,),
        Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: Text('App Settings',style: TextStyle(
              fontSize: 20,
              color: Color(0xffFFFFFF),
              fontWeight: FontWeight.bold
          ),),
        ),
        SizedBox(height: 10,),
        ListTile(
          title: Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Text('Enable Face ID For Log In',style: TextStyle(
                fontSize: 18,
                color: Color(0xffFFFFFF)
            ),),
          ),
          onTap: (){},
          trailing: Consumer<SwitchProvider>(
            builder: (context, switchValue, child){
            return CupertinoSwitch(
                 activeTrackColor: Colors.blue,
                  value: switchValue.check1, onChanged: (value){
                    switchValue.toggleSwitch1();
               });}
          )
        ),
        ListTile(
          title: Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Text('Enable Push Notifications',style: TextStyle(
                fontSize: 18,
                color: Color(0xffFFFFFF)
            ),),
          ),
          onTap: (){},
            trailing: Consumer<SwitchProvider>(
                builder: (context, switchValue, child){
                  return CupertinoSwitch(
                      activeTrackColor: Colors.blue,
                      value: switchValue.check2, onChanged: (value){
                    switchValue.toggleSwitch2();
                  });}
            )
             ),
        ListTile(
          title: Padding(
            padding: const EdgeInsets.only(right: 18.0),
            child: Text('Enable Location Services',style: TextStyle(
                fontSize: 18,
                color: Color(0xffFFFFFF)
            ),),
          ),
          onTap: (){},
            trailing: Consumer<SwitchProvider>(
                builder: (context, switchValue, child){
                  return CupertinoSwitch(
                      activeTrackColor: Colors.blue,
                      value: switchValue.check3, onChanged: (value){
                    switchValue.toggleSwitch3();
                  });}
            )
                ),
          ListTile(
            title: Padding(
              padding: const EdgeInsets.only(right: 20.0),
              child: Text(
                'Dark Mode',
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xffFFFFFF),
                ),
              ),
            ),
            trailing: Consumer<ThemeProvider>(
              builder: (context, themeProvider, child) {
                return CupertinoSwitch(
                  activeTrackColor: Colors.blue,
                  value: themeProvider.isDark,  // connected to themeProvider
                  onChanged: (value) {
                    themeProvider.toggleTheme();
                  },
                );
              },
            ),
          )],
      )
    );
  }
}
