import java.util.Properties
import java.io.File

plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

// Use relative path to find key.properties in the parent 'android' directory
val properties = Properties()
val propertiesFile = project.file("../key.properties")

if (!propertiesFile.exists()) {
    throw GradleException("Signing properties file not found at ${propertiesFile.path}. Make sure 'key.properties' is in the 'android' directory.")
}
properties.load(propertiesFile.inputStream())

android {
    namespace = "com.example.psitech_peru"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    signingConfigs {
        create("release") {
            keyAlias = properties.getProperty("keyAlias")
            keyPassword = properties.getProperty("keyPassword")
            // Also use relative path for the keystore file, assuming it's in the same 'android' directory
            storeFile = project.file("../" + properties.getProperty("storeFile"))
            storePassword = properties.getProperty("storePassword")
        }
    }

    defaultConfig {
        applicationId = "com.example.psitech_peru"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
        }
    }
}

flutter {
    source = "../.."
}
