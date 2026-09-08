import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../utils/app_colors.dart';
import '../../../../utils/app_fonts.dart';
import '../../../../utils/app_routes.dart';
import '../../../../utils/assets_manager.dart';
import '../../../../utils/suras_list.dart';
class SuraDetailsSecondMode extends StatefulWidget {
  const SuraDetailsSecondMode({super.key});

  @override
  State<SuraDetailsSecondMode> createState() => _SuraDetailsSecondModeState();
}

class _SuraDetailsSecondModeState extends State<SuraDetailsSecondMode> {
    String content="";
  @override  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    final int index= ModalRoute.of(context)!.settings.arguments as int;
    if(content==""){
      _loadSuraFiles(index);
    }
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: InkWell(
          onTap: (){
            Navigator.popAndPushNamed(
                context,
                AppRoutes.home
            );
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
                  AppRoutes.suraDetailsScreen,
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
            child:SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                    content,
                  textDirection: TextDirection.rtl,
                  style: AppFonts.bold24Gold()
                ),
              ),
            )
          ),
          Image.asset(AssetsManager.bottomImg)
        ],
      ),
    );
  }

  void _loadSuraFiles(int index) async{
    String fileContent= await rootBundle.loadString("assets/suras/Suras/${index+1}.txt");
    List<String> suraLines=fileContent.split("\n");
    for(int i=0;i<=suraLines.length-1;i++){
      suraLines[i] += "[${i+1}] ";
    }
    setState(() {
      content= suraLines.join();
    });
  }
}
