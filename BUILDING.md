# Building Cinema Pro

This repository is being converted from an APK reverse-engineering workspace into an Android application project. The decompiled Sony implementation stays under `decompiled/sources/` as reference material. The app module builds from JADX's normalized resource tree and assets. A Gradle sync task sources all `.9.png` NinePatch assets and locale `plurals.xml` files from Apktool's decoded tree because the JADX versions fail AAPT2 validation, while retaining JADX's normalized XML resource filenames. The app module's own launcher layout remains part of the resource set.

## Debug build

Requirements: JDK 17 and Android SDK platform 35.

```sh
./gradlew :app:testDebugUnitTest :app:assembleDebug
```

The APK is written to `app/build/outputs/apk/debug/app-debug.apk`.

The first Camera2 bring-up build probes numeric IDs 2 through 15. A candidate is accepted only after an ImageReader output has delivered a real frame. Physical camera IDs are routed through their logical parent using `OutputConfiguration.setPhysicalCameraId()` on Android 9/API 28 and newer. A selected candidate then opens a TextureView preview through the same route.

The decompiled Sony activity/backend is not compiled yet because it directly depends on Sony platform camera interfaces and private metadata. That integration is the next stage; this first app module establishes a buildable Camera2 path without pretending those vendor dependencies are portable.

## CI and caching

GitHub Actions runs JVM unit tests, assembles the debug APK, verifies its package ID and signature, and uploads the artifact. `gradle/actions/setup-gradle` caches Gradle distributions, dependency artifacts, and Gradle build-cache outputs between runs.

## Package identity

The port uses `com.selmydata.cinemapro`, not Sony's `com.sonymobile.cinemapro`. It installs separately from the Sony-signed application.
