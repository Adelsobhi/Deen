import 'package:flutter/material.dart';
import 'package:my_islamy/utils/app_colors.dart';
import 'package:my_islamy/home/tabs/hadeth/hadeth_tab.dart';
import 'package:my_islamy/home/tabs/quran/quran_tab.dart';
import 'package:my_islamy/home/tabs/radio/radio_tab.dart';
import 'package:my_islamy/home/tabs/sebha/sebha_tab.dart';
import 'package:my_islamy/home/tabs/time/time_tab.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = 'homeScreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  List<String> backgroundImages = [
    'assets/images/quran_bg.png',
    'assets/images/hadeth_bg.png',
    'assets/images/sebha_bg.png',
    'assets/images/radio_bg.png',
    'assets/images/time_bg.png',

  ];
  List<Widget> tabs = [
    QuranTab(),
    HadethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Image.asset(backgroundImages[selectedIndex],
          fit: BoxFit.cover,
          height: double.infinity,
          width: double.infinity,
          alignment: Alignment.center),
      Scaffold(
        bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: AppColors.primaryDark,
            currentIndex: selectedIndex,
            onTap: (index) {
              selectedIndex = index;
              setState(() {

              });
            },

            items: [
              BottomNavigationBarItem(
                icon: buildItemInBottomNavBar(
                    index: 0,
                    imageName: 'icon_quran'),

                label: 'Quran',
              ),
              BottomNavigationBarItem(
                icon: buildItemInBottomNavBar(
                    index: 1,
                    imageName: 'icon_hadeth'),

                label: 'Hadeth',
              ),
              BottomNavigationBarItem(
                icon: buildItemInBottomNavBar(
                    index: 2,
                    imageName: 'icon_sebha'),

                label: 'Sebha',
              ),
              BottomNavigationBarItem(
                icon: buildItemInBottomNavBar(
                    index: 3,
                    imageName: 'icon_radio'),

                label: 'Radio',
              ),
              BottomNavigationBarItem(
                icon: buildItemInBottomNavBar(
                    index: 4,
                    imageName: 'icon_time'),

                label: 'Time',
              ),
            ]
        ),

        body: tabs[selectedIndex],
      ),
    ],
    );

  }

  Widget buildItemInBottomNavBar(
      {required int index, required String imageName}) {
    return selectedIndex == index ?
    Container(
      padding: EdgeInsetsDirectional.symmetric(vertical: 6, horizontal: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(66),
        color: AppColors.blackBgColor,
      ),
      child: ImageIcon(AssetImage('assets/images/$imageName.png'),),
    )
        :
    ImageIcon(AssetImage('assets/images/$imageName.png'),);
  }
}
