import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shoe_ecommerce/authentication/sign_up.dart';
import 'package:shoe_ecommerce/component/custom_button.dart';
import 'package:shoe_ecommerce/splash_screen/splash_model.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreens extends StatefulWidget {
  const OnboardingScreens({super.key});

  @override
  State<OnboardingScreens> createState() => _OnboardingScreensState();
}

class _OnboardingScreensState extends State<OnboardingScreens> {
  int currentPage = 0;
  final _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // 👇 Function to mark onboarding as completed
  Future<void> _completeOnboarding() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('hasSeenOnboarding', true);
  }

  @override
  Widget build(BuildContext context) {
    final buttonName = currentPage < 2 ? 'Next' : 'Get Started';

    return Scaffold(
      backgroundColor: const Color(0xff1b2631),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: const [
              Image(
                height: 200,
                image: AssetImage('images/rainbow.png'),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() => currentPage = index);
              },
              children: const [
                ShoeContainer(
                  imagePath: 'images/shoe1.png',
                  title: 'Start Journey\nWith Nike',
                  subTitle: 'Smart, Gorgeous & Fashionable\nCollection',
                ),
                Stack(
                  children: [
                    ShoeContainer(
                      imagePath: 'images/shoe2.png',
                      title: 'Follow Latest\nStyle Shoes',
                      subTitle: 'There Are Many Beautiful And\nAttractive Plants To Your Room',
                    ),
                    Positioned(
                      top: 90,
                      left: 280,
                      child: Image(
                        height: 125,
                        image: AssetImage('images/shoe22.png'),
                      ),
                    ),
                  ],
                ),
                ShoeContainer(
                  imagePath: 'images/shoe3.png',
                  title: 'Summer Shoes\nNike 2022',
                  subTitle: 'Amet Minim Lit Nodeseru Saku\nNandu sit Alique Dolor',
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40.0),
            child: Row(
              children: [
                SmoothPageIndicator(
                  controller: _pageController,
                  count: 3,
                  effect: const ExpandingDotsEffect(
                    spacing: 8.0,
                    radius: 4.0,
                    dotWidth: 12.0,
                    dotHeight: 8.0,
                    strokeWidth: 1.5,
                    dotColor: Colors.grey,
                    activeDotColor: Colors.blue,
                  ),
                ),
                const Spacer(),
                InkWell(
                  onTap: () async {
                    if (currentPage < 2) {
                      // Go to next page
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 600),
                        curve: Curves.easeInOut,
                      );
                    } else {
                      // ✅ Mark onboarding as complete
                      await _completeOnboarding();

                      // ✅ Navigate to Auth Screen
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignUpScreen(),
                        ),
                      );
                    }
                  },
                  child: customButton(
                    buttonName: buttonName,
                  ),
                ),
                const SizedBox(height: 75),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
