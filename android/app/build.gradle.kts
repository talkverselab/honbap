import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// 릴리스 서명: android/key.properties (→ ~/honbap-keys/key.properties, git 제외). 없으면 debug 키.
val keyProps = Properties().apply {
    val f = rootProject.file("key.properties")
    if (f.exists()) f.inputStream().use { load(it) }
}

// flutter 가 넘겨 주는 --dart-define 목록(base64, 쉼표로 이어짐)에서 판을 읽는다: HONBAP_EDITION=travel 이면 여행자용 "Bap Korea"
val dartDefines: List<String> = ((project.findProperty("dart-defines") as String?) ?: "")
    .split(",").filter { it.isNotEmpty() }.map { String(java.util.Base64.getDecoder().decode(it)) }
val isTravel = dartDefines.contains("HONBAP_EDITION=travel")

android {
    namespace = "com.talkverse.honbap"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = if (isTravel) "com.talkverse.bapkorea" else "com.talkverse.honbap"
        manifestPlaceholders["appLabel"] = if (isTravel) "Bap" else "@string/app_name"
        manifestPlaceholders["authScheme"] = if (isTravel) "bapkorea" else "honbap"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        if (keyProps["storeFile"] != null) {
            create("release") {
                storeFile = file(keyProps["storeFile"] as String)
                storePassword = keyProps["storePassword"] as String
                keyAlias = keyProps["keyAlias"] as String
                keyPassword = keyProps["keyPassword"] as String
            }
        }
    }

    buildTypes {
        release {
            signingConfig = if (keyProps["storeFile"] != null) signingConfigs.getByName("release") else signingConfigs.getByName("debug")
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
