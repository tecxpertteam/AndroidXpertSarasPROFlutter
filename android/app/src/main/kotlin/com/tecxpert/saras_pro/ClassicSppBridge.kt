package com.tecxpert.saras_pro

import android.bluetooth.BluetoothAdapter
import android.bluetooth.BluetoothSocket
import android.content.Context
import android.os.Handler
import android.os.Looper
import android.util.Log
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.InputStream
import java.io.OutputStream
import java.util.Date
import java.util.UUID
import java.util.concurrent.atomic.AtomicBoolean
import kotlin.concurrent.thread

/**
 * Classic RFCOMM SPP bridge for IoT MUX + slip printer
 * (native `ActivityMilkCollectionDashboard` / BLE dashboard printer).
 */
class ClassicSppBridge(
    @Suppress("UNUSED_PARAMETER") context: Context,
    messenger: BinaryMessenger,
) : MethodChannel.MethodCallHandler, EventChannel.StreamHandler {

    companion object {
        private const val METHOD = "com.tecxpert.saras_pro/bluetooth_spp"
        private const val EVENTS = "com.tecxpert.saras_pro/bluetooth_spp_lines"
        private val SPP_UUID: UUID =
            UUID.fromString("00001101-0000-1000-8000-00805F9B34FB")
        private const val TAG = "ClassicSpp"
    }

    private val methodChannel = MethodChannel(messenger, METHOD)
    private val eventChannel = EventChannel(messenger, EVENTS)
    private val mainHandler = Handler(Looper.getMainLooper())

    private var socketWeight: BluetoothSocket? = null
    private var inWeight: InputStream? = null
    private var outWeight: OutputStream? = null
    private var socketPrinter: BluetoothSocket? = null
    private var outPrinter: OutputStream? = null

    private var lineSink: EventChannel.EventSink? = null
    private val reading = AtomicBoolean(false)
    private val stopReader = AtomicBoolean(false)

    fun register() {
        methodChannel.setMethodCallHandler(this)
        eventChannel.setStreamHandler(this)
    }

    fun dispose() {
        stopReader.set(true)
        closeWeight()
        closePrinter()
        methodChannel.setMethodCallHandler(null)
        eventChannel.setStreamHandler(null)
    }

    override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
        lineSink = events
    }

    override fun onCancel(arguments: Any?) {
        lineSink = null
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "connectWeight" -> {
                val address = call.argument<String>("address")
                if (address.isNullOrEmpty()) {
                    result.error("BAD_ARGS", "address required", null)
                    return
                }
                val applyConfig = call.argument<Boolean>("applyConfig") ?: false
                @Suppress("UNCHECKED_CAST")
                val config =
                    (call.argument<Map<String, Any?>>("config") ?: emptyMap())
                        as Map<String, Any?>
                thread(name = "SppConnectWeight") {
                    try {
                        val ok = connectWeight(address, applyConfig, config)
                        mainHandler.post {
                            if (ok) result.success(true) else {
                                result.error("CONNECT_FAILED", "Weight MUX connect failed", null)
                            }
                        }
                    } catch (e: Exception) {
                        mainHandler.post {
                            result.error("CONNECT_FAILED", e.message, null)
                        }
                    }
                }
            }
            "disconnectWeight" -> {
                thread(name = "SppDisconnectWeight") {
                    closeWeight()
                    mainHandler.post { result.success(null) }
                }
            }
            "tareWeight" -> {
                thread(name = "SppTare") {
                    try {
                        outWeight?.write("T\r\n".toByteArray())
                        outWeight?.flush()
                        mainHandler.post { result.success(null) }
                    } catch (e: Exception) {
                        mainHandler.post {
                            result.error("TARE_FAILED", e.message, null)
                        }
                    }
                }
            }
            "connectPrinter" -> {
                val address = call.argument<String>("address")
                if (address.isNullOrEmpty()) {
                    result.error("BAD_ARGS", "address required", null)
                    return
                }
                thread(name = "SppConnectPrinter") {
                    try {
                        val ok = connectPrinter(address)
                        mainHandler.post {
                            if (ok) result.success(true) else {
                                result.error("CONNECT_FAILED", "Printer connect failed", null)
                            }
                        }
                    } catch (e: Exception) {
                        mainHandler.post {
                            result.error("CONNECT_FAILED", e.message, null)
                        }
                    }
                }
            }
            "disconnectPrinter" -> {
                thread(name = "SppDisconnectPrinter") {
                    closePrinter()
                    mainHandler.post { result.success(null) }
                }
            }
            "printSlip" -> {
                val mpName = call.argument<String>("mpName") ?: ""
                val mpCode = call.argument<String>("mpCode") ?: ""
                val weight = call.argument<String>("weight") ?: ""
                val fat = call.argument<String>("fat") ?: ""
                val snf = call.argument<String>("snf") ?: ""
                val rate = call.argument<String>("rate") ?: ""
                val amount = call.argument<String>("amount") ?: ""
                thread(name = "SppPrint") {
                    try {
                        printSlip(mpName, mpCode, weight, fat, snf, rate, amount)
                        mainHandler.post { result.success(null) }
                    } catch (e: Exception) {
                        mainHandler.post {
                            result.error("PRINT_FAILED", e.message, null)
                        }
                    }
                }
            }
            else -> result.notImplemented()
        }
    }

    private fun adapter(): BluetoothAdapter {
        return BluetoothAdapter.getDefaultAdapter()
            ?: throw IllegalStateException("Bluetooth not supported")
    }

    @Synchronized
    private fun connectWeight(
        address: String,
        applyConfig: Boolean,
        config: Map<String, Any?>,
    ): Boolean {
        if (socketWeight?.isConnected == true) {
            startReaderIfNeeded()
            return true
        }
        closeWeight()
        val adapter = adapter()
        try {
            adapter.cancelDiscovery()
        } catch (_: Exception) {
        }

        val device = adapter.getRemoteDevice(address)
        var socket: BluetoothSocket? = null
        try {
            val m = device.javaClass.getMethod(
                "createRfcommSocket",
                Int::class.javaPrimitiveType,
            )
            socket = m.invoke(device, 1) as BluetoothSocket
            Log.d(TAG, "Using createRfcommSocket(channel=1)")
        } catch (e: Exception) {
            Log.w(TAG, "Hidden RFCOMM failed: ${e.message}")
        }
        if (socket == null) {
            socket = device.createRfcommSocketToServiceRecord(SPP_UUID)
        }
        socket.connect()
        Thread.sleep(300)
        socketWeight = socket
        inWeight = socket.inputStream
        outWeight = socket.outputStream

        if (applyConfig) {
            configurePorts(config)
        } else {
            sendAuthOnly()
        }
        Thread.sleep(1000)
        startReaderIfNeeded()
        return true
    }

    private fun sendAuthOnly() {
        try {
            outWeight?.write("1234\r\n".toByteArray())
            outWeight?.flush()
            Thread.sleep(600)
        } catch (e: Exception) {
            Log.e(TAG, "Auth failed", e)
        }
    }

    private fun configurePorts(config: Map<String, Any?>) {
        fun send(cmd: String, delay: Long = 900) {
            Log.d(TAG, "CMD $cmd")
            outWeight?.write("$cmd\r\n".toByteArray())
            outWeight?.flush()
            Thread.sleep(delay)
        }
        fun str(key: String, fallback: String): String {
            val v = config[key]?.toString()
            return if (v.isNullOrBlank()) fallback else v
        }
        send("1234", 800)
        send("CMD", 800)
        send("BA:${str("analyzerBaud", "9600")}")
        send("PA:${mapParity(str("analyzerParity", "N"))}")
        send("SA:${str("analyzerStopBit", "1")}")
        send("DA:${str("analyzerDataBit", "8")}")
        send("BW:${str("weightBaud", "2400")}")
        send("PW:${mapParity(str("weightParity", "N"))}")
        send("SW:${str("weightStopBit", "1")}")
        send("DW:${str("weightDataBit", "8")}")
        Thread.sleep(1200)
        send("DATA", 1000)
    }

    private fun mapParity(value: String): String {
        return when (value.lowercase()) {
            "odd", "o" -> "O"
            "even", "e" -> "E"
            "mark", "m" -> "M"
            "space", "s" -> "S"
            else -> "N"
        }
    }

    private fun startReaderIfNeeded() {
        if (reading.getAndSet(true)) return
        stopReader.set(false)
        thread(name = "SppUnifiedReader") {
            val buffer = ByteArray(512)
            val sb = StringBuilder()
            try {
                while (!stopReader.get()) {
                    val input = inWeight
                    val socket = socketWeight
                    if (input == null || socket?.isConnected != true) {
                        Thread.sleep(400)
                        continue
                    }
                    try {
                        val n = input.read(buffer)
                        if (n > 0) {
                            sb.append(String(buffer, 0, n))
                            while (sb.contains("\n")) {
                                val idx = sb.indexOf("\n")
                                val line = sb.substring(0, idx).trim()
                                sb.delete(0, idx + 1)
                                if (line.isNotEmpty()) emitLine(line)
                            }
                        } else if (n < 0) {
                            break
                        }
                    } catch (e: Exception) {
                        Log.e(TAG, "Read lost: ${e.message}")
                        emitStatus("disconnected")
                        break
                    }
                }
            } finally {
                reading.set(false)
            }
        }
    }

    private fun emitLine(line: String) {
        mainHandler.post {
            lineSink?.success(mapOf("type" to "line", "data" to line))
        }
    }

    private fun emitStatus(status: String) {
        mainHandler.post {
            lineSink?.success(mapOf("type" to "status", "data" to status))
        }
    }

    @Synchronized
    private fun closeWeight() {
        stopReader.set(true)
        try {
            inWeight?.close()
        } catch (_: Exception) {
        }
        try {
            outWeight?.close()
        } catch (_: Exception) {
        }
        try {
            socketWeight?.close()
        } catch (_: Exception) {
        }
        inWeight = null
        outWeight = null
        socketWeight = null
        reading.set(false)
    }

    @Synchronized
    private fun connectPrinter(address: String): Boolean {
        if (socketPrinter?.isConnected == true) return true
        closePrinter()
        val adapter = adapter()
        try {
            adapter.cancelDiscovery()
        } catch (_: Exception) {
        }
        val device = adapter.getRemoteDevice(address)
        var socket: BluetoothSocket? = try {
            device.createRfcommSocketToServiceRecord(SPP_UUID)
        } catch (_: Exception) {
            null
        }
        if (socket == null) {
            socket = device.javaClass
                .getMethod(
                    "createInsecureRfcommSocketToServiceRecord",
                    UUID::class.java,
                )
                .invoke(device, SPP_UUID) as BluetoothSocket
        }
        socket.connect()
        socketPrinter = socket
        outPrinter = socket.outputStream
        return true
    }

    @Synchronized
    private fun closePrinter() {
        try {
            outPrinter?.close()
        } catch (_: Exception) {
        }
        try {
            socketPrinter?.close()
        } catch (_: Exception) {
        }
        outPrinter = null
        socketPrinter = null
    }

    private fun printSlip(
        mpName: String,
        mpCode: String,
        weight: String,
        fat: String,
        snf: String,
        rate: String,
        amount: String,
    ) {
        val out = outPrinter
        val socket = socketPrinter
        if (out == null || socket?.isConnected != true) {
            throw IllegalStateException("Printer not connected")
        }
        val esc = 0x1B.toByte()
        val billText = buildString {
            append("\n       MILK COLLECTION REPORT\n")
            append("-------------------------------\n")
            append("Date: ${Date()}\n")
            append("MP Name : $mpName\n")
            append("MP Code : $mpCode\n")
            append("-------------------------------\n")
            append("Weight  : $weight KG\n")
            append("FAT     : $fat%\n")
            append("SNF     : $snf%\n")
            append("-------------------------------\n")
            append("Rate : $rate\n")
            append("Total Amt : $amount\n")
            append("\n\n\n")
        }
        out.write(byteArrayOf(esc, 'a'.code.toByte(), 1))
        out.write(billText.toByteArray())
        out.flush()
    }
}
