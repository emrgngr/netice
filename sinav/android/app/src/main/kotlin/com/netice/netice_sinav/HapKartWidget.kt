package com.netice.netice_sinav

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.graphics.Color
import android.view.View
import android.widget.RemoteViews
import org.json.JSONObject

/**
 * "Hap kartı" ana ekran widget'ı: hap kart çalışmasının bugünkü kartlarından
 * birini gösterir. Kart 30 dakikada bir kendiliğinden değişir; "Sonraki" ile
 * elle geçilir, "Göster" cevabı açar, karta dokununca uygulamada hap kart
 * çalışması açılır. Kart listesini uygulama her gün (ve ayar değişince) yeniler.
 */
class HapKartWidget : AppWidgetProvider() {
    companion object {
        const val PREFS = "netice_hap_widget"
        const val KEY = "data"
        const val ACTION_NEXT = "com.netice.hap.NEXT"
        const val ACTION_FLIP = "com.netice.hap.FLIP"
        private const val SLOT_MS = 30L * 60L * 1000L

        fun updateAll(context: Context) {
            val mgr = AppWidgetManager.getInstance(context)
            val ids = mgr.getAppWidgetIds(ComponentName(context, HapKartWidget::class.java))
            for (id in ids) render(context, mgr, id)
        }

        private fun color(hex: String?, fallback: Int): Int =
            try { if (hex.isNullOrEmpty()) fallback else Color.parseColor(hex) } catch (e: Exception) { fallback }

        private fun broadcast(context: Context, action: String, code: Int): PendingIntent {
            val i = Intent(context, HapKartWidget::class.java).setAction(action)
            return PendingIntent.getBroadcast(context, code, i, PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)
        }

        fun render(context: Context, mgr: AppWidgetManager, id: Int) {
            val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
            val v = RemoteViews(context.packageName, R.layout.hap_kart_widget)
            try {
                val d = JSONObject(prefs.getString(KEY, null) ?: "{}")
                if (d.optString("bg") == "kolluk") v.setInt(R.id.h_root, "setBackgroundResource", R.drawable.widget_bg_kolluk)
                val accent = color(d.optString("accent"), Color.parseColor("#5EEAD4"))
                v.setTextColor(R.id.h_title, accent)
                v.setTextColor(R.id.h_next, accent)
                v.setTextColor(R.id.h_flip, accent)
                v.setTextViewText(R.id.h_title, d.optString("title", "HAP KARTI") + " · " + d.optString("app", "Netice Sınav"))
                v.setTextViewText(R.id.h_next, d.optString("next", "Sonraki") + " ›")
                val cards = d.optJSONArray("cards")
                if (cards == null || cards.length() == 0) {
                    v.setTextViewText(R.id.h_topic, "")
                    v.setTextViewText(R.id.h_front, d.optString("empty", "Uygulamayı aç, hap kart çalışmasını başlat."))
                    v.setViewVisibility(R.id.h_back, View.GONE)
                    v.setViewVisibility(R.id.h_flip, View.GONE)
                    v.setTextViewText(R.id.h_count, "")
                } else {
                    // 30 dakikada bir kendiliğinden sıradaki kart.
                    val slot = System.currentTimeMillis() / SLOT_MS
                    var idx = prefs.getInt("idx", 0)
                    var open = prefs.getBoolean("open", false)
                    if (prefs.getLong("slot", -1L) != slot) {
                        if (prefs.getLong("slot", -1L) >= 0) idx++
                        open = false
                        prefs.edit().putLong("slot", slot).putInt("idx", idx).putBoolean("open", false).apply()
                    }
                    val n = cards.length()
                    val i = ((idx % n) + n) % n
                    val c = cards.getJSONObject(i)
                    val back = c.optString("b")
                    v.setTextViewText(R.id.h_topic, c.optString("t"))
                    v.setTextViewText(R.id.h_front, c.optString("f"))
                    v.setTextViewText(R.id.h_back, back)
                    v.setViewVisibility(R.id.h_back, if (open && back.isNotEmpty()) View.VISIBLE else View.GONE)
                    v.setViewVisibility(R.id.h_flip, if (back.isNotEmpty()) View.VISIBLE else View.GONE)
                    v.setTextViewText(R.id.h_flip, if (open) d.optString("hide", "Gizle") else d.optString("show", "Göster"))
                    v.setTextViewText(R.id.h_count, "${i + 1}/$n")
                }
            } catch (e: Exception) {
                v.setTextViewText(R.id.h_front, "Netice")
            }
            val open = Intent(context, MainActivity::class.java)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP)
                .putExtra("ac", "hap")
            val pi = PendingIntent.getActivity(context, 7, open, PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)
            v.setOnClickPendingIntent(R.id.h_card, pi)
            v.setOnClickPendingIntent(R.id.h_next, broadcast(context, ACTION_NEXT, 8))
            v.setOnClickPendingIntent(R.id.h_flip, broadcast(context, ACTION_FLIP, 9))
            mgr.updateAppWidget(id, v)
        }
    }

    override fun onUpdate(context: Context, mgr: AppWidgetManager, ids: IntArray) {
        for (id in ids) render(context, mgr, id)
    }

    override fun onReceive(context: Context, intent: Intent) {
        val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        when (intent.action) {
            ACTION_NEXT -> {
                prefs.edit().putInt("idx", prefs.getInt("idx", 0) + 1).putBoolean("open", false).apply()
                updateAll(context)
                return
            }
            ACTION_FLIP -> {
                prefs.edit().putBoolean("open", !prefs.getBoolean("open", false)).apply()
                updateAll(context)
                return
            }
        }
        super.onReceive(context, intent)
    }
}
