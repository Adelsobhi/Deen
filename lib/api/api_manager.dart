import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:my_islamy/model/prayer_response_model.dart';
import 'package:my_islamy/model/radio_response_model.dart';

import '../model/reciters_response_model.dart';
class ApiManager{
 static Future<RadioResponseModel>  getRadioData()async{
   try{
  Uri uri =Uri.parse('https://www.mp3quran.net/api/v3/radios?language=ar');
   var response = await http.get(uri);
   var json = jsonDecode(response.body);
   return RadioResponseModel.fromJson(json);

      
   }catch(e){
     throw e;
   }
}
 static Future<RecitersResponseModel> getRecitersData()async{
   try{
     Uri uri =Uri.parse('https://www.mp3quran.net/api/v3/reciters?language=ar');
     var response = await http.get(uri);
     var json = jsonDecode(response.body);
     return RecitersResponseModel.fromJson(json);


   }catch(e){
     throw e;
   }
 }

 static Future<PrayerResponseModel> getPrayingData()async{
   try{
     var date =DateFormat("dd-MM-yyyy").format(DateTime.now()) ;
     Uri url = Uri.parse('https://api.aladhan.com/v1/timingsByCity/${date}?city=Damanhour&country=egypt');
     var response=await http.get(url);
     var json=jsonDecode(response.body);
     return PrayerResponseModel.fromJson(json);
   }catch(e){
     throw e;
   }
 }

}