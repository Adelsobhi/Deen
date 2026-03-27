import 'package:flutter/material.dart';
import 'package:my_islamy/utils/app_styles.dart';

import 'app_colors.dart';

class MyThemeData {
  static final ThemeData dartTheme = ThemeData(
    scaffoldBackgroundColor: Colors.transparent,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.blackColor,
      centerTitle: true,
      iconTheme: IconThemeData(
        color: AppColors.primaryDark,
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      unselectedItemColor: AppColors.blackColor,
      selectedItemColor: AppColors.whiteColor,
      showUnselectedLabels: false,
        selectedLabelStyle: AppStyles.bold14White
    ),
  );
  static final ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: Colors.transparent,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.blackColor,
      centerTitle: true,
      iconTheme: IconThemeData(
        color: AppColors.primaryDark,
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
        unselectedItemColor: AppColors.blackColor,
        selectedItemColor: AppColors.whiteColor,
        showUnselectedLabels: false,
        selectedLabelStyle: AppStyles.bold14White
    ),
  );
}

