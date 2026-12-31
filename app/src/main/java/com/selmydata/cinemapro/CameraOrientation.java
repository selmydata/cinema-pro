package com.selmydata.cinemapro;

/** Converts sensor and display rotation into the MediaRecorder orientation hint. */
final class CameraOrientation {
    private CameraOrientation() {}

    static int displayRotationDegrees(int displayRotation) {
        switch (displayRotation) {
            case android.view.Surface.ROTATION_90: return 90;
            case android.view.Surface.ROTATION_180: return 180;
            case android.view.Surface.ROTATION_270: return 270;
            case android.view.Surface.ROTATION_0:
            default: return 0;
        }
    }

    static int calculate(int sensorOrientation, int displayRotationDegrees,
                         boolean frontFacing) {
        int display = normalize(displayRotationDegrees);
        int sensor = normalize(sensorOrientation);
        return normalize(frontFacing ? sensor + display : sensor - display);
    }

    private static int normalize(int degrees) {
        return ((degrees % 360) + 360) % 360;
    }
}
