package com.hamid.ir_smart_remote

import android.content.Context
import android.hardware.ConsumerIrManager
import android.os.Build
import androidx.annotation.NonNull
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {
    private val CHANNEL = "com.hamid.ir_smart_remote/ir_blaster"
    private var irManager: ConsumerIrManager? = null

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        irManager = getSystemService(Context.CONSUMER_IR_SERVICE) as? ConsumerIrManager

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
                call, result ->
            when (call.method) {
                "hasIRBlaster" -> {
                    result.success(hasIRBlaster())
                }
                "transmit" -> {
                    val frequency = call.argument<Int>("frequency") ?: 38000
                    val pattern = call.argument<List<Int>>("pattern") ?: listOf()
                    val success = transmitIRSignal(frequency, pattern.toIntArray())
                    result.success(success)
                }
                "learnSignal" -> {
                    result.error("UNAVAILABLE", "IR learning not implemented", null)
                }
                else -> {
                    result.notImplemented()
                }
            }
        }
    }

    private fun hasIRBlaster(): Boolean {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.KITKAT) {
            irManager?.hasIrEmitter() ?: false
        } else {
            false
        }
    }

    private fun transmitIRSignal(frequency: Int, pattern: IntArray): Boolean {
        return try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.KITKAT) {
                irManager?.transmit(frequency, pattern)
                true
            } else {
                false
            }
        } catch (e: Exception) {
            e.printStackTrace()
            false
        }
    }
}