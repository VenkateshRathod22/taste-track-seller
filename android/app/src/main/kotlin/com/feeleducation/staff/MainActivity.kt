package com.feeleducation.staff

import android.annotation.SuppressLint
import android.app.NotificationManager
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.PowerManager
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * Device checks for a reliable new-order alarm (see
 * lib/core/device/alarm_readiness.dart): battery-optimisation exemption, so
 * Doze doesn't hold back the new-order push; the `order_alarm` channel's
 * state (muted or blocked = a silent alarm); full-screen alerts (Android 14+
 * can revoke them); shortcuts to the matching settings.
 *
 * The activity deliberately does not show over the lock screen: the alarm
 * notification's text is generic, and orders only show after unlocking.
 */
class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "isIgnoringBatteryOptimizations" -> result.success(isIgnoringBatteryOptimizations())
                "requestIgnoreBatteryOptimizations" -> result.success(requestIgnoreBatteryOptimizations())
                "openNotificationSettings" -> result.success(openNotificationSettings())
                "channelStatus" -> result.success(channelStatus(call.argument<String>("channel") ?: ALARM_CHANNEL))
                "openChannelSettings" -> result.success(openChannelSettings(call.argument<String>("channel") ?: ALARM_CHANNEL))
                "canUseFullScreenIntent" -> result.success(canUseFullScreenIntent())
                "openFullScreenIntentSettings" -> result.success(openFullScreenIntentSettings())
                else -> result.notImplemented()
            }
        }
    }

    private fun isIgnoringBatteryOptimizations(): Boolean {
        val power = getSystemService(Context.POWER_SERVICE) as? PowerManager ?: return true
        return power.isIgnoringBatteryOptimizations(packageName)
    }

    // Allowed for apps whose core job needs it (a shop waiting for orders
    // with the phone idle); the user still confirms in the system dialog.
    @SuppressLint("BatteryLife")
    private fun requestIgnoreBatteryOptimizations(): Boolean {
        if (isIgnoringBatteryOptimizations()) return true
        val direct = Intent(Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS, Uri.parse("package:$packageName"))
        return launch(direct) || launch(Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS))
    }

    private fun openNotificationSettings(): Boolean {
        val intent = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS).putExtra(Settings.EXTRA_APP_PACKAGE, packageName)
        } else {
            Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:$packageName"))
        }
        return launch(intent) || launch(Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:$packageName")))
    }

    /**
     * `ok`, `muted` (no sound / below heads-up importance), `blocked` (the
     * channel or all notifications off) or `unknown` (not created yet, or
     * Android < 8 where there are no channels).
     */
    private fun channelStatus(channelId: String): String {
        val manager = getSystemService(Context.NOTIFICATION_SERVICE) as? NotificationManager ?: return "unknown"
        if (!manager.areNotificationsEnabled()) return "blocked"
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return "ok"
        val channel = manager.getNotificationChannel(channelId) ?: return "unknown"
        return when {
            channel.importance == NotificationManager.IMPORTANCE_NONE -> "blocked"
            channel.importance < NotificationManager.IMPORTANCE_HIGH || channel.sound == null -> "muted"
            else -> "ok"
        }
    }

    private fun openChannelSettings(channelId: String): Boolean {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val intent = Intent(Settings.ACTION_CHANNEL_NOTIFICATION_SETTINGS)
                .putExtra(Settings.EXTRA_APP_PACKAGE, packageName)
                .putExtra(Settings.EXTRA_CHANNEL_ID, channelId)
            if (launch(intent)) return true
        }
        return openNotificationSettings()
    }

    private fun canUseFullScreenIntent(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.UPSIDE_DOWN_CAKE) return true
        val manager = getSystemService(Context.NOTIFICATION_SERVICE) as? NotificationManager ?: return true
        return manager.canUseFullScreenIntent()
    }

    private fun openFullScreenIntentSettings(): Boolean {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            val intent = Intent(Settings.ACTION_MANAGE_APP_USE_FULL_SCREEN_INTENT, Uri.parse("package:$packageName"))
            if (launch(intent)) return true
        }
        return openNotificationSettings()
    }

    private fun launch(intent: Intent): Boolean = try {
        startActivity(intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
        true
    } catch (e: Exception) {
        false
    }

    companion object {
        private const val CHANNEL = "rapidmart/seller_device"
        private const val ALARM_CHANNEL = "order_alarm"
    }
}
