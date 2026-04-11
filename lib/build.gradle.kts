import org.jetbrains.kotlin.gradle.ExperimentalWasmDsl

plugins {
    alias(libs.plugins.kotlin.multiplatform)
    alias(libs.plugins.android.kmp.library)

    alias(libs.plugins.compose.multiplatform)
    alias(libs.plugins.compose.compiler)
    alias(libs.plugins.maven.publish)
}

mavenPublishing {
    coordinates(
        groupId = "com.dontsaybojio",
        artifactId = "xxx",
        version = libs.versions.xxx.get()
    )
    pom {
        name.set("Template Sample")
        description.set("Description")
        inceptionYear.set("YEAR")
        url.set("PROJECT_URL")
        licenses {
            license {
                name.set("GNU General Public License v3.0")
                url.set("PROJECT_URL/blob/main/LICENSE.md")
            }
        }
        developers {
            developer {
                id.set("USERNAME")
                name.set("NAME")
                email.set("EMAIL")
            }
        }
        scm {
            url.set("PROJECT_URL")
        }
    }
    publishToMavenCentral(automaticRelease = true)
    signAllPublications()
}

kotlin {
    androidLibrary {
        namespace = "com.dontsaybojio.xxx.lib"
        compileSdk = libs.versions.android.compileSdk.get().toInt()
        minSdk = libs.versions.android.minSdk.get().toInt()
    }
    iosX64()
    iosArm64()
    iosSimulatorArm64()
    jvm("desktop")
    @OptIn(ExperimentalWasmDsl::class)
    wasmJs {
        browser()
    }
    sourceSets {
        commonMain.dependencies {
            implementation(libs.compose.material3)
            implementation(libs.compose.material.icons.extended)
        }
    }
}