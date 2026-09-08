import 'package:flutter/material.dart';
import 'package:islami/screens/home/models/hadith.dart';
import 'package:islami/utils/app_colors.dart';
import 'package:islami/utils/app_fonts.dart';
import 'package:islami/utils/assets_manager.dart';
class HadeethDetailsScreen extends StatelessWidget {
   HadeethDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Hadith hadith= ModalRoute.of(context)!.settings.arguments as Hadith;
    var height = MediaQuery.of(context).size.height;
    return  Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        centerTitle: true,
        title: Text("Hadith ${hadith.index}",style: AppFonts.bold20Gold(),),
        leading: InkWell
          (
          onTap: (){Navigator.pop(context);},
            child: Icon(
                Icons.arrow_back_outlined,
              color: AppColors.gold,
            )
        ),
      ),
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: height*0.01),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(height*0.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(AssetsManager.leftCorner),
                  Expanded(child: Text(hadith.name,
                    style: AppFonts.bold24Gold(),
                  textAlign: TextAlign.center,)),
                  Image.asset(AssetsManager.rightCorner)
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Text(hadith.content,style: AppFonts.bold24Gold(),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            Image.asset(AssetsManager.bottomImg)
          ],
        ),
      ),
    );
  }
}
