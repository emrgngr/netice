package com.netice.netice_sinav

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.widget.RemoteViews
import org.json.JSONObject
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import java.util.TimeZone

/**
 * Ana ekran widget'ı: sınav geri sayımı, günün hap bilgisi, seri ve günlük
 * hedef halkası. Veriyi uygulama her kayıtta (MainActivity → SharedPreferences)
 * günceller; gün değişince geri sayım ve hap bilgisi uygulama açılmadan da yenilenir.
 */
class SinavWidget : AppWidgetProvider() {
    companion object {
        const val PREFS = "netice_sinav_widget"
        const val KEY = "data"

        fun updateAll(context: Context) {
            val mgr = AppWidgetManager.getInstance(context)
            val ids = mgr.getAppWidgetIds(ComponentName(context, SinavWidget::class.java))
            for (id in ids) render(context, mgr, id)
        }

        fun render(context: Context, mgr: AppWidgetManager, id: Int) {
            val raw = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getString(KEY, null)
            val v = RemoteViews(context.packageName, R.layout.sinav_widget)
            try {
                val d = JSONObject(raw ?: "{}")
                // Yerel gün numarası (1970'ten beri), minSdk 24'te java.time olmadan.
                val now = System.currentTimeMillis()
                val todayEpoch = (now + TimeZone.getDefault().getOffset(now)) / 86400000L
                val todayKey = SimpleDateFormat("yyyy-MM-dd", Locale.US).format(Date(now))
                val examDay = d.optLong("examEpochDay", -1)
                val left = if (examDay >= 0) maxOf(0L, examDay - todayEpoch) else -1L
                v.setTextViewText(R.id.w_exam, d.optString("exam", "Netice Sınav"))
                v.setTextViewText(R.id.w_days, if (left >= 0) left.toString() else "—")
                v.setTextViewText(R.id.w_days_label, d.optString("daysLabel", "gün"))
                val haps = d.optJSONArray("haps")
                if (haps != null && haps.length() > 0) {
                    val h = haps.getJSONObject((todayEpoch % haps.length()).toInt())
                    v.setTextViewText(R.id.w_hap_title, d.optString("hapLabel", "GÜNÜN HAP BİLGİSİ"))
                    v.setTextViewText(R.id.w_hap, h.optString("f") + "\n" + h.optString("b"))
                } else {
                    v.setTextViewText(R.id.w_hap_title, "")
                    v.setTextViewText(R.id.w_hap, d.optString("empty", "Uygulamayı aç, sınavını seç."))
                }
                val answered = if (d.optString("day") == todayKey) d.optInt("answered", 0) else 0
                val goal = maxOf(1, d.optInt("goal", 40))
                v.setTextViewText(R.id.w_streak, "🔥 " + d.optInt("streak", 0))
                v.setTextViewText(R.id.w_goal, "$answered/$goal")
                v.setProgressBar(R.id.w_ring, goal, minOf(answered, goal), false)
            } catch (e: Exception) {
                v.setTextViewText(R.id.w_hap, "Netice Sınav")
            }
            val open = Intent(context, MainActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            val pi = PendingIntent.getActivity(context, 0, open, PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)
            v.setOnClickPendingIntent(R.id.w_root, pi)
            mgr.updateAppWidget(id, v)
        }
    }

    override fun onUpdate(context: Context, mgr: AppWidgetManager, ids: IntArray) {
        for (id in ids) render(context, mgr, id)
    }
}
