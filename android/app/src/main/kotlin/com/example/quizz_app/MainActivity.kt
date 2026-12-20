package com.example.quizz_app

import android.app.ActivityManager
import android.content.Context
import android.content.res.Configuration
import android.media.AudioManager
import android.os.Build
import android.view.KeyEvent
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var kanal: MethodChannel? = null
    private var alarmAktif = false
    private var volumeAwal: Int? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        kanal = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "quizz_app/keamanan")
        kanal?.setMethodCallHandler { call, result ->
            when (call.method) {
                "aktifkanLayarAman" -> {
                    aturPengamanan(true)
                    result.success(null)
                }
                "matikanLayarAman" -> {
                    aturPengamanan(false)
                    result.success(null)
                }
                "cekSplitScreen" -> result.success(
                    Build.VERSION.SDK_INT >= Build.VERSION_CODES.N && isInMultiWindowMode
                )
                "mulaiPin" -> {
                    if (!sedangDipin()) startLockTask()
                    result.success(null)
                }
                "lepasPin" -> {
                    if (sedangDipin()) stopLockTask()
                    result.success(null)
                }
                "sedangDipin" -> result.success(sedangDipin())
                "aturAlarm" -> {
                    aturAlarm(call.arguments == true)
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun aturPengamanan(aktif: Boolean) {
        // KEEP_SCREEN_ON: layar tidak mati sendiri saat siswa lama membaca soal.
        val tanda = WindowManager.LayoutParams.FLAG_SECURE or
            WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON

        if (aktif) window.addFlags(tanda) else window.clearFlags(tanda)

        window.decorView.filterTouchesWhenObscured = aktif

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            window.setHideOverlayWindows(aktif)
        }
    }

    @Suppress("DEPRECATION")
    private fun sedangDipin(): Boolean {
        val am = getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            am.lockTaskModeState != ActivityManager.LOCK_TASK_MODE_NONE
        } else {
            am.isInLockTaskMode
        }
    }

    // Volume alarm dinaikkan penuh, lalu dikembalikan setelah alarm mati.
    private fun aturAlarm(aktif: Boolean) {
        alarmAktif = aktif
        val audio = getSystemService(Context.AUDIO_SERVICE) as AudioManager
        val aliran = AudioManager.STREAM_ALARM
        try {
            if (aktif) {
                if (volumeAwal == null) volumeAwal = audio.getStreamVolume(aliran)
                audio.setStreamVolume(aliran, audio.getStreamMaxVolume(aliran), 0)
            } else {
                volumeAwal?.let { audio.setStreamVolume(aliran, it, 0) }
                volumeAwal = null
            }
        } catch (e: SecurityException) {
            // Sebagian HP menolak saat mode Jangan Ganggu aktif.
        }
    }

    // Tombol volume diabaikan selama alarm berbunyi.
    override fun dispatchKeyEvent(event: KeyEvent): Boolean {
        val tombolVolume = event.keyCode == KeyEvent.KEYCODE_VOLUME_UP ||
            event.keyCode == KeyEvent.KEYCODE_VOLUME_DOWN ||
            event.keyCode == KeyEvent.KEYCODE_VOLUME_MUTE
        if (alarmAktif && tombolVolume) return true
        return super.dispatchKeyEvent(event)
    }

    override fun onWindowFocusChanged(hasFocus: Boolean) {
        super.onWindowFocusChanged(hasFocus)
        kanal?.invokeMethod("fokusBerubah", hasFocus)
    }

    override fun onMultiWindowModeChanged(isInMultiWindowMode: Boolean, newConfig: Configuration) {
        super.onMultiWindowModeChanged(isInMultiWindowMode, newConfig)
        kanal?.invokeMethod("splitBerubah", isInMultiWindowMode)
    }
}
