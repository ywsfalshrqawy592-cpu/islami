import 'package:flutter/material.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_fonts.dart';
import '../../../utils/assets_manager.dart';
class MostRecent extends StatelessWidget {
  const MostRecent({super.key});

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 0.046*width,),
      height: 0.18*height,
      child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemBuilder: (context,index){
            return Container(
              padding: EdgeInsets.symmetric(horizontal: width*0.04),
              decoration: BoxDecoration(
                color: AppColors.gold,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Al-Anbiya",style: AppFonts.bold24Black(),),
                      Text("الأنبياء",style: AppFonts.bold24Black()),
                      Text("112 Verses",style: AppFonts.bold14Black())
                    ],
                  ),
                  Image.asset(AssetsManager.mostRecent)
                ],
              ),
            );
          },
          separatorBuilder: (context,index){
            return SizedBox(width: 10,);
          },
          itemCount: 20
      ),
    );
  }
}
