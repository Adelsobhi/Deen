import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class RadioProvider extends ChangeNotifier {
  String? currentPlayUrl;
  bool isPlaying=false;
  AudioPlayer player = AudioPlayer();
  double currentVolume=2.0;
  // play
Future<void>  play(String url)async{
  if(currentPlayUrl==url){
    isPlaying? await player.pause():await player.resume();
    isPlaying= !isPlaying;
  }else{
    await player.stop();
    currentPlayUrl=url;
    await player.play(UrlSource(url)  ,volume:currentVolume );
    isPlaying=true;
  }
  notifyListeners();
  }
// stop
  Future<void> stop()async{
    await player.stop();
    currentPlayUrl=null;
    isPlaying=false;
    notifyListeners();
  }
// mute
  Future<void> mute(double volume)async{
    currentVolume=volume;
    await player.setVolume(volume);
    notifyListeners();

  }


}

