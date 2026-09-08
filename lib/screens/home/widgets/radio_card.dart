import 'package:flutter/material.dart';
import 'package:islami/utils/app_colors.dart';
import 'package:islami/utils/assets_manager.dart';

class RadioCard extends StatelessWidget {
  final String readerName;
  //final Image backgroundImage;

  const RadioCard({
    super.key,
    required this.readerName,
    //required this.backgroundImage,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;

    return Container(
      width: double.infinity,
      height: screenWidth * 0.35,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.gold,
        image: DecorationImage(
          image: AssetImage(AssetsManager.bottomImg),
          alignment: AlignmentGeometry.bottomCenter,

        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.05,
          vertical: screenWidth * 0.04,
        ),
        child: Column(
          children: [
            Text(
              readerName,
              style: TextStyle(
                fontSize: screenWidth * 0.045,
                fontWeight: FontWeight.w600,
              ),
            ),

            const Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.play_arrow_rounded,
                  size: screenWidth * 0.12,
                  color: Colors.black,
                ),

                SizedBox(
                  width: screenWidth * 0.06,
                ),

                Icon(
                  Icons.volume_up_rounded,
                  size: screenWidth * 0.075,
                  color: Colors.black,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}