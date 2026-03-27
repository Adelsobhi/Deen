import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:my_islamy/home/tabs/hadeth/hadeth_detals_screen.dart';

import '../../../utils/app_colors.dart';
import '../../../model/hadeth_model.dart';
import '../../../utils/app_styles.dart';

class HadethTab extends StatefulWidget {
  @override
  State<HadethTab> createState() => _HadethTabState();
}

class _HadethTabState extends State<HadethTab> {
  @override
  List<HadethModel> hadethList = [];

  Widget build(BuildContext context) {
    var height = MediaQuery
        .of(context)
        .size
        .height;
    var width = MediaQuery
        .of(context)
        .size
        .width;
    if (hadethList.isEmpty) {
      loadHadethFile();
    }
    return Container(
        child: hadethList.isEmpty ?
        Center(child: CircularProgressIndicator(color: AppColors.primaryDark,))
            : Column(
          children: [
            Image.asset('assets/images/upper_logo.png'),
            CarouselSlider.builder(
              options: CarouselOptions(
                height: height * 0.6,
                viewportFraction: 0.8,
                enlargeCenterPage: true,
                enlargeStrategy: CenterPageEnlargeStrategy.height,


              ),
              itemCount: hadethList.length,
              itemBuilder: (BuildContext context, int itemIndex,
                  int pageViewIndex) =>
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pushNamed(
                          HadethDetalsScreen.routeName,
                          arguments: hadethList[itemIndex]);
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(
                          vertical: 10, horizontal: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: AppColors.primaryDark,
                        image: DecorationImage(
                          image: AssetImage('assets/images/hadeth_bg_img.png'),
                          fit: BoxFit.fill,
                        ),

                      ),
                      child: Column(
                        children: [
                          SizedBox(height: 25,),
                          Text(hadethList[itemIndex].title,
                              style: AppStyles.bold18Black),
                          SizedBox(height: 20,),

                          Expanded(child: Container(
                              alignment: Alignment.center,
                              padding: EdgeInsets.symmetric(
                                  horizontal: 5, vertical: 15),
                              child: Text(hadethList[itemIndex].content
                                  .toString(), style: AppStyles.bold14Black,
                                textAlign: TextAlign.center,
                                textDirection: TextDirection.rtl,)),
                          ),
                        ],
                      ),
                    ),
                  ),
            ),
          ],)

    );
  }

  void loadHadethFile() async {
    for (int i = 1; i <= 50; i++) {
      String hadethContent = await rootBundle.loadString(
          'assets/files/Hadeeth/h$i.txt');
      List<String> hadethLines = hadethContent.split('\n');
      String title = hadethLines[0];
      hadethLines.removeAt(0);
      HadethModel hadethModel = HadethModel(title: title,
          content: hadethLines);
      hadethList.add(hadethModel);
      setState(() {

      });
    }


  }
}
