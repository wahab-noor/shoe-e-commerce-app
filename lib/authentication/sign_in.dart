import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shoe_ecommerce/authentication/recovery_pass.dart';
import 'package:shoe_ecommerce/authentication/sign_up.dart';
import 'package:shoe_ecommerce/model/textfeild_model.dart';
import 'package:shoe_ecommerce/splash_screen/home_screen.dart';
import 'package:shoe_ecommerce/splash_screen/onboarding_screens.dart';
import 'package:google_fonts/google_fonts.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  FirebaseAuth auth = FirebaseAuth.instance;
  bool loading = false;

  // 👇 Password visibility variable
  bool isPasswordVisible = false;

  void loginNow() async {
    setState(() {
      loading = true;
    });

    try {
      await auth.signInWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => const Home2Screen(),
        ),
            (route) => false,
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

  void continueWithGoogle() async {
    String webClientId = '847077248487-r336halhs0gjmknvusl53dlffrp16ssp.apps.googleusercontent.com';
    try {
      GoogleSignIn signIn = GoogleSignIn.instance;
      await signIn.initialize(serverClientId: webClientId);
      GoogleSignInAccount account = await signIn.authenticate();
      GoogleSignInAuthentication googleAuth = account.authentication;
      final credential = GoogleAuthProvider.credential(idToken: googleAuth.idToken);

      setState(() {
        loading = true;
      });

      await auth.signInWithCredential(credential);
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => SignInScreen()),
            (value) => false,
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
    emailController.dispose();
    passwordController.dispose();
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
          : SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15),
                child: InkWell(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const OnboardingScreens(),
                    ),
                  ),
                  child: Container(
                    height: 44,
                    width: 44,
                    decoration: const BoxDecoration(
                      color: Color(0xff161F28),
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Icon(Icons.arrow_back_ios, color: Colors.white, size: 12),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Title
              Center(
                child: Text(
                  'Hello Again!',
                  style: GoogleFonts.outfit(
                    fontSize: 36,
                    color: const Color(0xffFFFFFF),
                  ),
                ),
              ),
              const SizedBox(height: 5),
              const Center(
                child: Text(
                  'Welcome Back You’ve Been Missed!',
                  style: TextStyle(
                    color: Color(0xff707B81),
                    fontSize: 20,
                  ),
                ),
              ),
              const SizedBox(height: 50),

              // Form
              Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Email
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
                        controller: emailController,
                        style: const TextStyle(color: Color(0xffFFFFFF)),
                        cursorColor: Color(0xffFFFFFF),
                        decoration: fieldDecoration(
                          'Email Address',
                          const Text(''),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please Enter Email';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(height: 15),

                    // Password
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
                        controller: passwordController,
                        style: const TextStyle(color: Color(0xffFFFFFF)),
                        obscureText: !isPasswordVisible, // 👈 Dynamic toggle
                        cursorColor: const Color(0xffFFFFFF),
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
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please Enter Password';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
              ),

              // Recovery Password
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 15.0),
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const RecoveryPass()),
                        );
                      },
                      child: const Text(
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

              // Sign In Button
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: InkWell(
                  onTap: () {
                    if (formKey.currentState!.validate()) {
                      loginNow();
                    }
                  },
                  child: Container(
                    height: 55,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: const Color(0xff5B9EE1),
                    ),
                    child: Center(
                      child: Text(
                        'Sign in',
                        style: GoogleFonts.outfit(
                          fontSize: 22,
                          color: const Color(0xffFFFFFF),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // Google Sign In Button
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: InkWell(
                  onTap: () {
                    continueWithGoogle();
                  },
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
              ),

              const SizedBox(height: 10),

              // Sign Up link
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
                        builder: (context) => const SignUpScreen(),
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
