package com.tecxpert.saras_pro

import android.app.Activity
import android.content.Intent
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val faceRdChannel = "com.tecxpert.saras_pro/face_rd"
    private val bluetoothChannel = "com.tecxpert.saras_pro/bluetooth"
    private val captureRequestCode = 1001
    private var pendingResult: MethodChannel.Result? = null
    private var classicSppBridge: ClassicSppBridge? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, faceRdChannel)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "captureFace" -> {
                        val pidOptions = call.argument<String>("pidOptions")
                        if (pidOptions.isNullOrEmpty()) {
                            result.error("BAD_ARGS", "pidOptions required", null)
                            return@setMethodCallHandler
                        }
                        if (pendingResult != null) {
                            result.error("BUSY", "Capture already in progress", null)
                            return@setMethodCallHandler
                        }
                        pendingResult = result
                        try {
                            val intent = Intent("in.gov.uidai.rdservice.face.CAPTURE")
                            intent.putExtra("request", pidOptions)
                            startActivityForResult(intent, captureRequestCode)
                        } catch (e: Exception) {
                            pendingResult = null
                            result.error(
                                "LAUNCH_FAILED",
                                e.message ?: "Unable to launch Face RD service",
                                null,
                            )
                        }
                    }
                    else -> result.notImplemented()
                }
            }
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, bluetoothChannel)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "openBluetoothSettings" -> {
                        try {
                            startActivity(Intent(Settings.ACTION_BLUETOOTH_SETTINGS))
                            result.success(null)
                        } catch (e: Exception) {
                            result.error(
                                "LAUNCH_FAILED",
                                e.message ?: "Unable to open Bluetooth settings",
                                null,
                            )
                        }
                    }
                    else -> result.notImplemented()
                }
            }
        classicSppBridge = ClassicSppBridge(
            this,
            flutterEngine.dartExecutor.binaryMessenger,
        ).also { it.register() }
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        classicSppBridge?.dispose()
        classicSppBridge = null
        super.cleanUpFlutterEngine(flutterEngine)
    }

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode != captureRequestCode) return
        val result = pendingResult ?: return
        pendingResult = null
        if (resultCode != Activity.RESULT_OK) {
            result.error("CANCELLED", "Face capture cancelled", null)
            return
        }
        val xml = data?.getStringExtra("response")
        if (xml.isNullOrEmpty()) {
            result.error("EMPTY", "No response from Face RD", null)
            return
        }
        result.success(xml)
    }
}
