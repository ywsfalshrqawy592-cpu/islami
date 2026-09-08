import 'package:flutter/material.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_fonts.dart';
import '../../../utils/assets_manager.dart';
class surasSearchBar extends StatelessWidget {
  const surasSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Padding(
      padding:  EdgeInsets.symmetric(
        vertical: 0.021*height,
        horizontal: 0.046*width,
      ),
      child: TextField(
          cursorColor: AppColors.gold,
          decoration: InputDecoration(
            hintText: "Sura Name",
            hintStyle: AppFonts.bold16White(),
            prefixIcon: Image.asset(AssetsManager.fieldIcon),
            enabledBorder: buildTextFieldDecoration(),
            focusedBorder: buildTextFieldDecoration(),
          )
      ),
    );
  }
  OutlineInputBorder buildTextFieldDecoration(){

    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
            color: AppColors.gold,
            width: 2
        )
    );
  }
}
