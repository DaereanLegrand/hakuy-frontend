package com.qallariy.hakuy

import android.content.pm.ApplicationInfo
import android.os.Build
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

// [ALLC-SEC-001] Device-integrity probe used by the AlleyCat anti-cheat gate.
//
// These are CLIENT signals only — the database remains the authority (see the
// server-side kinematic checks in the AlleyCat RPC migration). The report is
// consumed by LocationIntegrityService, which forbids AlleyCat participation
// for mock/emulated/rooted devices in PROD builds.
class MainActivity : FlutterActivity() {
    private val integrityChannel = "com.qallariy.hakuy/integrity"

    // Known mock-location / fake-GPS packages. Presence is a strong signal even
    // when the mock provider is momentarily inactive. Keep in sync with the
    // <queries> block in AndroidManifest.xml (package visibility).
    private val mockLocationPackages = listOf(
        "com.lexa.fakegps",
        "com.lexa.fakegpspro",
        "com.blogspot.newapphorizons.fakegps",
        "com.fakegps.mock",
        "com.fakegps.mocklocation",
        "com.theappninjas.fakegpsjoystick",
        "com.theappninjas.fake.gps",
        "com.incorporateapps.fakegps.fre",
        "com.evezz.fakegps",
        "com.rosteam.gpsemulator",
        "com.gsmartstudio.fakegps",
        "com.arytan.fakegps",
        "com.djez.fakegps",
        "ru.gavrikov.mocklocations",
        "com.mock.location.gps",
        "com.paolodepalma.fakegps",
        "com.vicmns.fakegps",
        "com.gps.faker",
        "com.mockgps",
        "com.mypapit.mobile.myposition",
        "com.ninestars.dev.gpssimulator",
    )

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, integrityChannel)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getIntegrityReport" -> result.success(integrityReport())
                    else -> result.notImplemented()
                }
            }
    }

    private fun integrityReport(): Map<String, Any> {
        val report = HashMap<String, Any>()
        report["platform"] = "android"
        report["isEmulator"] = isEmulator()
        report["isRooted"] = isRooted()
        report["isMockLocationAllowed"] = isMockLocationAllowed()
        report["isDeveloperOptionsEnabled"] = isDeveloperOptionsEnabled()
        report["isAdbEnabled"] = isAdbEnabled()
        report["isDebuggable"] = isDebuggable()
        report["isFromPlayStore"] = isInstalledFromPlayStore()
        report["mockLocationApps"] = installedMockApps()
        return report
    }

    // ── Emulator ────────────────────────────────────────────────
    private fun isEmulator(): Boolean {
        val fp = Build.FINGERPRINT ?: ""
        val model = Build.MODEL ?: ""
        val product = Build.PRODUCT ?: ""
        val hardware = Build.HARDWARE ?: ""
        val manufacturer = Build.MANUFACTURER ?: ""
        val brand = Build.BRAND ?: ""
        val device = Build.DEVICE ?: ""
        return fp.startsWith("generic") ||
            fp.startsWith("unknown") ||
            fp.contains("test-keys") ||
            model.contains("google_sdk", ignoreCase = true) ||
            model.contains("Emulator", ignoreCase = true) ||
            model.contains("Android SDK built for x86", ignoreCase = true) ||
            model.contains("WayDroid", ignoreCase = true) ||
            model.contains("droid4x", ignoreCase = true) ||
            manufacturer.contains("Genymotion", ignoreCase = true) ||
            manufacturer.contains("unknown", ignoreCase = true) ||
            hardware.contains("goldfish", ignoreCase = true) ||
            hardware.contains("ranchu", ignoreCase = true) ||
            hardware.contains("vbox86", ignoreCase = true) ||
            product.contains("sdk_google", ignoreCase = true) ||
            product.contains("google_sdk", ignoreCase = true) ||
            product.contains("sdk", ignoreCase = true) ||
            product.contains("simulator", ignoreCase = true) ||
            product.contains("emulator", ignoreCase = true) ||
            product.contains("waydroid", ignoreCase = true) ||
            brand.startsWith("generic") ||
            brand.contains("generic", ignoreCase = true) ||
            device.contains("generic", ignoreCase = true) ||
            (Build.BOARD == "QC_Reference_Phone")
    }

    // ── Root ────────────────────────────────────────────────────
    private fun isRooted(): Boolean {
        if (Build.TAGS?.contains("test-keys") == true) return true
        val paths = listOf(
            "/system/app/Superuser.apk",
            "/sbin/su",
            "/system/bin/su",
            "/system/xbin/su",
            "/data/local/xbin/su",
            "/data/local/bin/su",
            "/system/sd/xbin/su",
            "/system/bin/failsafe/su",
            "/data/local/su",
            "/su/bin/su",
            "/system/xbin/daemonsu",
            "/system/etc/init.d/99SuperSUDaemon",
            "/dev/com.koushikdutta.superuser.daemon/",
            "/system/app/Kinguser.apk",
        )
        return paths.any { runCatching { File(it).exists() }.getOrDefault(false) }
    }

    // ── Mock location ───────────────────────────────────────────
    private fun isMockLocationAllowed(): Boolean {
        // "mock_location" is the secure setting that names the app allowed to
        // inject mock locations (legacy ALLOW_MOCK_LOCATION). Non-zero means a
        // mock provider is configured.
        val value = runCatching {
            Settings.Secure.getInt(contentResolver, "mock_location", 0)
        }.getOrDefault(0)
        if (value != 1) {
            val str = runCatching {
                Settings.Secure.getString(contentResolver, "mock_location")
            }.getOrNull()
            if (!str.isNullOrEmpty() && str != "0" && str != "null") return true
        }
        return value == 1
    }

    private fun installedMockApps(): List<String> {
        val found = ArrayList<String>()
        val pm = packageManager
        for (pkg in mockLocationPackages) {
            val installed = runCatching {
                pm.getPackageInfo(pkg, 0)
                true
            }.getOrElse {
                // NameNotFoundException OR visibility denial (Android 11+).
                false
            }
            if (installed) found.add(pkg)
        }
        return found
    }

    // ── Developer / debug signals ───────────────────────────────
    private fun isDeveloperOptionsEnabled(): Boolean =
        runCatching {
            Settings.Global.getInt(
                contentResolver,
                Settings.Global.DEVELOPMENT_SETTINGS_ENABLED,
                0,
            ) == 1
        }.getOrDefault(false)

    private fun isAdbEnabled(): Boolean =
        runCatching {
            Settings.Global.getInt(contentResolver, Settings.Global.ADB_ENABLED, 0) == 1
        }.getOrDefault(false)

    private fun isDebuggable(): Boolean =
        (applicationInfo.flags and ApplicationInfo.FLAG_DEBUGGABLE) != 0

    private fun isInstalledFromPlayStore(): Boolean {
        val installer = runCatching {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                packageManager.getInstallSourceInfo(packageName).installingPackageName
            } else {
                @Suppress("DEPRECATION")
                packageManager.getInstallerPackageName(packageName)
            }
        }.getOrNull()
        return installer == "com.android.vending"
    }
}
