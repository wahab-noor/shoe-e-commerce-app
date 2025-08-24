import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shoe_ecommerce/authentication/recovery_pass.dart';
import 'package:shoe_ecommerce/authentication/sign_up.dart';
import 'package:shoe_ecommerce/model/textfeild_model.dart';
import 'package:shoe_ecommerce/splash_screen/onboarding_screens.dart';
import 'package:google_fonts/google_fonts.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  // login function / method
  Future<void> loginWithEmailPassword(String email, password) async {
    await _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff1b2631),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15),
                child: InkWell(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const OnboardingScreens(),
                    ),
                  ),
                  child: InkWell(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => OnboardingScreens())),
                    child: Container(
                      height: 44,
                      width: 44,
                      decoration: BoxDecoration(
                        color: Color(0xff161F28),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Icon(Icons.arrow_back_ios,color: Colors.white,size: 12,),
                      ),
                    ),
                  )
                ),
              ),
              const SizedBox(height: 30),
              Center(
                child: Text(
                  'Hello Again!',
                  style: GoogleFonts.outfit(
                    //fontWeight: FontWeight.bold,
                    fontSize: 36,
                    color: const Color(0xffFFFFFF),
                  ),
                ),
              ),
              const SizedBox(height: 5),
              Center(
                child: Text(
                  'Welcome Back You’ve Been Missed!',
                  style: const TextStyle(
                    color: Color(0xff707B81),
                    fontSize: 20,
                  ),
                ),
              ),
              const SizedBox(height: 50),
              Form(
                key: _formKey,
                  child:Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                          cursorErrorColor: Color(0xffFFFFFF),
                          style: TextStyle(
                            color: Color(0xffFFFFFF)
                          ),
                          controller: emailController,
                          cursorColor: const Color(0xffFFFFFF),
                          cursorHeight: 25,
                          decoration: fieldDecoration(
                            'Email Address',
                            const Text(''),
                          ),
                          validator: (value){
                            if (value!.isEmpty){
                              return 'Please Enter Email';
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(height: 15),
                      const Padding(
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
                          cursorErrorColor: Color(0xffFFFFFF),
                          style: TextStyle(
                            color: Color(0xffFFFFFF)
                          ),
                          controller: passwordController,
                          cursorColor: const Color(0xffFFFFFF),
                          cursorHeight: 25,
                          decoration: fieldDecoration(
                            'Password',
                            const Icon(Icons.visibility_off_outlined, color: Color(0xffFFFFFF)),
                          ),
                          validator: (value){
                            if (value!.isEmpty){
                              return 'Please Enter Password';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  )

              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: EdgeInsets.only(right: 15.0),
                    child: InkWell(
                      onTap: (){
                        setState(() {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => RecoveryPass()));
                        });
                      },
                      child: Text(
                        'Recovery Password',
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xff707B81),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: InkWell(
                  onTap: (){
                    if(_formKey.currentState!.validate()){
                      _auth.createUserWithEmailAndPassword(
                          email: emailController.text.toString(),
                          password: passwordController.text.toString());
                    }
                  },
                  child: InkWell(
                    onTap: () => loginWithEmailPassword(emailController.text.trim(), passwordController.text.trim()),
                    child: Container(
                      height: 55,
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: Color(0xff5B9EE1),
                      ),
                      child: Center(child: Text('Sign in',style: GoogleFonts.outfit(fontSize: 22,color: Color(0xffFFFFFF)),)),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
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
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Don’t have an account?',
                    style: TextStyle(color: Color(0xff707B81), fontSize: 12),
                  ),
                  const SizedBox(width: 5),
                  InkWell(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignUpPage(),
                      ),
                    ),
                    child: Text(
                      'Sign Up for Free',
                      style: GoogleFonts.outfit(
                        color: const Color(0xffFFFFFF),
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
