import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/screens/home/widgets/sura_verses_container.dart';
import 'package:islami/utils/app_colors.dart';
import 'package:islami/utils/app_fonts.dart';
import 'package:islami/utils/app_routes.dart';
import 'package:islami/utils/assets_manager.dart';
import 'package:islami/utils/suras_list.dart';
class SuraDetailsScreen extends StatefulWidget {
   SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  List<String> verses=[];

  @override
  Widget build(BuildContext context) {
     var height=MediaQuery.of(context).size.height;
     var width=MediaQuery.of(context).size.width;
   var index= ModalRoute.of(context)!.settings.arguments as int;
  if(verses.isEmpty){
    _loadSuraFiles(index);
  }
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: InkWell(
          onTap: (){
            // Navigator.popAndPushNamed(
            //     context,
            //     AppRoutes.home
            // );
            Navigator.pop(context);
          },
          child: Icon(
            Icons.arrow_back_outlined,
            color: AppColors.gold,
          ),
        ),
        title: Text(
          SurasList.englishQuranSurahs[index],
          style: AppFonts.bold20Gold(),
        ),
        centerTitle: true,
        actions: [
          InkWell(
            onTap: (){
              Navigator.pushReplacementNamed(
                  context,
                  AppRoutes.secondSuraDetailsScreen,
                arguments: index
              );
            },
            child: Text(
              "Switch Read Mode",
              style: AppFonts.Gold12(),
            ),
          )
        ],
      ),
      body: Column(
          children: [
            Padding(
              padding:  EdgeInsets.symmetric(
                  horizontal: width*0.03,
                vertical: height*0.02
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(AssetsManager.leftCorner,),
                  Text(
                    SurasList.arabicAuranSuras[index],
                    style: AppFonts.bold24Gold(),
                  ),
                  Image.asset(AssetsManager.rightCorner),
                ],
              ),
            ),
            Expanded(
                child: verses.isEmpty?
                    Center(
                      child: CircularProgressIndicator(
                        color: AppColors.gold,
                      ),
                    )
                    :
                ListView.separated(
                    itemBuilder: (context,index){
                     return SuraVersesContainer(content: verses[index],index: index,);
                    },
                    separatorBuilder: (context,index){
                      return SizedBox(height: 0.02*height,);
                    },
                    itemCount: verses.length
                )
            ),
            Image.asset(AssetsManager.bottomImg)
          ],
        ),
    );
  }

  void _loadSuraFiles(int index) async{

    String fileContent= await rootBundle.loadString("assets/suras/Suras/${index+1}.txt");
    List<String> lines = fileContent.split("\n");
    setState(() {
      verses=lines;
    });
  }
}
