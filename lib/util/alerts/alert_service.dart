import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';
import 'package:sound_mode/sound_mode.dart';
import 'package:sound_mode/utils/ringer_mode_statuses.dart';
import 'package:vibration/vibration.dart';

class AlertService {
  AlertService._();
  static final AlertService instance = AlertService._();

  final AudioPlayer _peringatan = AudioPlayer();
  final AudioPlayer _terkunci = AudioPlayer();

  Future<void> bunyiPeringatan() => _mainkan(
        player: _peringatan,
        asset: 'sounds/peringatan.mp3',
        getarMs: 250,
      );

  Future<void> bunyiTerkunci() => _mainkan(
        player: _terkunci,
        asset: 'sounds/terkunci.mp3',
        getarMs: 700,
      );

  Future<void> _mainkan({
    required AudioPlayer player,
    required String asset,
    required int getarMs,
  }) async {
    final mode = await _modeHp();

    if (mode == RingerModeStatus.silent) {
      await _getar(getarMs ~/ 2);
      return;
    }

    if (mode == RingerModeStatus.vibrate) {
      await _getar(getarMs);
      return;
    }

    // normal / unknown: bunyi + getar
    await _getar(getarMs);
    try {
      await player.stop();
      await player.play(AssetSource(asset));
    } catch (_) {
      try {
        await HapticFeedback.mediumImpact();
      } catch (_) {}
    }
  }

  Future<RingerModeStatus?> _modeHp() async {
    try {
      return await SoundMode.ringerModeStatus;
    } catch (_) {
      return null; // anggap normal
    }
  }

  Future<void> _getar(int ms) async {
    try {
      final hasVibrator = await Vibration.hasVibrator();
      if (hasVibrator == true) {
        await Vibration.vibrate(duration: ms);
        return;
      }
    } catch (_) {}
    try {
      await HapticFeedback.mediumImpact();
    } catch (_) {}
  }

  Future<void> dispose() async {
    await _peringatan.dispose();
    await _terkunci.dispose();
  }
}
