import 'package:flutter/material.dart';
import 'package:islami/screens/home/home_screen.dart';
import 'package:islami/screens/home/tabs/hadeth_tab/hadeeth_details_screen.dart';
import 'package:islami/screens/home/tabs/quran_tab/sura_details_screen.dart';
import 'package:islami/screens/home/tabs/quran_tab/sura_details_second_mode.dart';
import 'package:islami/screens/intro_screen.dart';
import 'package:islami/screens/splash_screen.dart';
import 'package:islami/utils/app_routes.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splash,

      routes: {
        AppRoutes.splash: (context) => SplashScreen(),
        AppRoutes.intro: (context) => IntroScreen(),
        AppRoutes.home: (context) => HomeScreen(),
        AppRoutes.suraDetailsScreen: (context) => SuraDetailsScreen(),
        AppRoutes.hadethDetailsScreen: (context) => HadeethDetailsScreen(),
        AppRoutes.secondSuraDetailsScreen: (context) => SuraDetailsSecondMode(),
      },

    );
  }
}