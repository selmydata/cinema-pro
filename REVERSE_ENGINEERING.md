# APK static analysis: `cinemapro.apk`

## Summary

This is Sony Cinema Pro, package `com.sonymobile.cinemapro`, version `1.9.2.A.0.3` (version code `0x324003`). The code and manifest describe a native video camera/recording app plus Sony album integration for recorded projects, playback, clip combining, and project migration. It is not a general-purpose camera APK: it requires Sony platform components and camera extensions.

## Artifact identity

- APK size: 20,971,520 bytes
- SHA-256: `ecaa958ca95b94e6456b368367f15a01c132ad70b730a8bcb59fface886467cc`
- Package: `com.sonymobile.cinemapro`
- Min SDK: 34; target SDK: 35; compile SDK: 35
- Signing certificate subject: Sony Ericsson Mobile Communications AB, `Sony_Ericsson_E_Application_Signing_Live_864f`
- Certificate SHA-256: `BC:01:A8:CD:9E:5D:87:85:4F:6D:C4:C8:4A:ED:49:ED:C3:4A:C1:96:C0:0B:89:62:3C:EA:6C:CB:BD:EA:62:7B`
- Certificate dates: 2000-01-01 through 2035-01-01

## Main functionality indicated by code and manifest

- Camera capture and recording through `CameraAccessor`, camera-device and recorder controllers.
- Exposes manual camera controls and state for ISO, shutter speed, iris, frame rate, focus, white balance, exposure, peaking, histogram, stabilization, codec, and video size.
- Stores camera settings and projects; includes archive/project, migration, screen-grab, and video-combine components under Sony album packages.
- Bundles the Sony video player and exposes a video viewer for `video/*` intents.
- Contains tutorial, settings, calibration, and debug-menu code.
- APK contains 841 ZIP entries, two DEX files, and no `lib/` native-library entries. The main DEX contains about 1,400 classes under `com.sonymobile.cinemapro`.

## Permissions and platform coupling

Declared Android permissions include `CAMERA`, `RECORD_AUDIO`, `READ_MEDIA_IMAGES`, `READ_MEDIA_VIDEO`, foreground-service permissions for camera and data sync, and `POST_NOTIFICATIONS`. Legacy `WRITE_EXTERNAL_STORAGE` is capped at API 32. It also requests Sony-specific `CAMERA_ADDON`, `SOMC_CAMERA`, and `CAMERA_STATUS_PROVIDER` permissions.

The manifest marks the Sony library `com.sony.device` as required. It also declares the camera hardware feature. These requirements, plus the Sony camera APIs and permissions in the code, make installation and camera operation on non-Sony devices unlikely. The app disables Android backup (`allowBackup=false`). The manifest does not request the ordinary `INTERNET` permission.

## Exported entry points

| Component | Exported | Purpose suggested by manifest |
| --- | --- | --- |
| `com.sonymobile.cinemapro.CinemaProActivity` | Yes | Main launcher camera UI |
| `com.sonyericsson.album.video.player.PlayerActivity` | Yes | Handles video view intents for `video/*` |
| `com.sonyericsson.album.video.player.controller.MediaButtonEventReceiver` | Yes | Handles media-button events |

Other listed activities, receivers, and services are marked non-exported. Several internal archive and project activities are reachable through explicit in-app/Sony intents. The main activity is the expected public launcher entry point.

## Static review notes

- The manifest and class/resource names consistently identify this as Sony camera software; no unrelated app identity or obvious ad SDK is apparent from the inspected metadata.
- The package includes Sony IDD telemetry. The app records launches, recording, setting changes, thermal events, archive playback, and UI actions. Recording events include duration/stop reason, zoom and zoom-use count, focus pulls, favorite state, capture trigger, optional frame-drop/histogram data, camera and display settings, microphone/audio level, storage destination, and TalkBack state. Sending is gated by the stored CTA/privacy-policy preference and dispatched through Sony's `com.sonyericsson.idd.api.Idd.addEvent` API. The APK itself does not request `INTERNET`; transport behavior is delegated to Sony's IDD integration and was not established here.
- The exported `PlayerActivity` rejects missing data URIs, converts/validates the incoming URI, checks storage access, and runs permission checks before starting its playback service. This is useful input validation, though it is not a substitute for reviewing the complete intent and media parsing paths.
- APK signing metadata names Sony Ericsson as signer. This establishes the certificate identity embedded in the APK, not whether the certificate chain is trusted by a particular device or whether this APK is an official distribution.
- JADX 1.5.7 was installed under `.tools/jadx` and used to write Java and decoded resources to `decompiled/`. Apktool 2.7.0 decoded resources and smali into `apktool-out/`; Java 21 is available. JADX reported 16 decompilation errors, so some methods may be incomplete or represented as fallback code. The decoded source and smali are useful for tracing normal application flows. No APK was installed or executed.

## High-value next inspection targets

1. Inspect the 16 JADX error sites and use `apktool-out/` smali for methods JADX could not reconstruct.
2. Continue following the exported player’s URI handling into the media service and parser paths.
3. Compare the signer and APK hash with a trusted Sony distribution before installation or update.
