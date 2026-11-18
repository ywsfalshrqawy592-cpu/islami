import 'package:flutter/material.dart';
import 'package:islami/screens/home/services/recent_suras_service.dart';
import 'package:islami/screens/home/widgets/most_recently_section.dart';
import 'package:islami/screens/home/widgets/search_bar.dart';
import 'package:islami/screens/home/widgets/sura_item_builder.dart';
import 'package:islami/utils/app_colors.dart';
import 'package:islami/utils/app_fonts.dart';
import 'package:islami/utils/app_routes.dart';
import 'package:islami/utils/assets_manager.dart';
import 'package:islami/utils/suras_list.dart';
class QuranTab extends StatefulWidget {
   QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  final List<int> allSuras = List.generate(114, (index) => index);

  late List<int> filterList;
  List<int> recentSuras = [];

  @override
  void initState() {
    super.initState();
    filterList = List.from(allSuras);
    _loadRecentSuras();
  }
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
                SurasSearchBar(onSearch: _searchBySuraName),
                MostRecentlySection(suraIndices: recentSuras),
                Padding(
                  padding:  EdgeInsets.symmetric(
                      horizontal: 0.04*width,
                      vertical: 0.02*height,
                  ),
                  child: Text("Suras List",style: AppFonts.bold16White(),),
                ),
                // Expanded(
                //   child: ListView.separated(
                //       padding: EdgeInsets.zero,
                //       itemBuilder: (context,index){
                //         return InkWell(
                //           onTap: (){
                //             Navigator.pushNamed(
                //                 context,
                //                 AppRoutes.suraDetailsScreen,
                //               arguments: index
                //             );
                //           },
                //             child: SuraItemBuilder(index: index));
                //       },
                //       separatorBuilder: (context,index){
                //         return Divider(
                //           color: AppColors.white,
                //           thickness: 2,
                //           height: height*0.02,
                //           indent: width*0.06,
                //           endIndent: width*0.06,
                //         );
                //       },
                //       itemCount: filterList.length
                //   ),
                // ),
                Expanded(
                  child: filterList.isEmpty
                      ? Center(
                    child: Text(
                      "No Suras Found",
                      style: AppFonts.bold20White(),
                    ),
                  )
                      : ListView.separated(
                    padding: EdgeInsets.zero,
                    itemCount: filterList.length,
                    itemBuilder: (context, index) {
                      final suraIndex = filterList[index];

                      return InkWell(
                        onTap: () async {
                          await RecentSurasService.addRecentSura(suraIndex);
                          await Navigator.pushNamed(
                            context,
                            AppRoutes.suraDetailsScreen,
                            arguments: suraIndex,
                          );
                          await _loadRecentSuras();
                        },
                        child: SuraItemBuilder(
                          index: suraIndex,
                        ),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return Divider(
                        color: AppColors.white,
                        thickness: 2,
                        height: height * 0.02,
                        indent: width * 0.06,
                        endIndent: width * 0.06,
                      );
                    },
                  ),
                ),
              ],
            ),
        ],
    );
  }

  Future<void> _loadRecentSuras() async {
    final loadedSuras = await RecentSurasService.getRecentSuras();
    if (!mounted) return;
    setState(() {
      recentSuras = loadedSuras;
    });
  }

  void _searchBySuraName(String suraName) {
    final searchText = suraName.trim().toLowerCase();

    setState(() {
      if (searchText.isEmpty) {
        filterList = List.from(allSuras);
      } else {
        filterList = allSuras.where((index) {
          final englishName =
          SurasList.englishQuranSurahs[index].toLowerCase();

          final arabicName =
          SurasList.arabicAuranSuras[index];

          return englishName.contains(searchText) ||
              arabicName.contains(searchText);
        }).toList();
      }
    });
  }
}
