import 'dart:convert';

import 'package:flutter/services.dart';

/// zekr : "أَعُوذُ بِاللهِ مِنْ الشَّيْطَانِ الرَّجِيمِ 'الله لا إلـه إلا هو الحي القيوم لا تأخذه سنة ولا نوم له ما في السماوات وما في الأرض من ذا الذي يشفع عنده إلا بإذنه يعلم ما بين أيديهم وما خلفهم ولا يحيطون بشيء من علمه إلا بما شاء وسع كرسيه السماوات والأرض ولا يؤوده حفظهما وهو العلي العظيم' -آية الكرسي,البقرة ,255."
/// repeat : 1
/// bless : "من قالها حين يصبح أجير من الجن حتى يمسى ومن قالها حين يمسى أجير من الجن حتى يصبح."

class AzkarModel {
  AzkarModel({
      this.zekr, 
      this.repeat, 
      this.bless,});

  AzkarModel.fromJson(dynamic json) {
    zekr = json['zekr'];
    repeat = json['repeat'];
    bless = json['bless'];
  }
  String? zekr;
  int? repeat;
  String? bless;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['zekr'] = zekr;
    map['repeat'] = repeat;
    map['bless'] = bless;
    return map;
  }
  static Future<List<AzkarModel>> loadAzkarModel(String azkarType) async {
    var jsonContent = jsonDecode(
        await rootBundle.loadString('assets/files/azkar/azkar_sabah.json'));

    if (jsonContent[azkarType] is List) {
      List<dynamic> azkarJsonList = jsonContent[azkarType];
      List<AzkarModel> azkarList =
      azkarJsonList.map((e) => AzkarModel.fromJson(e)).toList();
      return azkarList;
    } else {
      throw Exception('Invalid JSON format');
    }
  }


}