import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shoe_ecommerce/authentication/sign_in.dart';
import 'package:shoe_ecommerce/component/my_button.dart';
import 'package:shoe_ecommerce/model/textfeild_model.dart';

class SignUpPage extends StatefulWidget {
  //final VoidCallback showSignInPage;
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1b2631),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen())),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15),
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
              child: Text('Create Account',style: GoogleFonts.outfit(fontSize: 36,
                  color: Color(0xffFFFFFF)
                //fontWeight: FontWeight.bold,
              ),
              ),
            ),
            SizedBox(height: 5),
            Center(
              child: Text('Let’s Create Account Together',style: TextStyle(
                  fontSize: 20,
                  color: Color(0xff707B81)
              ),),
            ),
            const SizedBox(height: 30),
            const Padding(
              padding: EdgeInsets.only(left: 20.0),
              child: Text(
                'Your Name',
                style: TextStyle(
                  fontSize: 20,
                  color: Color(0xffFFFFFF),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: TextFormField(
                cursorColor: const Color(0xffFFFFFF),
                cursorHeight: 25,
                decoration: fieldDecoration(
                  'Your Name',
                  const Text(''),
                ),
              ),
            ),
            const SizedBox(height: 15),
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
                cursorColor: const Color(0xffFFFFFF),
                cursorHeight: 25,
                decoration: fieldDecoration(
                  'Email Address',
                  const Text(''),
                ),
              ),
            ),
            SizedBox(height: 15,),
            Padding(
              padding: EdgeInsets.only(left: 20.0),
              child: Text(
                'Password',
                style: TextStyle(
                  fontSize: 20,
                  color: Color(0xffFFFFFF),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: TextFormField(
                cursorColor: const Color(0xffFFFFFF),
                cursorHeight: 25,
                decoration: fieldDecoration(
                  'Password',
                  const Icon(Icons.visibility_off_outlined, color: Color(0xffFFFFFF)),
                ),
              ),
            ),
            SizedBox(height: 10,),
            myButton(buttonName: 'Sign In', buttonWidth: double.maxFinite),
        
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                height: 55,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: const Color(0xff161F28),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('images/google.png', height: 24),
                    const SizedBox(width: 8),
                    Text(
                      'Sign in with Google',
                      style: GoogleFonts.outfit(
                        fontSize: 22,
                        color: const Color(0xffFFFFFF),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Already Have An Account?',
                  style: TextStyle(color: Color(0xff707B81), fontSize: 12),
                ),
                const SizedBox(width: 5),
                InkWell(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const HomeScreen(),
                    ),
                  ),
                  child: Text(
                    'SignIn',
                    style: GoogleFonts.outfit(
                      color: const Color(0xffFFFFFF),
                      fontSize: 12,
                    ),
                  ),
                ),
                SizedBox(height: 50,)
              ],
            ),
          ],
        ),
      ),
    );
  }
}
