package com.pixoplay.pregnancy_tracker // ← change this to your actual package name

import android.media.MediaScannerConnection
import android.os.Bundle
import androidx.annotation.NonNull
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

class MainActivity: FlutterActivity() {
    private val CHANNEL = "com.smartwallpapers.gallery.refresh"

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
            call, result ->
            if (call.method == "refresh") {
                val filePath = call.argument<String>("path")
                if (filePath != null) {
                    MediaScannerConnection.scanFile(
                        applicationContext,
                        arrayOf(filePath),
                        null,
                        null
                    )
                    result.success(true)
                } else {
                    result.error("INVALID_ARGUMENT", "Missing file path", null)
                }
            } else {
                result.notImplemented()
            }
        }
    }
}
