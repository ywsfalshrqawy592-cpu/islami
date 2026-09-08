import 'package:flutter/material.dart';
import 'package:islami/utils/app_colors.dart';
class TimeTab extends StatelessWidget {
  const TimeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Text(
          "Coming Soon",style: TextStyle(
          fontSize: 50,
          fontWeight: FontWeight.bold,
          color: AppColors.gold
        ),
        ),
      ),
    );
  }
}
