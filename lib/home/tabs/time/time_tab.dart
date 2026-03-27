import 'package:auto_size_text/auto_size_text.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:my_islamy/model/azkar_model.dart';
import 'package:my_islamy/model/prayer_response_model.dart';
import 'package:my_islamy/utils/app_colors.dart';

import '../../../api/api_manager.dart';
import '../../../utils/app_styles.dart';

class TimeTab extends StatefulWidget {
  @override
  State<TimeTab> createState() => _TimeTabState();
}

class _TimeTabState extends State<TimeTab> {
  @override
  Widget build(BuildContext context) {
    List<String> hijriMonthsShort = [
      "Muh", // Muharram
      "Saf", // Safar
      "Rab", // Rabi Al-Awwal
      "Rth", // Rabi Al-Thani
      "Jum", // Jumada Al-Awwal
      "Jth", // Jumada Al-Thani
      "Raj", // Rajab
      "Sha", // Sha'ban
      "Ram", // Ramadan
      "Shw", // Shawwal
      "Dhu", // Dhul-Qi'dah
      "Hij", // Dhul-Hijjah
    ];
    List<String> gregorianMonthsShort = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec",
    ];
    var size=MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset('assets/images/upper_logo.png'),
            SizedBox(
              width: double.infinity,
              height:size.height*0.4,
              child: FutureBuilder(future: ApiManager.getPrayingData(), builder: (context,snapshot){
                if(snapshot.connectionState==ConnectionState.waiting){
                  return Center(child: CircularProgressIndicator(color: AppColors.primaryDark,),);
                }
                else if(snapshot.hasError){
                  return Center(child: Column(children: [
                    Text('Error',style: AppStyles.bold16White,),
                    Text(snapshot.error.toString(),style: AppStyles.medium16White,),
                    ElevatedButton(onPressed: (){
                      ApiManager.getPrayingData();
                      setState(() {

                      });

                    }, child: Text('Retry',style: AppStyles.bold16Black))


                  ],),);
                }
                PrayerResponseModel data = snapshot.data!;
                Map<String, dynamic> timings = data.data!.timings!.toJson();

                return Container(child:
                Stack(
                  alignment: Alignment.center,
                  children: [
                  Image.asset('assets/images/time_img_bg.png',fit: BoxFit.fill,),
                  Column(
                    children: [
                    Padding(
                      padding:  EdgeInsets.only(top:size.height*0.038 ,right: size.width*0.05,left: size.width*0.05),

                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                        Column(
                          children: [
                            Row(children: [
                              Text(data.data!.date!.gregorian!.day!,style: AppStyles.bold13White),
                              Text(
                                '- ${gregorianMonthsShort[data.data!.date!.gregorian!.month!.number! - 1]}',
                                style: AppStyles.bold13White,
                              )                            ],),
                            SingleChildScrollView(
                              child: Column(children: [
                                Text(data.data!.date!.gregorian!.year!,style: AppStyles.bold13White)

                              ],),
                            )


                        ],),
                          SingleChildScrollView(
                          child: Column(children: [
                            Text('Pray Time',style: AppStyles.bold18Black.copyWith(color: AppColors.blackBgColor)),
                            Text(data.data!.date!.gregorian!.weekday!.en!,
                                style: AppStyles.bold20Black)
                          ],),
                        ),
                          SingleChildScrollView(
                            child: Column(
                                children: [
                                  Row(children: [
                                    Text(data.data!.date!.hijri!.day!,style: AppStyles.bold13White),
                                    Text(
                                      '- ${hijriMonthsShort[data.data!.date!.hijri!.month!.number! - 1]}',
                                      style: AppStyles.bold13White,
                                    )                                ],),
                                  Column(children: [
                                    Text(data.data!.date!.hijri!.year!,style: AppStyles.bold13White)

                                  ],)


                                ],),
                          )
                      ],),
                    ),
                    SizedBox(height: size.height*0.01,),
                    CarouselSlider.builder(
                        itemCount: timings.length,
                        itemBuilder: (context,index,realIndex){
                          return SingleChildScrollView(
                            child: Container(
                              padding: EdgeInsets.all(10),
                              width: size.width*0.4,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                gradient:   LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      AppColors.blackColor,
                                      AppColors.primaryDark
                                    ]),

                              ),
                              child: SingleChildScrollView(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                  Text(timings.keys.elementAt(index),style: AppStyles.bold11White,),
                                  Text(to12HourFormat(timings.values.elementAt(index)),style: AppStyles.bold18White,textAlign: TextAlign.center,),

                                ],),
                              ),
                            ),
                          );},
                        options:CarouselOptions(
                          height: size.height*0.21,
                          viewportFraction: 0.25,
                          enlargeCenterPage: true,
                          enlargeFactor: 0.15,





                        ) )
                  ],)
                ],),);
              }),
            ),
            Text('Azkar Sabah',style: AppStyles.bold16White,),
            Divider(color: AppColors.primaryDark,endIndent: size.width*0.6,),

            FutureBuilder(future: AzkarModel.loadAzkarModel('أذكار الصباح'), 
                builder: (context,snapshot){
                  if(snapshot.connectionState==ConnectionState.waiting){
                    return Center(child: CircularProgressIndicator(color: AppColors.primaryDark,),);
                  }
                  else if(snapshot.hasError){
                    return Center(child: Column(children: [
                      Text('Error',style: AppStyles.bold16White,),
                      Text(snapshot.error.toString(),style: AppStyles.medium16White,),
                      ElevatedButton(onPressed: (){
                        AzkarModel.loadAzkarModel('أذكار الصباح');
                        setState(() {

                        });

                      }, child: Text('Retry',style: AppStyles.bold16Black))


                    ],),);
                  }
                  List<AzkarModel> data= snapshot.data!;
                  return SizedBox(height: 200,child:ListView.builder(scrollDirection: Axis.horizontal,
                      itemCount: data.length,
                      itemBuilder: (context,index){
                       return Container(
                         padding: EdgeInsets.all(10),
                         margin: EdgeInsets.all(12),
                         height: 200,width: 200,
                         decoration:BoxDecoration(
                           borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.primaryDark),
                           color: AppColors.blackColor,
                         ) ,child: SingleChildScrollView(child: AutoSizeText(data[index].zekr!,style: AppStyles.bold13White,)),);

                      }) ,);
            }),
            SizedBox(height: size.height*0.04,),
            Text('Azkar Massa',style: AppStyles.bold16White,),
            Divider(color: AppColors.primaryDark,endIndent: size.width*0.6,),
            FutureBuilder(future: AzkarModel.loadAzkarModel('أذكار المساء'),
                builder: (context,snapshot){
                  if(snapshot.connectionState==ConnectionState.waiting){
                    return Center(child: CircularProgressIndicator(color: AppColors.primaryDark,),);
                  }
                  else if(snapshot.hasError){
                    return Center(child: Column(children: [
                      Text('Error',style: AppStyles.bold16White,),
                      Text(snapshot.error.toString(),style: AppStyles.medium16White,),
                      ElevatedButton(onPressed: (){
                        AzkarModel.loadAzkarModel('أذكار المساء');
                        setState(() {

                        });

                      }, child: Text('Retry',style: AppStyles.bold16Black))


                    ],),);
                  }
                  List<AzkarModel> data= snapshot.data!;
                  return SizedBox(height: 200,child:ListView.builder(scrollDirection: Axis.horizontal,
                      itemCount: data.length,
                      itemBuilder: (context,index){
                        return Container(
                          padding: EdgeInsets.all(10),
                          margin: EdgeInsets.all(12),
                          height: 200,width: 200,
                          decoration:BoxDecoration(
                            borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.primaryDark),
                            color: AppColors.blackColor,
                          ) ,child: SingleChildScrollView(child: AutoSizeText(data[index].zekr!,style: AppStyles.bold13White,)),);

                      }) ,);
                }),
            Text('Post Prayer azkar',style: AppStyles.bold16White,),
            Divider(color: AppColors.primaryDark,endIndent: size.width*0.6,),
            FutureBuilder(future: AzkarModel.loadAzkarModel('أذكار بعد الصلاة'),
                builder: (context,snapshot){
                  if(snapshot.connectionState==ConnectionState.waiting){
                    return Center(child: CircularProgressIndicator(color: AppColors.primaryDark,),);
                  }
                  else if(snapshot.hasError){
                    return Center(child: Column(children: [
                      Text('Error',style: AppStyles.bold16White,),
                      Text(snapshot.error.toString(),style: AppStyles.medium16White,),
                      ElevatedButton(onPressed: (){
                        AzkarModel.loadAzkarModel('أذكار بعد الصلاة');
                        setState(() {

                        });

                      }, child: Text('Retry',style: AppStyles.bold16Black))


                    ],),);
                  }
                  List<AzkarModel> data= snapshot.data!;
                  return SizedBox(height: 200,child:ListView.builder(scrollDirection: Axis.horizontal,
                      itemCount: data.length,
                      itemBuilder: (context,index){
                        return Container(
                          padding: EdgeInsets.all(10),
                          margin: EdgeInsets.all(12),
                          height: 200,width: 200,
                          decoration:BoxDecoration(
                            borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.primaryDark),
                            color: AppColors.blackColor,
                          ) ,child: SingleChildScrollView(child: AutoSizeText(data[index].zekr!,style: AppStyles.bold13White,)),);

                      }) ,);
                })
        ],),
      ),
    );
  }
  String  to12HourFormat(String time) {
    DateTime dateTime = DateFormat("HH:mm").parse(time);
    return DateFormat("hh:mm a").format(dateTime);
  }

}
