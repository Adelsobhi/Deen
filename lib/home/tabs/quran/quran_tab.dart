import 'package:flutter/material.dart';
import 'package:my_islamy/home/tabs/quran/sura_details_screen.dart';
import 'package:my_islamy/home/tabs/quran/sura_list_widget.dart';
import 'package:my_islamy/model/sura_model.dart';
import 'package:my_islamy/utils/app_styles.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../utils/app_colors.dart';

class QuranTab extends StatefulWidget {
  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  void addSuraList() {
    for (int i = 0; i < 114; i++) {
      SuraModel.suraList.add(SuraModel(
          suraArabicName: SuraModel.suraArabicNameList[i],
          suraEnglishName: SuraModel.suraEnglishNameList[i],
          numOfVerses: SuraModel.numberOfVersesList[i],
          fileName: "${i + 1}.txt"));
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    addSuraList();
    loadLastSura();
  }

  List<SuraModel> filterList = SuraModel.suraList;
  String searchText = '';
  Map<String, String>lastSura = {};
  var height;
  @override
  Widget build(BuildContext context) {

    return Container(
      margin: EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.asset('assets/images/upper_logo.png'),
          TextField(
            style: TextStyle(color: AppColors.primaryDark),
            decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(
                        color: AppColors.primaryDark, width: 2)),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(
                        color: AppColors.primaryDark, width: 2)),
                prefixIcon: ImageIcon(
                  AssetImage('assets/images/icon_quran.png'),
                  color: AppColors.primaryDark,
                ),
                hintText: 'Sura Name',
                hintStyle: AppStyles.bold16White
            ),
            onChanged: (text) {
              searchText = text;
              filterList = SuraModel.suraList.where((sura) {
                return sura.suraArabicName.contains(searchText) ||
                    sura.suraEnglishName.toLowerCase().contains(
                        searchText.toLowerCase());
              }).toList();
              setState(() {

              });
            },
          ),
          SizedBox(height: 20,),
          searchText.isNotEmpty ?
          SizedBox()
              :
          buildMostRecently(),
          SizedBox(height: 10,),
          Text('Suras List',
              style: AppStyles.bold16White
          ),
          SizedBox(height: 5,),

          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.all(10),
              itemBuilder: (context, index) {
                return InkWell(
                    onTap: () {
                      saveLastSura(
                        suraEnName: filterList[index].suraEnglishName,
                        suraArName: filterList[index].suraArabicName,
                        numberOfVerses: filterList[index].numOfVerses,

                      );

                      Navigator.of(context).pushNamed(
                          SuraDetailsScreen.routeName,
                          arguments: filterList[index]);
                    },
                    child: SuraListWidget(
                      suraModel: filterList[index],
                      index: index,

                    )
                );
              },
              separatorBuilder: (context, index) {
                return Divider(
                  color: AppColors.whiteColor,
                  indent: 25,
                  endIndent: 25.5,
                  thickness: 2,
                  height: 25.5,
                );
              },
              itemCount: filterList.length,

            )
            ,
          )
        ],
      ),

    );
  }

  Widget buildMostRecently() {
    height = MediaQuery
        .of(context)
        .size
        .height;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Most Recently',
          style: AppStyles.bold16White,
        ),
        SizedBox(height: 10,),
        Container(
          height: height * 0.18,
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: AppColors.primaryDark,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(lastSura['suraEnName'] ?? 'Al Fatiha',
                    style: AppStyles.bold24Black,),
                  Text(lastSura['suraArName'] ?? 'الفاتحه',
                    style: AppStyles.bold20Black,),
                  Text('${lastSura['numberOfVerses'] ?? '7'} Verses',
                    style: AppStyles.bold14Black.copyWith(fontSize: 10),),
                ],
              ),
              Column(
                children: [
                  Image.asset('assets/images/img_most_recent.png',
                    height: height * 0.13,
                  ),
                ],
              )
            ],
          ),
        ),
      ],
    );
  }

  Future<void> saveLastSura(
      {required String suraEnName, required String suraArName, required String numberOfVerses }) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('suraEnName', suraEnName);
    await prefs.setString('suraArName', suraArName);
    await prefs.setString('numberOfVerses', numberOfVerses);
    loadLastSura();
  }

  Future <Map<String, String>> getLastSura() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return {
      'suraEnName': prefs.getString('suraEnName') ?? '',
      'suraArName': prefs.getString('suraArName') ?? '',
      'numberOfVerses': prefs.getString('numberOfVerses') ?? '',
    };
  }

  loadLastSura() async {
    lastSura = await getLastSura();
    setState(() {

    });
  }
}
