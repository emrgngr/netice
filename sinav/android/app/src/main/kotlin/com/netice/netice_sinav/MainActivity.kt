package com.netice.netice_sinav

import android.content.Intent
import com.ryanheise.audioservice.AudioServiceActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

// Podcast'in arka planda, kilit ekranında ve kulaklık düğmeleriyle
// çalışması için (audio_service). Ana ekran widget'ı verisi de buradan gelir.
class MainActivity : AudioServiceActivity() {
    private var channel: MethodChannel? = null

    /** Widget'tan açılışta gidilecek ekran ("hap"); Flutter bir kez okur. */
    private var hedef: String? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        hedef = intent?.getStringExtra("ac")
        val ch = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "netice_sinav/widget")
        channel = ch
        ch.setMethodCallHandler { call, result ->
            when (call.method) {
                "update" -> {
                    val json = call.argument<String>("data") ?: "{}"
                    getSharedPreferences(SinavWidget.PREFS, MODE_PRIVATE).edit().putString(SinavWidget.KEY, json).apply()
                    SinavWidget.updateAll(this)
                    result.success(null)
                }
                "hapKart" -> {
                    val json = call.argument<String>("data") ?: "{}"
                    getSharedPreferences(HapKartWidget.PREFS, MODE_PRIVATE).edit().putString(HapKartWidget.KEY, json).apply()
                    HapKartWidget.updateAll(this)
                    result.success(null)
                }
                "acilisHedefi" -> {
                    result.success(hedef)
                    hedef = null
                }
                else -> result.notImplemented()
            }
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        val h = intent.getStringExtra("ac") ?: return
        channel?.invokeMethod("ac", h)
    }
}
