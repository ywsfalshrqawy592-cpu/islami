import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami/utils/app_fonts.dart';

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
            style: AppFonts.bold20Gold()
          ),
          Text(
            belowText,
            textAlign: TextAlign.center,
            style: AppFonts.bold20Gold()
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