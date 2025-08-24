import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xff1b2631),
        body: Center(
          child: Text('Notification Screen',style: TextStyle(color: Color(0xffFFFFFF)),),
        ),
    );
  }
}
