import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shoe_ecommerce/authentication/sign_in.dart';
import 'package:shoe_ecommerce/component/my_button.dart';
import 'package:shoe_ecommerce/model/textfeild_model.dart';
import 'package:shoe_ecommerce/splash_screen/home_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  TextEditingController yourName = TextEditingController();
  TextEditingController emailAddress = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  FirebaseAuth auth = FirebaseAuth.instance;
  bool loading = false;

  // Password visibility toggle
  bool isPasswordVisible = false;

  void registerNow() async {
    setState(() {
      loading = true;
    });
    try {
      await auth.createUserWithEmailAndPassword(
        email: emailAddress.text,
        password: password.text,
      );
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Home2Screen()),
      );
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  void dispose() {
    emailAddress.dispose();
    password.dispose();
    yourName.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff1b2631),
      body: loading
          ? const Center(
        child: CircularProgressIndicator(color: Color(0xffffffff)),
      )
          : SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const SignInScreen())),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15),
                child: Container(
                  height: 44,
                  width: 44,
                  decoration: const BoxDecoration(
                      color: Color(0xff161F28), shape: BoxShape.circle),
                  child: const Center(
                    child: Icon(Icons.arrow_back_ios,
                        color: Colors.white, size: 12),
                  ),
                ),
              ),
            ),
            Center(
              child: Text(
                'Create Account',
                style: GoogleFonts.outfit(
                  fontSize: 36,
                  color: const Color(0xffFFFFFF),
                ),
              ),
            ),
            const SizedBox(height: 5),
            const Center(
              child: Text(
                'Let’s Create Account Together',
                style: TextStyle(
                  fontSize: 20,
                  color: Color(0xff707B81),
                ),
              ),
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
                style: const TextStyle(color: Colors.white),
                controller: yourName,
                cursorColor: const Color(0xffFFFFFF),
                cursorHeight: 25,
                decoration: fieldDecoration('Your Name', const Text('')),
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
                style: const TextStyle(color: Colors.white),
                controller: emailAddress,
                cursorColor: const Color(0xffFFFFFF),
                cursorHeight: 25,
                decoration: fieldDecoration('Email Address', const Text('')),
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
                style: const TextStyle(color: Colors.white),
                controller: password,
                obscureText: !isPasswordVisible, // 👈 dynamic toggle
                cursorColor: const Color(0xffFFFFFF),
                cursorHeight: 25,
                decoration: fieldDecoration(
                  'Password',
                  IconButton(
                    icon: Icon(
                      isPasswordVisible
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: const Color(0xffFFFFFF),
                    ),
                    onPressed: () {
                      setState(() {
                        isPasswordVisible = !isPasswordVisible;
                      });
                    },
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            myButton(
              buttonName: 'Sign In',
              buttonWidth: double.maxFinite,
              onTap: () {
                registerNow();
              },
            ),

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
                      builder: (context) => const SignInScreen(),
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
                const SizedBox(height: 50),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
