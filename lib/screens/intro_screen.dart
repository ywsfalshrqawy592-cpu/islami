import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami/utils/app_colors.dart';
import 'package:islami/utils/app_routes.dart';
import 'package:islami/utils/assets_manager.dart';
import 'package:islami/widgets/intro_page_view.dart';

class IntroScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    return IntroductionScreen(
      pages: [
        IntroPageView(
          context: context,
          belowText: "Welcome To Islami",
          bodyImage: AssetsManager.welcomeText,
        ).pgv(),
        IntroPageView(
            context: context,
            upperText: "Welcome To Islami",
            belowText: "\nWe Are Very Excited To Have You In Our Community",
            bodyImage: AssetsManager.secondPage
        ).pgv(),
        IntroPageView(
            context: context,
            upperText: "Reading the Quran",
            belowText: "\nRead, and your Lord is the Most Generous",
            bodyImage: AssetsManager.thirdPage
        ).pgv(),
        IntroPageView(
            context: context,
            upperText: "Bearish",
            belowText: "\nPraise the name of your Lord, the Most High",
            bodyImage: AssetsManager.pageFour
        ).pgv(),
        IntroPageView(
            context: context,
            upperText: "Holy Quran Radio",
            belowText: "You can listen to the "
                "Holy Quran Radio through the application "
                "for free and easily",
            bodyImage: AssetsManager.pageFive
        ).pgv(),
      ],
      done: Text(
        "Finish",
        style: TextStyle(
            color: AppColors.gold,
                fontSize: 20,
          fontWeight: FontWeight.bold
        ),
      ),
      onDone: () {
        // Navigate to the next screen
        Navigator.pushReplacementNamed(context, AppRoutes.home);
      },
      dotsDecorator: DotsDecorator(activeColor: AppColors.gold),
      next: Text("Next",
        style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.gold
        ),
      ),
      showBackButton: true,
      back: Text("Back",
        style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.gold
        ),
      ),

    );
  }
}