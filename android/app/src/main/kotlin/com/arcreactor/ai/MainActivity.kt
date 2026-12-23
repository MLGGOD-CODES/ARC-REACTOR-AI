package com.arcreactor.ai

import android.media.AudioAttributes
import android.media.SoundPool
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val channelName = "com.arcreactor.ai/intro_sound"
    private var soundPool: SoundPool? = null
    private var powerUpSound = 0
    private var activeStream = 0
    private var muted = false
    private var soundLoaded = false
    private var playWhenLoaded = false

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        val attributes = AudioAttributes.Builder()
            .setUsage(AudioAttributes.USAGE_ASSISTANCE_SONIFICATION)
            .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
            .build()
        val pool = SoundPool.Builder()
            .setMaxStreams(1)
            .setAudioAttributes(attributes)
            .build()
        soundPool = pool
        pool.setOnLoadCompleteListener { _, sampleId, status ->
            if (sampleId == powerUpSound) {
                soundLoaded = status == 0
                if (soundLoaded && playWhenLoaded && !muted) {
                    playWhenLoaded = false
                    playSound()
                }
            }
        }
        powerUpSound = pool.load(this, R.raw.reactor_power_up, 1)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "setMuted" -> {
                        val newMuted = call.argument<Boolean>("muted")
                        if (newMuted == null) {
                            result.error("invalid_argument", "Expected a muted boolean.", null)
                        } else {
                            muted = newMuted
                            if (muted) {
                                playWhenLoaded = false
                                soundPool?.let { pool ->
                                    if (activeStream != 0) pool.stop(activeStream)
                                }
                                activeStream = 0
                            }
                            result.success(null)
                        }
                    }
                    "playPowerUp" -> {
                        if (muted) {
                            result.success(false)
                        } else if (powerUpSound == 0) {
                            result.error("sound_unavailable", "Power-up sound has not loaded.", null)
                        } else {
                            val poolForSound = soundPool
                            if (poolForSound == null) {
                                result.error("sound_unavailable", "Sound player is unavailable.", null)
                            } else {
                                if (soundLoaded) {
                                    playSound()
                                } else {
                                    playWhenLoaded = true
                                }
                                result.success(true)
                            }
                        }
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun playSound() {
        val pool = soundPool ?: return
        activeStream = pool.play(powerUpSound, 0.62f, 0.62f, 1, 0, 1.0f)
    }

    override fun onDestroy() {
        soundPool?.release()
        soundPool = null
        super.onDestroy()
    }
}
