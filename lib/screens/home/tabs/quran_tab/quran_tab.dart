import 'package:flutter/material.dart';
import 'package:islami/screens/home/tabs/quran_tab/sura_details_screen.dart';
import 'package:islami/screens/home/widgets/most_recent.dart';
import 'package:islami/screens/home/widgets/search_bar.dart';
import 'package:islami/screens/home/widgets/sura_item_builder.dart';
import 'package:islami/utils/app_colors.dart';
import 'package:islami/utils/app_fonts.dart';
import 'package:islami/utils/app_routes.dart';
import 'package:islami/utils/assets_manager.dart';
class QuranTab extends StatelessWidget {
  const QuranTab({super.key});

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return
       Stack(
        children: [
          Image.asset(
            AssetsManager.quranbg,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.fill,
          ),
             Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 0.045*height,),
                Center(child: Image.asset(AssetsManager.imageHeader,)),
                surasSearchBar(),
                Padding(
                  padding: EdgeInsets.only(left: 0.046*width,bottom: height*0.01),
                  child: Text(
                    "Most Recently",
                    style: AppFonts.bold16White(),
                  ),
                ),
                MostRecent(),
                Padding(
                  padding:  EdgeInsets.symmetric(
                      horizontal: 0.04*width,
                      vertical: 0.02*height,
                  ),
                  child: Text("Suras List",style: AppFonts.bold16White(),),
                ),
                Expanded(
                  child: ListView.separated(
                      padding: EdgeInsets.zero,
                      itemBuilder: (context,index){
                        return InkWell(
                          onTap: (){
                            Navigator.pushNamed(
                                context,
                                AppRoutes.suraDetailsScreen,
                              arguments: index
                            );
                          },
                            child: SuraItemBuilder(index: index));
                      },
                      separatorBuilder: (context,index){
                        return Divider(
                          color: AppColors.white,
                          thickness: 2,
                          height: height*0.02,
                          indent: width*0.06,
                          endIndent: width*0.06,
                        );
                      },
                      itemCount: 114
                  ),
                ),
              ],
            ),
        ],
    );
  }
}
