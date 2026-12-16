import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/cupertino.dart';

class SoundManager {
  SoundManager._();

  static final AudioPlayer player = AudioPlayer()..setPlayerMode(PlayerMode.lowLatency);

  static Future<void> play(String asset) async{

  try {
    await player.stop();
    await player.play(AssetSource(asset));
  } catch (e) {
    debugPrint('Gagal memuat suara : $e');
  }    
  }
}