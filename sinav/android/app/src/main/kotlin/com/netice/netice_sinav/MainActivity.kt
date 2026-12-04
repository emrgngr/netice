package com.netice.netice_sinav

import com.ryanheise.audioservice.AudioServiceActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

// Podcast'in arka planda, kilit ekranında ve kulaklık düğmeleriyle
// çalışması için (audio_service). Ana ekran widget'ı verisi de buradan gelir.
class MainActivity : AudioServiceActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "netice_sinav/widget").setMethodCallHandler { call, result ->
            if (call.method == "update") {
                val json = call.argument<String>("data") ?: "{}"
                getSharedPreferences(SinavWidget.PREFS, MODE_PRIVATE).edit().putString(SinavWidget.KEY, json).apply()
                SinavWidget.updateAll(this)
                result.success(null)
            } else {
                result.notImplemented()
            }
        }
    }
}
