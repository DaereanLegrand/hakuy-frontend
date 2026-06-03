import java.util.Properties

plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

fun getSigningProperties(): Properties? {
    val keyPropertiesFile = rootProject.file("key.properties")
    if (!keyPropertiesFile.exists()) return null
    val props = Properties()
    keyPropertiesFile.inputStream().use { props.load(it) }
    return props
}

fun getSigningPassword(): String? {
    return try {
        val process = ProcessBuilder("pass", "show", "juega/android/keystore-password")
            .redirectErrorStream(true)
            .start()
        val output = process.inputStream.bufferedReader().readText().trim()
        if (process.waitFor() == 0) output else null
    } catch (_: Exception) {
        null
    }
}

android {
    namespace = "com.qallariy.juega"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        applicationId = "com.qallariy.juega"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    val signProps = getSigningProperties()
    val signPassword = getSigningPassword()
    val hasSigning = signProps != null && signPassword != null

    signingConfigs {
        if (hasSigning) {
            create("release") {
                storeFile = file(signProps!!["storeFile"] as String)
                storePassword = signPassword
                keyAlias = signProps["keyAlias"] as String
                keyPassword = signPassword
            }
        }
    }

    buildTypes {
        release {
            signingConfig = if (hasSigning)
                signingConfigs.getByName("release")
            else
                signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
