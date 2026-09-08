import 'package:flutter/material.dart';
import 'package:islami/screens/home/tabs/hadeth_tab/hadeth_tab.dart';
import 'package:islami/screens/home/tabs/quran_tab/quran_tab.dart';
import 'package:islami/screens/home/tabs/radio_tab/radio_tab.dart';
import 'package:islami/screens/home/tabs/sebha_tab/sebha_tab.dart';
import 'package:islami/screens/home/tabs/time_tab/time_tab.dart';
import 'package:islami/utils/app_colors.dart';
import 'package:islami/utils/assets_manager.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectIndex=0;
   List<Widget> tabs=[QuranTab(),HadethTab(),
    SebhaTab(),RadioTab(),TimeTab()];
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.black,
      bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.gold,
        selectedItemColor: AppColors.white,
        unselectedItemColor: AppColors.black,
        currentIndex: _selectIndex,
        onTap: (int index){
            setState(() {
              _selectIndex=index;
            });
        },
        items: [
            BottomNavigationBarItem(icon: Image.asset(AssetsManager.qurantab),label: 'Quran'),
            BottomNavigationBarItem(icon: Image.asset(AssetsManager.hadethtab),label: "Hadeth"),
            BottomNavigationBarItem(icon: Image.asset(AssetsManager.sebhatab),label: "Sebha"),
            BottomNavigationBarItem(icon: Image.asset(AssetsManager.radiotab),label: "Radio"),
            BottomNavigationBarItem(icon: Image.asset(AssetsManager.timetab),label: "Time")
          ],
      ),
      body: tabs[_selectIndex],
    );
  }
}
