import 'package:flutter/material.dart';

import '../../../model/hadeth_model.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';

class HadethDetalsScreen extends StatelessWidget {
  static const String routeName = 'hadeth_details';

  @override
  Widget build(BuildContext context) {
    var args = ModalRoute.of(context)!.settings.arguments as HadethModel;
    return Scaffold(
      appBar: AppBar(title: Text('')),
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          Container(
            color: AppColors.blackColor,
            child: Image.asset(
              'assets/images/detals_bg.png',
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.fill,
            ),
          ),
          Column(
            children: [
              SizedBox(height: 17),
              Text(args.title, style: AppStyles.bold24Primary),
              SizedBox(height: 17),
              Expanded(
                child: ListView.builder(
                  itemBuilder: (context, index) {
                    return Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 15,
                      ),
                      margin: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                      child: Text(
                        args.content[index],
                        style: AppStyles.bold20Primary,
                        textAlign: TextAlign.center,
                      ),
                    );
                  },
                  itemCount: args.content.length,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
