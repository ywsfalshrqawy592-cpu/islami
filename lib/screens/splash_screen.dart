import 'dart:async';
import 'package:flutter/material.dart';
import 'package:islami/utils/app_colors.dart';
import 'package:islami/utils/app_routes.dart';
import 'package:islami/utils/assets_manager.dart';

class SplashScreen extends StatefulWidget {

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
  Timer(Duration(seconds: 2),(){
    Navigator.pushReplacementNamed(context, AppRoutes.intro);
  });
  }
  @override
  Widget build(BuildContext context) {
    double width=MediaQuery.of(context).size.width;
    double height=MediaQuery.of(context).size.height;

    return  Scaffold(
      backgroundColor: AppColors.black,
      body: Center(
        child: Column(
          children: [
            Spacer(),
            Image.asset(AssetsManager.splashlogo),
            Spacer(),
            // Container(
            //   margin: EdgeInsets.only(bottom: height*0.04),
            //     child: Image.asset(
            //         AssetsManager.branding
            //     )
            // ),
          ],
        ),
      ),
    );
  }
}
