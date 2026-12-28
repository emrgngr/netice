package com.netice.netice_sinav

import android.app.job.JobInfo
import android.app.job.JobParameters
import android.app.job.JobScheduler
import android.app.job.JobService
import android.content.ComponentName
import android.content.Context
import org.json.JSONArray
import org.json.JSONObject
import java.net.HttpURLConnection
import java.net.URL
import kotlin.concurrent.thread

/**
 * Mevzuat değişikliği listesini günde birkaç kez okur. Kullanıcının
 * konularında daha önce görülmemiş bir değişiklik varsa kısa bildirim çıkarır;
 * dokununca uygulamada o değişiklik açılır. Hangi konuların izlendiğini
 * uygulama yazar (MevzuatBildirim.veri). Sunucuya hiçbir bilgi gönderilmez.
 */
class MevzuatService : JobService() {
    @Volatile private var durdu = false

    override fun onStartJob(p: JobParameters): Boolean {
        thread {
            val oldu = try {
                denetle()
                true
            } catch (_: Exception) {
                false
            }
            if (!durdu) jobFinished(p, !oldu)
        }
        return true
    }

    override fun onStopJob(p: JobParameters): Boolean {
        durdu = true
        return true
    }

    private fun denetle() {
        val v = veri(this) ?: return
        if (!v.optBoolean("acik")) return
        val con = URL(v.getString("adres")).openConnection() as HttpURLConnection
        con.connectTimeout = 15000
        con.readTimeout = 15000
        val govde = try {
            if (con.responseCode != 200) return
            con.inputStream.bufferedReader().use { it.readText() }
        } finally {
            con.disconnect()
        }
        val liste = JSONObject(govde).optJSONArray("degisiklikler") ?: return
        val konular = kume(v.optJSONArray("konular"))
        val prefs = Bildirimler.prefs(this)
        val bilinen = kume(v.optJSONArray("bilinen")) + (prefs.getStringSet(HABER, null) ?: emptySet())
        val yeni = (0 until liste.length()).mapNotNull { liste.optJSONObject(it) }.filter { d ->
            val k = kume(d.optJSONArray("konular"))
            d.optString("id").isNotEmpty() && d.optString("id") !in bilinen &&
                v.optString("uygulama") in kume(d.optJSONArray("uygulamalar")) &&
                (k.isEmpty() || k.any { it in konular })
        }
        // İzin yoksa "haber verildi" sayılmaz; izin açılınca bir sonraki denetimde bildirilir.
        if (yeni.isEmpty() || durdu || !Bildirimler.izinli(this)) return
        val ilk = yeni.first()
        val tek = yeni.size == 1
        Bildirimler.goster(
            this, 42, "mevzuat", v.optString("kanalAdi"), v.optString("baslik"),
            if (tek) ilk.optString("kisa").ifEmpty { ilk.optString("baslik") } else v.optString("cokMetin"),
            "mevzuat:" + if (tek) ilk.optString("id") else "",
        )
        prefs.edit().putStringSet(HABER, (prefs.getStringSet(HABER, null) ?: emptySet()) + yeni.map { it.optString("id") }).apply()
    }

    companion object {
        private const val VERI = "mevzuat"
        private const val HABER = "mevzuatHaber"
        private const val IS = 4201

        private fun kume(a: JSONArray?): Set<String> = if (a == null) emptySet() else (0 until a.length()).map { a.optString(it) }.toSet()

        private fun veri(c: Context): JSONObject? = try {
            JSONObject(Bildirimler.prefs(c).getString(VERI, null) ?: "")
        } catch (_: Exception) {
            null
        }

        fun kur(c: Context, veri: Map<*, *>) {
            Bildirimler.prefs(c).edit().putString(VERI, JSONObject(veri).toString()).apply()
            kur(c)
        }

        /** Altı saatte bir, yalnız internet varken. Aynı iş zaten kuruluysa sayacı sıfırlanmaz. */
        fun kur(c: Context) {
            val js = c.getSystemService(JobScheduler::class.java) ?: return
            if (veri(c)?.optBoolean("acik") != true) {
                js.cancel(IS)
                return
            }
            if (js.allPendingJobs.any { it.id == IS }) return
            js.schedule(
                JobInfo.Builder(IS, ComponentName(c, MevzuatService::class.java))
                    .setPeriodic(6 * 60 * 60 * 1000L)
                    .setRequiredNetworkType(JobInfo.NETWORK_TYPE_ANY)
                    .setPersisted(true)
                    .build(),
            )
        }
    }
}
