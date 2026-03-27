import 'package:flutter/material.dart';
import 'package:my_islamy/provider/radio_provider.dart';
import 'package:my_islamy/utils/my_theme_data.dart';
import 'package:provider/provider.dart';

import 'home/home_screen.dart';
import 'home/tabs/hadeth/hadeth_detals_screen.dart';
import 'home/tabs/sebha/sebha_tab.dart';
import 'home/tabs/quran/sura_details_screen.dart';
import 'introduction_Screens/introduction_screen.dart';

void main() {
  runApp( ChangeNotifierProvider(create:(context,)=>RadioProvider(),child:MyApp() ));
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      darkTheme: MyThemeData.dartTheme,
      themeMode: ThemeMode.dark,
      initialRoute: IntroductionScreens.routeName,
      routes: {
        HomeScreen.routeName:(context)=>HomeScreen(),
        SebhaTab.routeName: (context) => SebhaTab(),
        HadethDetalsScreen.routeName: (context) => HadethDetalsScreen(),
        SuraDetailsScreen.routeName: (context) => SuraDetailsScreen(),
        IntroductionScreens.routeName: (context) => IntroductionScreens(),
      },
    ) ;
  }
}

