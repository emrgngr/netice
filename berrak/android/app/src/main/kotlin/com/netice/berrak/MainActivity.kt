package com.netice.berrak

import android.app.Activity
import android.app.ActivityManager
import android.app.AppOpsManager
import android.app.usage.StorageStatsManager
import android.app.usage.UsageStatsManager
import android.content.ActivityNotFoundException
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.ApplicationInfo
import android.content.pm.PackageManager
import android.graphics.Bitmap
import android.graphics.Canvas
import android.media.MediaMetadataRetriever
import android.net.Uri
import android.os.BatteryManager
import android.os.Build
import android.os.Environment
import android.os.Handler
import android.os.Looper
import android.os.Process
import android.os.StatFs
import android.os.SystemClock
import android.os.storage.StorageManager
import android.provider.DocumentsContract
import android.provider.DocumentsContract.Document
import android.provider.Settings
import android.view.WindowManager
import androidx.annotation.OptIn
import androidx.media3.common.MediaItem
import androidx.media3.common.MimeTypes
import androidx.media3.common.util.UnstableApi
import androidx.media3.effect.Presentation
import androidx.media3.transformer.Composition
import androidx.media3.transformer.DefaultEncoderFactory
import androidx.media3.transformer.EditedMediaItem
import androidx.media3.transformer.EditedMediaItemSequence
import androidx.media3.transformer.Effects
import androidx.media3.transformer.ExportException
import androidx.media3.transformer.ExportResult
import androidx.media3.transformer.ProgressHolder
import androidx.media3.transformer.Transformer
import androidx.media3.transformer.VideoEncoderSettings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.ByteArrayOutputStream
import java.io.File
import kotlin.concurrent.thread

@OptIn(UnstableApi::class)
class MainActivity : FlutterActivity() {
    private var shrinking: Pair<Transformer, MethodChannel.Result>? = null
    private var picking: MethodChannel.Result? = null
    private var removing: Pair<String, MethodChannel.Result>? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val channel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "netice/cihaz")
        channel.setMethodCallHandler { call, result ->
                when (call.method) {
                    "disk" -> {
                        val s = StatFs(Environment.getDataDirectory().path)
                        result.success(mapOf("total" to s.totalBytes, "free" to s.availableBytes,
                            "sdk" to Build.VERSION.SDK_INT))
                    }
                    "depolama" -> {
                        startActivity(Intent(Settings.ACTION_INTERNAL_STORAGE_SETTINGS))
                        result.success(true)
                    }
                    "belgeSec" -> pick(result)
                    "uygulamalar" -> thread {
                        val m = try { apps() } catch (_: Exception) { null }
                        runOnUiThread {
                            if (m == null) result.error("liste", "Uygulama listesi alınamadı.", null) else result.success(m)
                        }
                    }
                    "kaldir" -> uninstall(call.arguments as String, result)
                    "uygulamaBilgisi" -> open(Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS,
                        Uri.fromParts("package", call.arguments as String, null)), result)
                    "kullanimIzni" -> open(Intent(Settings.ACTION_USAGE_ACCESS_SETTINGS), result)
                    "durum" -> result.success(status())
                    "videoKucult" -> shrink(channel, Uri.parse(call.argument<String>("id")),
                        call.argument<String>("out")!!, call.argument<Int>("side")!!, call.argument<Int>("bitrate")!!, result)
                    "videoDurdur" -> {
                        stopShrink()
                        result.success(true)
                    }
                    "belgeSil" -> {
                        val ids = call.arguments<List<String>>() ?: emptyList()
                        thread {
                            val gone = ids.filter { id ->
                                try {
                                    DocumentsContract.deleteDocument(contentResolver, Uri.parse(id))
                                } catch (_: Exception) {
                                    false
                                }
                            }
                            runOnUiThread { result.success(gone) }
                        }
                    }
                    else -> result.notImplemented()
                }
            }
    }

    /** Videonun küçük bir kopyasını [out] dosyasına yazar; özgün videoya dokunmaz. */
    private fun shrink(channel: MethodChannel, uri: Uri, out: String, side: Int, bitrate: Int, result: MethodChannel.Result) {
        if (shrinking != null) return result.error("mesgul", "Başka bir video küçültülüyor.", null)
        val r = MediaMetadataRetriever()
        val height = try {
            r.setDataSource(this, uri)
            fun n(k: Int) = r.extractMetadata(k)?.toIntOrNull() ?: 0
            val w = n(MediaMetadataRetriever.METADATA_KEY_VIDEO_WIDTH)
            val h = n(MediaMetadataRetriever.METADATA_KEY_VIDEO_HEIGHT)
            val turned = n(MediaMetadataRetriever.METADATA_KEY_VIDEO_ROTATION) % 180 != 0
            val shown = if (turned) w else h
            val short = minOf(w, h)
            if (short <= 0) return result.error("video", "Video okunamadı.", null)
            // Kısa kenar [side] olur, video büyütülmez; kodlayıcı çift sayı ister.
            (if (short > side) (shown.toLong() * side / short).toInt() else shown) / 2 * 2
        } catch (_: Exception) {
            return result.error("video", "Video okunamadı.", null)
        } finally {
            r.release()
        }
        try {
            val t = Transformer.Builder(this)
                .setVideoMimeType(MimeTypes.VIDEO_H264)
                .setAudioMimeType(MimeTypes.AUDIO_AAC)
                .setEncoderFactory(DefaultEncoderFactory.Builder(this)
                    .setRequestedVideoEncoderSettings(VideoEncoderSettings.Builder().setBitrate(bitrate).build()).build())
                .addListener(object : Transformer.Listener {
                    override fun onCompleted(composition: Composition, exportResult: ExportResult) =
                        endShrink { it.success(true) }

                    override fun onError(composition: Composition, exportResult: ExportResult, exportException: ExportException) =
                        endShrink { it.error("video", "Bu video küçültülemedi (${exportException.errorCodeName}).", null) }
                })
                .build()
            val item = EditedMediaItem.Builder(MediaItem.fromUri(uri))
                .setEffects(Effects(emptyList(), listOf(Presentation.createForHeight(height)))).build()
            val job = Composition.Builder(EditedMediaItemSequence.Builder(item).build())
                .setHdrMode(Composition.HDR_MODE_TONE_MAP_HDR_TO_SDR_USING_OPEN_GL).build()
            shrinking = t to result
            window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
            t.start(job, out)
            val main = Handler(Looper.getMainLooper())
            val p = ProgressHolder()
            main.postDelayed(object : Runnable {
                override fun run() {
                    if (shrinking?.first !== t) return
                    if (t.getProgress(p) == Transformer.PROGRESS_STATE_AVAILABLE) channel.invokeMethod("ilerleme", p.progress / 100.0)
                    main.postDelayed(this, 400)
                }
            }, 400)
        } catch (_: Exception) {
            if (shrinking == null) result.error("video", "Bu video küçültülemedi.", null)
            else endShrink { it.error("video", "Bu video küçültülemedi.", null) }
        }
    }

    private fun endShrink(answer: (MethodChannel.Result) -> Unit) {
        val s = shrinking ?: return
        shrinking = null
        window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
        answer(s.second)
    }

    private fun stopShrink() {
        shrinking?.first?.cancel()
        endShrink { it.success(false) }
    }

    override fun onDestroy() {
        shrinking?.first?.cancel()
        shrinking = null
        super.onDestroy()
    }

    /** Telefonun kendi dosya penceresi. Uygulama yalnız burada seçilen dosyaları görür. */
    private fun pick(result: MethodChannel.Result) {
        picking?.success(emptyList<Any>())
        picking = null
        val i = Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType("*/*")
            .putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true)
            .putExtra(Intent.EXTRA_LOCAL_ONLY, true)
            .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION)
        if (Build.VERSION.SDK_INT >= 26) {
            i.putExtra(DocumentsContract.EXTRA_INITIAL_URI, DocumentsContract.buildDocumentUri(
                "com.android.externalstorage.documents", "primary:Download"))
        }
        try {
            picking = result
            startActivityForResult(i, PICK)
        } catch (_: ActivityNotFoundException) {
            picking = null
            result.error("pencere", "Bu telefonda dosya penceresi bulunamadı.", null)
        }
    }

    private fun open(i: Intent, result: MethodChannel.Result) = try {
        startActivity(i)
        result.success(true)
    } catch (_: ActivityNotFoundException) {
        result.error("ayar", "Bu ayar sayfası telefonunuzda açılamadı.", null)
    }

    private fun usageAccess(): Boolean {
        val ops = getSystemService(Context.APP_OPS_SERVICE) as AppOpsManager
        @Suppress("DEPRECATION")
        return ops.checkOpNoThrow(AppOpsManager.OPSTR_GET_USAGE_STATS, Process.myUid(), packageName) ==
            AppOpsManager.MODE_ALLOWED
    }

    /** Kullanıcının kurduğu, açılış simgesi olan uygulamalar. Liste telefondan çıkmaz. */
    private fun apps(): Map<String, Any> {
        val access = usageAccess()
        val pm = packageManager
        val used = HashMap<String, Long>()
        if (access) {
            val now = System.currentTimeMillis()
            val usage = getSystemService(Context.USAGE_STATS_SERVICE) as UsageStatsManager
            for (u in usage.queryUsageStats(UsageStatsManager.INTERVAL_YEARLY, now - 730L * 86400000, now) ?: emptyList()) {
                if (u.lastTimeUsed > (used[u.packageName] ?: 0L)) used[u.packageName] = u.lastTimeUsed
            }
        }
        val list = pm.queryIntentActivities(Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER), 0)
            .map { it.activityInfo.applicationInfo }.distinctBy { it.packageName }
            .filter { it.packageName != packageName && it.flags and ApplicationInfo.FLAG_SYSTEM == 0 }
            .mapNotNull { a ->
                try {
                    val i = mutableMapOf<String, Any>(
                        "id" to a.packageName,
                        "name" to pm.getApplicationLabel(a).toString(),
                        "size" to size(a, access),
                        "installed" to pm.getPackageInfo(a.packageName, 0).firstInstallTime,
                        "used" to (used[a.packageName] ?: 0L))
                    icon(a)?.let { i["icon"] = it }
                    i
                } catch (_: PackageManager.NameNotFoundException) {
                    null
                }
            }
        return mapOf("access" to access, "list" to list)
    }

    /** İzin varsa uygulama + verisi + önbelleği, yoksa yalnız kurulum dosyaları. */
    private fun size(a: ApplicationInfo, access: Boolean): Long {
        if (access && Build.VERSION.SDK_INT >= 26) {
            try {
                val s = (getSystemService(Context.STORAGE_STATS_SERVICE) as StorageStatsManager)
                    .queryStatsForPackage(StorageManager.UUID_DEFAULT, a.packageName, Process.myUserHandle())
                return s.appBytes + s.dataBytes
            } catch (_: Exception) {
            }
        }
        return File(a.sourceDir).length() + (a.splitSourceDirs?.sumOf { File(it).length() } ?: 0L)
    }

    private fun icon(a: ApplicationInfo): ByteArray? = try {
        val d = packageManager.getApplicationIcon(a)
        val b = Bitmap.createBitmap(96, 96, Bitmap.Config.ARGB_8888)
        d.setBounds(0, 0, 96, 96)
        d.draw(Canvas(b))
        ByteArrayOutputStream().also { b.compress(Bitmap.CompressFormat.PNG, 100, it) }.toByteArray()
    } catch (_: Exception) {
        null
    }

    private fun installed(id: String) = try {
        packageManager.getPackageInfo(id, 0)
        true
    } catch (_: PackageManager.NameNotFoundException) {
        false
    }

    /** Android'in kendi kaldırma penceresi; son sözü orada kullanıcı söyler. */
    private fun uninstall(id: String, result: MethodChannel.Result) {
        removing?.second?.success(false)
        removing = id to result
        @Suppress("DEPRECATION")
        val i = Intent(Intent.ACTION_UNINSTALL_PACKAGE, Uri.fromParts("package", id, null))
            .putExtra(Intent.EXTRA_RETURN_RESULT, true)
        try {
            startActivityForResult(i, REMOVE)
        } catch (_: Exception) {
            removing = null
            result.error("kaldir", "Kaldırma penceresi açılamadı.", null)
        }
    }

    private fun status(): Map<String, Any?> {
        val b = registerReceiver(null, IntentFilter(Intent.ACTION_BATTERY_CHANGED))
        val level = b?.getIntExtra(BatteryManager.EXTRA_LEVEL, -1) ?: -1
        val scale = b?.getIntExtra(BatteryManager.EXTRA_SCALE, -1) ?: -1
        val heat = b?.getIntExtra(BatteryManager.EXTRA_TEMPERATURE, 0) ?: 0
        val mem = ActivityManager.MemoryInfo()
        (getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager).getMemoryInfo(mem)
        val maker = Build.MANUFACTURER.replaceFirstChar { it.uppercase() }
        return mapOf(
            "model" to if (Build.MODEL.startsWith(maker, true)) Build.MODEL else "$maker ${Build.MODEL}",
            "system" to "Android ${Build.VERSION.RELEASE}",
            "battery" to if (level >= 0 && scale > 0) level * 100 / scale else null,
            "heat" to if (heat > 0) heat / 10.0 else null,
            "charging" to ((b?.getIntExtra(BatteryManager.EXTRA_PLUGGED, 0) ?: 0) != 0),
            "ram" to mem.totalMem, "ramFree" to mem.availMem,
            "up" to SystemClock.elapsedRealtime())
    }

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (requestCode == REMOVE) {
            removing?.let { (id, r) -> r.success(!installed(id)) }
            removing = null
            return
        }
        if (requestCode != PICK) {
            super.onActivityResult(requestCode, resultCode, data)
            return
        }
        val result = picking ?: return
        picking = null
        val uris = mutableListOf<Uri>()
        if (resultCode == Activity.RESULT_OK && data != null) {
            val clip = data.clipData
            if (clip != null) for (k in 0 until clip.itemCount) uris.add(clip.getItemAt(k).uri)
            else data.data?.let { uris.add(it) }
        }
        thread {
            val list = uris.mapNotNull { describe(it) }
            runOnUiThread { result.success(list) }
        }
    }

    private fun describe(uri: Uri): Map<String, Any>? = try {
        contentResolver.query(uri, arrayOf(Document.COLUMN_DISPLAY_NAME, Document.COLUMN_SIZE,
            Document.COLUMN_LAST_MODIFIED, Document.COLUMN_FLAGS), null, null, null)?.use { c ->
            if (!c.moveToFirst()) null
            else mapOf(
                "id" to uri.toString(),
                "name" to (c.getString(0) ?: "Adsız dosya"),
                "size" to c.getLong(1),
                "at" to c.getLong(2),
                "canDelete" to (c.getInt(3) and Document.FLAG_SUPPORTS_DELETE != 0))
        }
    } catch (_: Exception) {
        null
    }

    companion object {
        private const val PICK = 4107
        private const val REMOVE = 4108
    }
}
