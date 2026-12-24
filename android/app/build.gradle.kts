import com.google.protobuf.gradle.proto
import java.io.FileInputStream
import java.util.Properties

plugins {
    id("com.android.application")
    id("dev.flutter.flutter-gradle-plugin")

    id("com.google.protobuf") version "0.10.1"
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}


dependencies {
    implementation("androidx.datastore:datastore:1.3.0")
    implementation("androidx.biometric:biometric:1.4.0")
    implementation("com.google.protobuf:protobuf-kotlin-lite:4.37.1")
    implementation("androidx.work:work-runtime-ktx:2.12.0")
    implementation("androidx.appcompat:appcompat:1.8.0")

    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.5")
}

protobuf {
    protoc {
        artifact = "com.google.protobuf:protoc:4.36.2"
    }
    generateProtoTasks {
        all().forEach { task ->
            task.builtins {
                create("java") {
                    option("lite")
                }
                create("kotlin") {
                    option("lite")
                }
            }
        }
    }
}


@Suppress("DEPRECATION")
android {
    namespace = "fr.antinote.antinote_app"
    compileSdk = 37 // flutter.compileSdkVersion
    compileSdkMinor = 1
    ndkVersion = flutter.ndkVersion

    compileOptions {
        isCoreLibraryDesugaringEnabled = true

        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    buildFeatures {
        resValues = true
    }

    defaultConfig {
        applicationId = "fr.antinote.antinote_app"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        if (keystorePropertiesFile.exists()) {
            create("release") {
                keyAlias = keystoreProperties["keyAlias"] as String
                keyPassword = keystoreProperties["keyPassword"] as String
                storeFile = keystoreProperties["storeFile"]?.let { file(it) }
                storePassword = keystoreProperties["storePassword"] as String
            }
        }
    }

    buildTypes {
        debug {
            if (keystorePropertiesFile.exists()) {
                signingConfig = signingConfigs.getByName("release")
            }
        }

        release {
            @Suppress("UnstableApiUsage")
            optimization {
                enable = true
            }

            if (keystorePropertiesFile.exists()) {
                signingConfig = signingConfigs.getByName("release")
            }
        }
    }

    flavorDimensions.add("default")
    flavorDimensions.add("store")

    productFlavors {
        create("dev") {
            dimension = "default"
            applicationIdSuffix = ".dev"
            versionNameSuffix = "-dev"
            resValue("string", "app_name", "ANTINOTE DEV")
            resValue("string", "account_type", "${applicationId}.accounts")
        }

        create("prod") {
            dimension = "default"
            resValue("string", "app_name", "ANTINOTE")
        }

        create("playstore") {
            dimension = "store"
            versionNameSuffix = "-play"
        }

        create("independent") {
            dimension = "store"
            versionNameSuffix = "-indep"
        }
    }

    sourceSets {
        getByName("main") {
            proto {
                srcDir("../../proto/")
            }
        }
    }

//    applicationVariants.forEach { variant ->
//        variant.resValue("string", "account_type", "${variant.applicationId}.accounts")
//    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
