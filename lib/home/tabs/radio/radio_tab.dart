import 'package:flutter/material.dart';
import 'package:my_islamy/api/api_manager.dart';
import 'package:my_islamy/home/tabs/radio/radio_item.dart';
import 'package:my_islamy/model/radio_response_model.dart';
import 'package:my_islamy/utils/app_colors.dart';
import 'package:my_islamy/utils/app_styles.dart';

import '../../../model/reciters_response_model.dart';

class RadioTab extends StatefulWidget {
  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  @override
  Widget build(BuildContext context) {
    var height =  MediaQuery.of(context).size.height;

    return  DefaultTabController(
        length: 2,
        child:
        Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
        Image.asset('assets/images/upper_logo.png',height: height*0.25,),
          Container(
            height: 40,
          decoration:
          BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color:Color(0xb3202020),
          ),
          child: TabBar(
              labelStyle: AppStyles.bold16Black,
              labelPadding: EdgeInsets.symmetric(horizontal: 0),
              indicatorColor: Color(0xb3202440),
              unselectedLabelColor: AppColors.whiteColor,

              labelColor: AppColors.blackColor,
              dividerHeight: 0,
              indicatorSize: TabBarIndicatorSize.label,
              unselectedLabelStyle: AppStyles.medium16White,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: AppColors.primaryDark,
              ),


              tabs: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                  ),width: double.infinity,
                  child: Tab(text: 'Radio')), Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
        ),width: double.infinity,
        child: Tab(text: 'Reciters'))]),),
          Expanded(child: TabBarView(children: [
            FutureBuilder<RadioResponseModel>(
                future: ApiManager.getRadioData(), builder: (context,snapshot){
              if(snapshot.connectionState==ConnectionState.waiting){
                return Center(child:CircularProgressIndicator(color: AppColors.primaryDark,) ,);
              }
              else if(snapshot.hasError){
                return Center(child: Column(children: [
                  Text('Error',style: AppStyles.bold16White,),
                  Text(snapshot.error.toString(),style: AppStyles.medium16White,),
                  ElevatedButton(onPressed: (){
                    ApiManager.getRadioData();
                    setState(() {

                    });

                  }, child: Text('Retry',style: AppStyles.bold16Black))


                ],),);
              }
              RadioResponseModel data= snapshot.data!;

              return

                ListView.builder(itemBuilder: (context,index){
                  return RadioItem(name: data.radios![index].name??'', url: data.radios![index].url??'',);
                },itemCount: data.radios!.length,);

            }),
            FutureBuilder<RecitersResponseModel>(
                future: ApiManager.getRecitersData(), builder: (context,snapshot){
              if(snapshot.connectionState==ConnectionState.waiting){
                return Center(child:CircularProgressIndicator(color: AppColors.primaryDark,) ,);
              }
              else if(snapshot.hasError){
                return Center(child: Column(children: [
                  Text('Error',style: AppStyles.bold16White,),
                  Text(snapshot.error.toString(),style: AppStyles.medium16White,),
                  ElevatedButton(onPressed: (){
                    ApiManager.getRecitersData();
                    setState(() {

                    });

                  }, child: Text('Retry',style: AppStyles.bold16Black))


                ],),);
              }
              RecitersResponseModel data= snapshot.data!;

              return

                ListView.builder(itemBuilder: (context,index){
                  return RadioItem(name: data.reciters![index].name??'',
                      url: "${data.reciters![index].moshaf![0].server}100.mp3");
                },itemCount: data.reciters!.length,);

            }),

          ]))

      ],),
    ));
  }
}
