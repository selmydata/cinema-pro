# Debug signing identity

Every debug build uses the same repository-scoped development certificate at `ci/debug.keystore`.

- Alias: `cinema-pro-debug`
- Store/key password: `cinema-pro-debug`
- SHA-256: `61:CA:A4:D2:81:22:9E:54:59:C3:52:09:BB:73:B1:D1:31:59:CC:8F:F5:9B:22:D9:F5:9A:EA:E8:7C:12:02:78`

The deliberately shared key is debug-only. It is tracked so CI and local builds sign the same package with the same certificate; subsequent debug APKs can update the previous debug install without `INSTALL_FAILED_UPDATE_INCOMPATIBLE`.

The app ID is `com.selmydata.cinemapro`, so it does not collide with Sony's `com.sonymobile.cinemapro`.

Never use this key for release signing, a store upload, or production distribution. Release signing must use a separate private key from protected CI secrets. Changing this debug key requires uninstalling the old debug package before installing the replacement.
