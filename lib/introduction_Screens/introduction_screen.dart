import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';

import '../home/home_screen.dart';

class IntroductionScreens extends StatefulWidget {
  static const String routeName = 'introduction';

  @override
  _IntroductionScreenStates createState() => _IntroductionScreenStates();
}

class _IntroductionScreenStates extends State<IntroductionScreens> {
  void _onIntroEnd(context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    var pageDecoration = PageDecoration(
      titlePadding: EdgeInsets.symmetric(vertical: 10),
      bodyTextStyle: TextStyle(fontSize: 18, color: Color(0xFFE2BE7F)),
      pageColor: Color(0xFF121212), // خلفية داكنة
      imagePadding: EdgeInsets.zero,
      contentMargin: EdgeInsets.symmetric(horizontal: 18),

    );

    return IntroductionScreen(
      globalBackgroundColor: const Color(0xFF121212),
      pages: [
        PageViewModel(
          titleWidget: Padding(
            padding: const EdgeInsets.only(top: 20.0, bottom: 40.0),
            child: Image.asset(
              'assets/images/upper_logo.png',
              width: 150,
              fit: BoxFit.contain,
            ),
          ),
          bodyWidget: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/intro_logo_1.png',
                width: 300,
                fit: BoxFit.contain,
              ),
              SizedBox(height: 50),
              Text(
                "Welcome To Islmi App",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  color: Color(0xFFE2BE7F),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 60),

            ],
          ),
          decoration: pageDecoration,
        ),
        PageViewModel(
          titleWidget: Padding(
            padding: const EdgeInsets.only(top: 20.0, bottom: 30.0),
            child: Image.asset(
              'assets/images/upper_logo.png', // اللوجو
              width: 150,
              fit: BoxFit.contain,
            ),
          ),
          bodyWidget: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/intro_logo_2.png',
                // صورة القرآن أو أي صورة رئيسية
                width: 300,
                fit: BoxFit.contain,
              ),
              SizedBox(height: 5),
              Text(
                "Welcome To Islami",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  color: Color(0xFFE2BE7F),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              Text(
                "We Are Very Excited To Have You In Our Community",
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFFE2BE7F),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          decoration: pageDecoration,
        ),
        PageViewModel(
          titleWidget: Padding(
            padding: const EdgeInsets.only(top: 20.0, bottom: 30.0),
            child: Image.asset(
              'assets/images/upper_logo.png', // اللوجو
              width: 150,
              fit: BoxFit.contain,
            ),
          ),
          bodyWidget: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/intro_logo_3.png',
                // صورة القرآن أو أي صورة رئيسية
                width: 300,
                fit: BoxFit.contain,
              ),
              SizedBox(height: 5),
              Text(
                "Reading the Quran",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  color: Color(0xFFE2BE7F),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              Text(
                "Read, and your Lord is the Most Generous",
                style: TextStyle(

                  fontSize: 14,
                  color: Color(0xFFE2BE7F),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          decoration: pageDecoration,
        ),
        PageViewModel(
          titleWidget: Padding(
            padding: const EdgeInsets.only(top: 20.0, bottom: 30.0),
            child: Image.asset(
              'assets/images/upper_logo.png', // اللوجو
              width: 150,
              fit: BoxFit.contain,
            ),
          ),
          bodyWidget: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/intro_logo_4.png',
                // صورة القرآن أو أي صورة رئيسية
                width: 300,
                fit: BoxFit.contain,
              ),
              SizedBox(height: 5),
              Text(
                "Bearish",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  color: Color(0xFFE2BE7F),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              Text(
                "Praise the name of your Lord, the Most High",
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFFE2BE7F),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          decoration: pageDecoration,
        ),
        PageViewModel(
          titleWidget: Padding(
            padding: const EdgeInsets.only(top: 20.0, bottom: 30.0),
            child: Image.asset(
              'assets/images/upper_logo.png', // اللوجو
              width: 150,
              fit: BoxFit.contain,
            ),
          ),
          bodyWidget: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Image.asset(
                'assets/images/intro_logo_5.png',
                // صورة القرآن أو أي صورة رئيسية
                width: 300,
                fit: BoxFit.contain,
              ),
              SizedBox(height: 5),
              Text(
                "Holy Quran Radio",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  color: Color(0xFFE2BE7F),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10),
              Text(
                "You can listen to the Holy Quran Radio through the application for free and easily",
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFFE2BE7F),

                ),
                textAlign: TextAlign.center,

              ),

            ],
          ),
          decoration: pageDecoration,
        ),
      ],

      onDone: () => _onIntroEnd(context),
      onSkip: () => _onIntroEnd(context),
      showSkipButton: true,
      skip: const Text('Skip', style: TextStyle(color: Color(0xFFE2BE7F))),
      nextFlex: 0,
      skipOrBackFlex: 0,
      next: const Icon(Icons.arrow_forward, color: Color(0xFFE2BE7F)),
      done: const Text('Next',
          style: TextStyle(
              fontWeight: FontWeight.bold, color: Color(0xFFE2BE7F))),
      controlsMargin: const EdgeInsets.all(10),
      controlsPadding: const EdgeInsets.all(4),
      dotsDecorator: const DotsDecorator(
        size: Size(8.0, 8.0),
        color: Colors.grey,
        activeSize: Size(20.0, 10.0),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(20.0)),
        ),
        activeColor: Color(0xFFE2BE7F),
      ),
    );
  }
}
