import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shoe_ecommerce/component/my_button.dart';
import 'package:shoe_ecommerce/model/textfeild_model.dart';
import 'package:shoe_ecommerce/splash_screen/home_screen.dart';

class RecoveryPass extends StatefulWidget {
  const RecoveryPass({super.key});

  @override
  State<RecoveryPass> createState() => _RecoveryPassState();
}

class _RecoveryPassState extends State<RecoveryPass> {
  TextEditingController email = TextEditingController();
  FirebaseAuth auth = FirebaseAuth.instance;
  bool loading = false;

  void recoveryPassword() async {
    setState(() {
      loading = true;
    });
    try {
      await auth.sendPasswordResetEmail(email: email.text);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please check your email'),
          backgroundColor: Colors.blue,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      setState(() {
        loading = false;
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1b2631),
      body: loading ? Center(
        child: CircularProgressIndicator(color: Color(0xffffffff),),) :
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal:15.0,vertical: 15),
              child: InkWell(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => Home2Screen())),
                child: Container(
                  height: 44,
                  width: 44,
                  decoration: BoxDecoration(
                    color: Color(0xff161F28),
                    shape: BoxShape.circle
                  ),
                  child: Center(
                    child: Icon(Icons.arrow_back_ios,color: Colors.white,size: 12,),
                  ),
                ),
              ),
            ),
            Center(
              child: Text('Recovery Password',style: GoogleFonts.outfit(fontSize: 36,
                  color: Color(0xffFFFFFF)
                  //fontWeight: FontWeight.bold,
              ),
              ),
            ),
          SizedBox(height: 5,),
            Center(
              child: Text('Please Enter Your Email Address To\n        Recieve a Verification Code',style: TextStyle(
                fontSize: 20,
                color: Color(0xff707B81)
              ),),
            ),
          const SizedBox(height: 50),
          const Padding(
            padding: EdgeInsets.only(left: 20.0),
            child: Text(
              'Email Address',
              style: TextStyle(
                fontSize: 20,
                color: Color(0xffFFFFFF),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: TextFormField(
              controller: email,
              cursorColor: const Color(0xffFFFFFF),
              cursorHeight: 25,
              decoration: fieldDecoration(
                'Email Address',
                const Text(''),
              ),
            ),
          ),
           SizedBox(height: 25,),
          myButton(
              buttonName: 'Continue',
              buttonWidth: double.maxFinite,
              onTap: () {
                recoveryPassword();
              }
          )
        ],
      ),
    );
  }
}
