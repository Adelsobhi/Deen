import 'package:flutter/material.dart';
import 'package:my_islamy/utils/app_colors.dart';
import 'package:my_islamy/model/sura_model.dart';
import 'package:my_islamy/utils/app_styles.dart';

class SuraListWidget extends StatelessWidget {
  SuraModel suraModel;
  int index;

  SuraListWidget({required this.suraModel, required this.index});


  @override
  Widget build(BuildContext context) {
    return Row(

      children: [
        Stack(
            alignment: Alignment.center,
            children: [
              Image.asset('assets/images/Vector.png'),
              Text('${index + 1}',
                style: TextStyle(color: AppColors.whiteColor),)


            ]
        ),
        SizedBox(width: 24,),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${suraModel.suraEnglishName}',
                        style: AppStyles.bold20White),
                    Text('${suraModel.numOfVerses} Verses',
                        style: AppStyles.bold20White),

                  ],
                ),
              ),
              Text('${suraModel.suraArabicName}',
                  style: AppStyles.bold16White)

            ],
          ),
        ),
      ],
    );
  }
}
