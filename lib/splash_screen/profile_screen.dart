import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shoe_ecommerce/component/appbar.dart';
import 'package:shoe_ecommerce/component/profile_textfield.dart';
import 'package:image_picker/image_picker.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  File? _imageFile;
  final ImagePicker _picker = ImagePicker();

  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

Future<void> _pickImage() async {
  final pickedFile = await _picker.pickImage(source: ImageSource.gallery);

  if(pickedFile != null){
    setState(() {
      _imageFile = File(pickedFile.path);
    });
  }
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  customAppBar(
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
              'Profile',
              style: TextStyle(color: Color(0xffFFFFFF), fontSize: 20,),
            ),
          ],
        ),
        passRightWidget: [
          Padding(
            padding: const EdgeInsets.only(right: 10, top: 10),
            child: Padding(
              padding: EdgeInsets.all(10), // space inside the circle
              child: InkWell(
                onTap: () {},
                child: Image.asset(
                  height: 20,
                  width: 20,
                  'images/edit.png',
                  fit: BoxFit.contain,
                  color: Color(0xff5B9EE1),// scales image without distortion
                ),
              ),
            ),
          ),
        ],
        bgColor: Color(0xff1A2530),
      ),
        backgroundColor: const Color(0xff1A2530),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30,),
              Center(
                child: Stack(
                  children: [
                    Container(
                      padding: EdgeInsets.all(12),
                      child: CircleAvatar(
                        radius: 50,
                        backgroundColor: Color(0xffC6D2FF),
                        backgroundImage: _imageFile != null ? FileImage(_imageFile!) : null,
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 48,
                      child: InkWell(
                        onTap: (){
                          _pickImage();
                        },
                        child: Container(
                          height: 28,
                          width: 28,
                          decoration: BoxDecoration(
                            color: Color(0xff5B9EE1),
                            shape: BoxShape.circle
                          ),
                          child: Center(
                            child: Image.asset('images/camera.png',height: 18,width: 18,color: Color(0xffffffff),),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 15,),
              Center(
                child: Text('Abdul Wahab Noor',style: TextStyle(
                  fontSize: 25,
                  color: Color(0xffFFFFFF)
                ),),
              ),
              SizedBox(height: 30,),
              Padding(
                padding: const EdgeInsets.only(left: 16.0),
                child: Text('Full Name',style: TextStyle(
                  color: Color(0xffFFFFFF),
                  fontSize: 20
                ),),
              ),
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: ProfileTextfield(
                  obsecureText: false,
                    hintText: 'Email Address',
                    controller: fullNameController),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 16.0),
                child: Text('Email Address',style: TextStyle(
                    color: Color(0xffFFFFFF),
                    fontSize: 20
                ),),
              ),
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: ProfileTextfield(
                  obsecureText: false,
                    hintText: 'Email Address',
                    controller: emailController),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 16.0),
                child: Text('Password',style: TextStyle(
                    color: Color(0xffFFFFFF),
                    fontSize: 20
                ),),
              ),
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: ProfileTextfield(
                  obsecureText: true,
                    hintText: 'Password',
                    controller: passwordController),
              ),
            ],
          ),
        ),
    );
  }
}
