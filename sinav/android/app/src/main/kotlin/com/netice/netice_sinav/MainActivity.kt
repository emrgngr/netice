package com.netice.netice_sinav

import android.Manifest
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.provider.Settings
import com.ryanheise.audioservice.AudioServiceActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

// Podcast'in arka planda, kilit ekranında ve kulaklık düğmeleriyle
// çalışması için (audio_service). Ana ekran widget'ı verisi de buradan gelir.
class MainActivity : AudioServiceActivity() {
    private var channel: MethodChannel? = null

    /** İzin penceresinin cevabını bekleyen çağrı. */
    private var izinSonucu: MethodChannel.Result? = null

    /** Widget'tan ya da bildirimden açılışta gidilecek ekran; Flutter bir kez okur. */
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
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "netice_sinav/hatirlatma").setMethodCallHandler { call, result ->
            when (call.method) {
                "izinDurumu" -> result.success(Bildirimler.izinli(this))
                "izin" -> izinIste(result)
                "ayarAc" -> {
                    val ac = if (Build.VERSION.SDK_INT >= 26) {
                        Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS).putExtra(Settings.EXTRA_APP_PACKAGE, packageName)
                    } else {
                        Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.fromParts("package", packageName, null))
                    }
                    startActivity(ac)
                    result.success(null)
                }
                "kur" -> {
                    HatirlatmaReceiver.kur(applicationContext, call.arguments as? Map<*, *> ?: emptyMap<String, Any>())
                    result.success(null)
                }
                "mevzuatKur" -> {
                    MevzuatService.kur(applicationContext, call.arguments as? Map<*, *> ?: emptyMap<String, Any>())
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun izinIste(result: MethodChannel.Result) {
        if (Build.VERSION.SDK_INT < 33 || Bildirimler.izinli(this)) {
            result.success(Bildirimler.izinli(this))
            return
        }
        izinSonucu?.success(false)
        izinSonucu = result
        requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), IZIN)
    }

    override fun onRequestPermissionsResult(requestCode: Int, permissions: Array<out String>, grantResults: IntArray) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode != IZIN) return
        izinSonucu?.success(Bildirimler.izinli(this))
        izinSonucu = null
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        val h = intent.getStringExtra("ac") ?: return
        channel?.invokeMethod("ac", h)
    }

    companion object {
        private const val IZIN = 4100
    }
}
