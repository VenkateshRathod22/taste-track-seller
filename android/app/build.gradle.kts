
import java.util.Properties

plugins {
    id("com.android.application")

    // Firebase configuration
    id("com.google.gms.google-services")

    id("kotlin-android")

    // Flutter Gradle plugin must be applied after Android and Kotlin plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// ------------------------------------------------------
// RELEASE SIGNING CONFIGURATION
// ------------------------------------------------------

val keystoreProperties = Properties()

// Reads: android/key.properties
val keystorePropertiesFile = rootProject.file("key.properties")

require(keystorePropertiesFile.isFile) {
    "ERROR: android/key.properties not found. Release signing cannot continue."
}

keystorePropertiesFile.inputStream().use {
    keystoreProperties.load(it)
}

// Read and validate signing properties
fun getRequiredSigningProperty(propertyName: String): String {
    return keystoreProperties.getProperty(propertyName)
        ?.takeIf { it.isNotBlank() }
        ?: error("Missing or empty '$propertyName' in android/key.properties")
}

val uploadKeyAlias = getRequiredSigningProperty("keyAlias")
val uploadKeyPassword = getRequiredSigningProperty("keyPassword")
val uploadStorePassword = getRequiredSigningProperty("storePassword")
val uploadStoreFilePath = getRequiredSigningProperty("storeFile")

// Resolve keystore path relative to the android project directory
val uploadStoreFile = rootProject.file(uploadStoreFilePath)

require(uploadStoreFile.isFile) {
    "ERROR: Upload keystore not found: ${uploadStoreFile.absolutePath}"
}

// ------------------------------------------------------
// ANDROID CONFIGURATION
// ------------------------------------------------------

android {
    namespace = "com.feeleducation.staff"

    compileSdk = 36
    ndkVersion = flutter.ndkVersion

    // --------------------------------------------------
    // COMPILE OPTIONS
    // --------------------------------------------------

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11

        // Required for flutter_local_notifications
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    // --------------------------------------------------
    // DEFAULT CONFIGURATION
    // --------------------------------------------------

    defaultConfig {
        applicationId = "com.feeleducation.staff"

        minSdk = flutter.minSdkVersion
        targetSdk = 36

        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // --------------------------------------------------
    // SIGNING CONFIGURATION
    // --------------------------------------------------

    signingConfigs {
        create("release") {
            keyAlias = uploadKeyAlias
            keyPassword = uploadKeyPassword
            storeFile = uploadStoreFile
            storePassword = uploadStorePassword
        }
    }

    // --------------------------------------------------
    // BUILD TYPES
    // --------------------------------------------------

    buildTypes {
        release {
            // Always sign release builds using the upload keystore.
            // Never fall back to the debug signing key.
            signingConfig = signingConfigs.getByName("release")
        }
    }
}

// ------------------------------------------------------
// FLUTTER CONFIGURATION
// ------------------------------------------------------

flutter {
    source = "../.."
}

// ------------------------------------------------------
// DEPENDENCIES
// ------------------------------------------------------

dependencies {
    // Java API desugaring
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}
