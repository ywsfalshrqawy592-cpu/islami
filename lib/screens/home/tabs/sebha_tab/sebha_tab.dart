import 'package:flutter/material.dart';
import 'package:islami/screens/home/tabs/sebha_tab/models/azkar_model_data.dart';
import 'package:islami/screens/home/tabs/sebha_tab/widgets/sebha_body.dart';
import 'package:islami/utils/app_fonts.dart';
import 'package:islami/utils/assets_manager.dart';


class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int counter = 0;
  int zekrIndex = 0;
  double rotation = 0;


  void onSebhaTap() {
    setState(() {
      counter++;

      rotation += 0.05;

      if (counter == 33) {
        counter = 0;

        zekrIndex++;

        if (zekrIndex == AzkarModelData.azkar.length) {
          zekrIndex = 0;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var height= MediaQuery.of(context).size.height;
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(AssetsManager.sebhaBg,
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(AssetsManager.imageHeader),
              Text(
                textAlign: TextAlign.center,
                'سَبِّحِ اسْمَ رَبِّكَ الأَعْلَى',
                style: AppFonts.bold36White(),
              ),
              SizedBox(height: height*0.05,),
              Stack(
                alignment: AlignmentGeometry.center,
                children: [
                  SebhaBody(
                    rotation: rotation,
                    onTap: onSebhaTap),
                  Column(
                    children: [
                      Text(AzkarModelData.azkar[zekrIndex],style: AppFonts.bold36White()),
                      Text("$counter",style: AppFonts.bold36White(),)
                    ],
                  )
                ]
              )
            ],
          )
        ],
      ),
    );
  }
}