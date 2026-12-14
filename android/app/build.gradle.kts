import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// ---- بيانات توقيع نسخة الإصدار (release) من الملف android/key.properties ----
val keystorePropertiesFile = rootProject.file("key.properties")
val keystoreProperties = Properties()
val hasReleaseKeystore = keystorePropertiesFile.exists()

if (hasReleaseKeystore) {
    keystorePropertiesFile.inputStream().use { keystoreProperties.load(it) }
} else {
    logger.warn("⚠ android/key.properties غير موجود: نسخة release ستُوقَّع بمفتاح debug ولن تُقبل في Google Play")
}

// يقرأ قيمة من key.properties، ولو ناقصة يوقف البناء برسالة واضحة بدل خطأ غامض
fun keystoreProp(name: String): String =
    keystoreProperties.getProperty(name)
        ?: throw GradleException("android/key.properties: المفتاح '$name' ناقص")

android {
    namespace = "com.alameed.alameed"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.alameed.alameed"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        // versionCode و versionName من pubspec.yaml (version: 1.0.0+1)
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        if (hasReleaseKeystore) {
            create("release") {
                keyAlias = keystoreProp("keyAlias")
                keyPassword = keystoreProp("keyPassword")
                storeFile = file(keystoreProp("storeFile"))
                storePassword = keystoreProp("storePassword")
            }
        }
    }

    buildTypes {
        release {
            signingConfig = if (hasReleaseKeystore) {
                signingConfigs.getByName("release")
            } else {
                // بدون key.properties: توقيع debug عشان flutter run --release يشتغل محلياً.
                // لا ترفع هذه النسخة على Google Play: بيرفضها.
                signingConfigs.getByName("debug")
            }
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
