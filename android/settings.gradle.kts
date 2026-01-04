pluginManagement {
    val flutterSdkPath = try {
        val properties = java.util.Properties()
        file("local.properties").inputStream().use { properties.load(it) }
        val flutterSdkPath = properties.getProperty("flutter.sdk")
        assert(flutterSdkPath != null) { "flutter.sdk not set in local.properties" }
        flutterSdkPath
    } catch (e: Exception) {
        throw org.gradle.api.GradleException("flutter.sdk not set in local.properties")
    }

    includeBuild("$flutterSdkPath/packages/flutter_tools/gradle")

    repositories {
        // Flutter 镜像仓库（优先）
        val flutterStorageUrl = System.getenv("FLUTTER_STORAGE_BASE_URL") ?: "https://storage.flutter-io.cn"
        maven {
            url = uri("$flutterStorageUrl/download.flutter.io")
        }
        
        // 【强力模式】只用阿里云，注释掉国外源，防止握手失败
        maven { url = uri("https://maven.aliyun.com/repository/public") }
        maven { url = uri("https://maven.aliyun.com/repository/google") }
        maven { url = uri("https://maven.aliyun.com/repository/gradle-plugin") }
        
        // 除非阿里云挂了，否则不要把下面这两行解开，它们是卡顿的元凶
        // google()
        // mavenCentral()
        // gradlePluginPortal()
    }
}

plugins {
    id("dev.flutter.flutter-plugin-loader") version "1.0.0"
    id("com.android.application") version "8.2.1" apply false
    id("org.jetbrains.kotlin.android") version "1.9.20" apply false
}

include(":app")

dependencyResolutionManagement {
    // 强制所有模块使用这里的配置
    repositoriesMode.set(RepositoriesMode.PREFER_SETTINGS)
    repositories {
        // Flutter 本地 Maven 仓库（必须在最前面）
        val flutterStorageUrl = System.getenv("FLUTTER_STORAGE_BASE_URL") ?: "https://storage.flutter-io.cn"
        maven {
            url = uri("$flutterStorageUrl/download.flutter.io")
        }
        
        // 【强力模式】同上，只保留阿里云
        maven { url = uri("https://maven.aliyun.com/repository/public") }
        maven { url = uri("https://maven.aliyun.com/repository/google") }
        
        // google()
        // mavenCentral()
    }
}