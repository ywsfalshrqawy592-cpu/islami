import 'package:flutter/cupertino.dart';
import 'package:islami/utils/app_colors.dart';
import 'package:islami/utils/app_fonts.dart';

class SuraVersesContainer extends StatelessWidget {

  String content;
  int index;
   SuraVersesContainer({super.key,required this.content,required this.index});
  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: width*0.12,
        vertical: height*0.01
      ),
      margin: EdgeInsets.symmetric(horizontal: width*0.03),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: AppColors.gold,
            width: 2
          )
      ),
      child: Center(child:
      Text(
        textDirection: TextDirection.rtl,
        "$content[${index+1}]",
        style: AppFonts.bold20Gold(),
      textAlign: TextAlign.center,
      )
      ),
    );
  }
}
