package com.netice.netice_sinav

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.os.Build
import org.json.JSONObject
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Date
import java.util.Locale

/**
 * "Günün yarışı seni bekliyor": seçilen saatte günde tek bildirim. O gün
 * yarışıldıysa gelmez. Veriyi uygulama yazar (YarisHatirlatma.veri).
 */
class HatirlatmaReceiver : BroadcastReceiver() {
    override fun onReceive(c: Context, i: Intent) {
        if (i.action == CAL) goster(c) else MevzuatService.kur(c)
        planla(c)
    }

    private fun goster(c: Context) {
        val v = veri(c) ?: return
        val bugun = gun(Date())
        if (v.optString("bittiGun") == bugun || Bildirimler.prefs(c).getString(SON, "") == bugun) return
        val seri = v.optString("seriMetin")
        val metin = if (seri.isNotEmpty() && v.optString("seriGun") == bugun) seri else v.optString("metin")
        Bildirimler.goster(c, 41, "yaris", v.optString("kanalAdi"), v.optString("baslik"), metin, "yaris")
        Bildirimler.prefs(c).edit().putString(SON, bugun).apply()
    }

    companion object {
        private const val CAL = "com.netice.netice_sinav.YARIS_HATIRLAT"
        private const val VERI = "yaris"
        private const val SON = "yarisSon"

        private fun gun(d: Date) = SimpleDateFormat("yyyy-MM-dd", Locale.US).format(d)

        private fun veri(c: Context): JSONObject? = try {
            JSONObject(Bildirimler.prefs(c).getString(VERI, null) ?: "")
        } catch (_: Exception) {
            null
        }

        fun kur(c: Context, veri: Map<*, *>) {
            Bildirimler.prefs(c).edit().putString(VERI, JSONObject(veri).toString()).apply()
            planla(c)
        }

        /** Bir sonraki saate tek alarm kurar; kapalıysa bekleyeni siler. */
        fun planla(c: Context) {
            val am = c.getSystemService(AlarmManager::class.java) ?: return
            val pi = PendingIntent.getBroadcast(
                c, 41, Intent(c, HatirlatmaReceiver::class.java).setAction(CAL),
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
            )
            am.cancel(pi)
            val dk = veri(c)?.optInt("dakika", -1) ?: -1
            if (dk < 0) return
            val t = Calendar.getInstance().apply {
                set(Calendar.HOUR_OF_DAY, dk / 60)
                set(Calendar.MINUTE, dk % 60)
                set(Calendar.SECOND, 0)
                set(Calendar.MILLISECOND, 0)
                if (timeInMillis <= System.currentTimeMillis()) add(Calendar.DAY_OF_YEAR, 1)
            }
            // Dakikası dakikasına gerekmez: tam zamanlı alarm izni istenmez.
            if (Build.VERSION.SDK_INT >= 23) am.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, t.timeInMillis, pi)
            else am.set(AlarmManager.RTC_WAKEUP, t.timeInMillis, pi)
        }
    }
}
