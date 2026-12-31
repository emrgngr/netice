package com.netice.berrak

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Environment
import android.os.StatFs
import android.provider.DocumentsContract
import android.provider.DocumentsContract.Document
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import kotlin.concurrent.thread

class MainActivity : FlutterActivity() {
    private var picking: MethodChannel.Result? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "netice/cihaz")
            .setMethodCallHandler { call, result ->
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

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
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
    }
}
