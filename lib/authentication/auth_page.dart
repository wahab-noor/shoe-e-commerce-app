/*import 'package:flutter/cupertino.dart';
import 'package:shoe_ecommerce/authentication/sign_in.dart';
import 'package:shoe_ecommerce/authentication/sign_up.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool showSignInPage = true ;
  void togglePages() {
    setState(() {
      showSignInPage = !showSignInPage;
    });
  }
  @override
  Widget build(BuildContext context) {
    if(showSignInPage) {
      return HomeScreen(showSignUpPage: togglePages);
    } else {
      return SignUpPage(showSignInPage: togglePages);
    }
  }
}

 */
