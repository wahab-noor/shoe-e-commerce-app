plugins {
    id("com.android.application")
    id("com.google.gms.google-services")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.shoe_ecommerce"
    compileSdk = 35 // ✅ Use latest SDK or match your Flutter compileSdkVersion

    ndkVersion = "27.0.12077973" // ✅ Fix Firebase NDK issue

    defaultConfig {
        applicationId = "com.example.shoe_ecommerce"
        minSdk = 23 // ✅ Fix Firebase Auth minSdkVersion issue
        targetSdk = 34
        versionCode = 1
        versionName = "1.0"
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = "11"
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
