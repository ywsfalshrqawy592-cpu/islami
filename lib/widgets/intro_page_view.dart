import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';

import '../utils/app_colors.dart';
import '../utils/assets_manager.dart';
class IntroPageView {
  BuildContext context;
  String belowText;
  String upperText;
  String bodyImage;
  IntroPageView({
    required this.context,
    required this.belowText,
    this.upperText="",
    required this.bodyImage
  });

  PageViewModel pgv(){
    double height= MediaQuery.of(context).size.height;
    return  PageViewModel(
      backgroundImage: AssetsManager.welcome,
      bodyWidget: Column(
        children: [
          Image.asset(bodyImage),
          SizedBox(height: 0.08*height),
          Text(
            upperText,
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.gold
            ),
          ),
          Text(
            belowText,
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.gold
            ),
          )
        ],
      ),
      decoration: PageDecoration(
          bodyFlex: 4
      ),
      title: "",
    );
  }
}