package com.netice.berrak

import android.content.Intent
import android.os.Build
import android.os.Environment
import android.os.StatFs
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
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
                    else -> result.notImplemented()
                }
            }
    }
}
