import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/services.dart';
import 'package:islami/screens/home/models/hadith.dart';
import 'package:islami/utils/app_colors.dart';
import 'package:islami/utils/app_fonts.dart';
import 'package:islami/utils/app_routes.dart';
import 'package:islami/utils/assets_manager.dart';

class HadethTab extends StatefulWidget {
  const HadethTab({super.key});

  @override
  State<HadethTab> createState() => _HadethTabState();
}

class _HadethTabState extends State<HadethTab> {
  List<Hadith> hadithList = [];

  @override
  void initState() {
    super.initState();

    _loadHadith();
  }

  Future<void> _loadHadith() async {
    List<Hadith> loadedHadith = [];
    for (int i = 1; i <= 50; i++) {
      String hadith = await rootBundle.loadString("assets/Hadeeth/h$i.txt");
      List<String> lines = hadith.split("\n");
      String name = lines[0];
      lines.removeAt(0);
      String content = lines.join(" ");
      loadedHadith.add(Hadith(name: name, content: content,index: i));
    }
    setState(() {
      hadithList = loadedHadith;
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            AssetsManager.hadethBg,
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.fill,
          ),
          Column(
            children: [
              SizedBox(height: height * 0.04),

              Image.asset(AssetsManager.imageHeader),

              SizedBox(height: height * 0.04),

              if (hadithList.isNotEmpty)
                _buildCarousel(height: height, width: width),
            ],
          ),
        ],
      ),
    );
  }

  CarouselSlider _buildCarousel({
    required double height,
    required double width,
  }) {
    return CarouselSlider(
      options: CarouselOptions(
        height: height * 0.6,
        enableInfiniteScroll: true,
        enlargeCenterPage: true,
        enlargeFactor: 0.2,
      ),

      items: hadithList.map((hadith) {
        return Builder(
          builder: (BuildContext context) {
            return InkWell(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.gold,
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: EdgeInsets.only(
                  top: height * 0.012,
                  right: width * 0.0152,
                  left: width * 0.0152,
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          AssetsManager.leftCorner,
                          color: AppColors.black,
                        ),
                        Expanded(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              hadith.name,
                              style: AppFonts.bold24Black(),
                              maxLines: 1,
                            ),
                          ),
                        ),
                        Image.asset(
                          AssetsManager.rightCorner,
                          color: AppColors.black,
                        ),
                      ],
                    ),
                    Expanded(
                      child: Text(
                        hadith.content,
                        style: AppFonts.bold20Black(),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Image.asset(AssetsManager.bottomImg),
                  ],
                ),
              ),
              onTap: (){
                Navigator.pushNamed(
                    context,
                    AppRoutes.hadethDetailsScreen,
                  arguments: hadith
                );
              },
            );
          },
        );
      }).toList(),
    );
  }
}
