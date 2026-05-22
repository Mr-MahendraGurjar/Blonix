package io.blonix.app

import android.content.ActivityNotFoundException
import android.content.Intent
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

class MainActivity : FlutterFragmentActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "blonix/share")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "shareImageToPackages" -> {
                        val filePath = call.argument<String>("filePath")
                        val text = call.argument<String>("text").orEmpty()
                        val subject = call.argument<String>("subject").orEmpty()
                        val packageNames =
                            call.argument<ArrayList<String>>("packages").orEmpty()

                        if (filePath.isNullOrBlank() || packageNames.isEmpty()) {
                            result.success(false)
                            return@setMethodCallHandler
                        }

                        val file = File(filePath)
                        if (!file.exists()) {
                            result.success(false)
                            return@setMethodCallHandler
                        }

                        val uri = FileProvider.getUriForFile(
                            this,
                            "${applicationContext.packageName}.fileprovider",
                            file
                        )

                        for (targetPackage in packageNames) {
                            val intent = Intent(Intent.ACTION_SEND).apply {
                                type = "image/png"
                                setPackage(targetPackage)
                                putExtra(Intent.EXTRA_STREAM, uri)
                                putExtra(Intent.EXTRA_TEXT, text)
                                putExtra(Intent.EXTRA_SUBJECT, subject)
                                addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                            }

                            try {
                                grantUriPermission(
                                    targetPackage,
                                    uri,
                                    Intent.FLAG_GRANT_READ_URI_PERMISSION
                                )
                                startActivity(intent)
                                result.success(true)
                                return@setMethodCallHandler
                            } catch (_: ActivityNotFoundException) {
                                continue
                            } catch (_: SecurityException) {
                                continue
                            }
                        }

                        result.success(false)
                    }

                    else -> result.notImplemented()
                }
            }
    }
}
