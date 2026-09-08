import 'package:flutter/material.dart';
import 'package:islami/screens/home/widgets/radio_card.dart';
import 'package:islami/utils/assets_manager.dart';
class RadioTab extends StatelessWidget {
  const RadioTab({super.key});

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
              AssetsManager.radioBg,
              height: double.infinity,
              fit: BoxFit.cover,
              width: double.infinity
          ),
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: width*0.04),
              child: Column(
                spacing: height*0.02,
                children: [
                  SizedBox(height: height*0.05,),
                  Image.asset(AssetsManager.imageHeader),
                  RadioCard(readerName: 'Radio Ibrahim Al-Akdar', ),
                  RadioCard(readerName: 'Radio Al-Qaria Yassen', ),
                  RadioCard(readerName: 'Radio Ahmed Al-trabulsi', ),
                  RadioCard(readerName: 'Radio Addokali Mohammad Alalim', ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
