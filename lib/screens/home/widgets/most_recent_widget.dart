import 'package:flutter/material.dart';
import 'package:islami/utils/app_colors.dart';
import 'package:islami/utils/app_fonts.dart';
import 'package:islami/utils/app_routes.dart';
import 'package:islami/utils/assets_manager.dart';
import 'package:islami/utils/suras_list.dart';

class MostRecent extends StatelessWidget {
  const MostRecent({super.key, required this.suraIndices});

  final List<int> suraIndices;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 0.046 * width),
      height: 0.18 * height,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: suraIndices.length,
        separatorBuilder: (context, index) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final suraIndex = suraIndices[index];
          return InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => Navigator.pushNamed(
              context,
              AppRoutes.suraDetailsScreen,
              arguments: suraIndex,
            ), 
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: width * 0.04),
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
                      Text(SurasList.englishQuranSurahs[suraIndex],
                          style: AppFonts.bold24Black()),
                      Text(SurasList.arabicAuranSuras[suraIndex],
                          style: AppFonts.bold24Black()),
                      Text('${SurasList.AyaNumber[suraIndex]} Verses',
                          style: AppFonts.bold14Black()),
                    ],
                  ),
                  Image.asset(AssetsManager.mostRecent),
                ],
              ),
            ),
          );
        },
      ),
    );
}
}
