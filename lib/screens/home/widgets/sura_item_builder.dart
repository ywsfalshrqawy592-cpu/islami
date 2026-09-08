import 'package:flutter/material.dart';

import '../../../utils/app_fonts.dart';
import '../../../utils/assets_manager.dart';
import '../../../utils/suras_list.dart';
class SuraItemBuilder extends StatelessWidget {
  int index;
   SuraItemBuilder({super.key,required this.index});

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Row(

      children: [
        SizedBox(width: width*0.04,),
        Stack(
          alignment: Alignment.center,
          children: [
            Image.asset(AssetsManager.surahNumberFrame),
            Text("${index+1}",style: AppFonts.bold20White(),)
          ],
        ),
        SizedBox(width: width*0.04,),
        Column(
          children: [
            Text(SurasList.englishQuranSurahs[index],style: AppFonts.bold20White(),),
            Text("${SurasList.AyaNumber[index]}  Verses",style: AppFonts.bold14White(),),
          ],
        ),
        Spacer(),
        Padding(
          padding: EdgeInsets.only(right: width*0.04),
          child: Text(SurasList.arabicAuranSuras[index],style: AppFonts.bold20White(),),
        )
      ],
    );
  }
}
