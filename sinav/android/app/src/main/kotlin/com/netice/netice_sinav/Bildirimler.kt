package com.netice.netice_sinav

import android.Manifest
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build

/** Yarış hatırlatması ile mevzuat değişikliği bildirimlerinin ortak kısmı. */
object Bildirimler {
    const val PREFS = "netice_bildirim"

    fun prefs(c: Context) = c.getSharedPreferences(PREFS, Context.MODE_PRIVATE)

    /** Android 13'ten önce ayrı izin yoktur; kullanıcı ayarlardan kapatmış olabilir. */
    fun izinli(c: Context): Boolean {
        if (Build.VERSION.SDK_INT >= 33 &&
            c.checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED
        ) return false
        val nm = c.getSystemService(NotificationManager::class.java) ?: return false
        return Build.VERSION.SDK_INT < 24 || nm.areNotificationsEnabled()
    }

    /** [hedef]: dokununca uygulamada açılacak ekran ("yaris", "mevzuat:kimlik"). */
    fun goster(c: Context, no: Int, kanal: String, kanalAdi: String, baslik: String, metin: String, hedef: String) {
        if (!izinli(c)) return
        val nm = c.getSystemService(NotificationManager::class.java) ?: return
        if (Build.VERSION.SDK_INT >= 26) {
            nm.createNotificationChannel(NotificationChannel(kanal, kanalAdi, NotificationManager.IMPORTANCE_DEFAULT))
        }
        val ac = Intent(c, MainActivity::class.java)
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_CLEAR_TOP)
            .putExtra("ac", hedef)
        val pi = PendingIntent.getActivity(c, no, ac, PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)
        @Suppress("DEPRECATION")
        val b = if (Build.VERSION.SDK_INT >= 26) Notification.Builder(c, kanal) else Notification.Builder(c)
        nm.notify(
            no,
            b.setSmallIcon(R.drawable.ic_bildirim)
                .setColor(0xFF0B7A5B.toInt())
                .setContentTitle(baslik)
                .setContentText(metin)
                .setStyle(Notification.BigTextStyle().bigText(metin))
                .setContentIntent(pi)
                .setAutoCancel(true)
                .build(),
        )
    }
}
