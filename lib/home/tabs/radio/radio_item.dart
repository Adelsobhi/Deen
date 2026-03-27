
import 'package:flutter/material.dart';
import 'package:my_islamy/utils/app_colors.dart';
import 'package:my_islamy/utils/app_styles.dart';
import 'package:provider/provider.dart';

import '../../../provider/radio_provider.dart';

class RadioItem extends StatefulWidget {
  String name;
  String url;
RadioItem({required this.url,required this.name});
  @override
  State<RadioItem> createState() => _RadioItemState();
}

class _RadioItemState extends State<RadioItem> {
  bool isVolumeUp=true;
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<RadioProvider>(context);
    var height= MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return
      Container(
      margin: EdgeInsets.symmetric(vertical: height*0.008),
      padding: EdgeInsets.only(top: height*0.011),
      decoration:BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColors.primaryDark,
      ),
      child:
      Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// 🔹 العنوان
            Text(
              widget.name,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: height*0.013,),
            /// 🔹 Stack (الخلفية + الأزرار)
            Stack(
              alignment: Alignment.center,
              children: [
                /// 🎵 صورة الموجات
                Image.asset(
                  (provider.currentPlayUrl==widget.url && provider.isPlaying)
                      ? 'assets/images/img_radio_item_true.png'
                      : 'assets/images/img_radio_item_false.png',
                  fit: BoxFit.cover,
                ),

                /// 🔘 الأزرار
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    /// ▶️ Play / Pause

                    IconButton(
                      onPressed: () {
                        provider.play(widget.url);
                        print('press');
                      },
                      iconSize: 37,
                      icon:(provider.currentPlayUrl==widget.url && provider.isPlaying)? Icon(
                        Icons.pause,
                        color: Colors.black,
                      ):Icon(
                        Icons.play_arrow,
                        color: Colors.black,
                      ),
                    ),
                    IconButton(
                      iconSize: 27,

                      icon: Icon(
                        Icons.stop ,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        if(provider.currentPlayUrl==widget.url){
                          provider.stop();
                        }

                      },
                    ),


                    /// 🔊 Volume
                    IconButton(
                      iconSize: 27,
                      icon: Icon(
                        (isVolumeUp) ? Icons.volume_up : Icons.volume_off,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        provider.mute((provider.currentPlayUrl==widget.url &&isVolumeUp)  ? 0.0 : 2.0);
                        setState(() {
                          isVolumeUp = !isVolumeUp;
                        });
                      },
                    ),

                  ],
                ),
              ],
            ),
          ],
        ),

    );
  }
}
