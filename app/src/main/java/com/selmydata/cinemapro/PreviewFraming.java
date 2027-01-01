package com.selmydata.cinemapro;

import android.graphics.Matrix;
import android.view.Surface;

/**
 * Builds the TextureView transform used by the Camera2 preview.
 *
 * TextureView already applies the camera sensor-orientation correction. The
 * app must compensate for display rotation separately, while using the
 * sensor/display relative rotation to decide which stream dimension maps to
 * each view axis.
 */
final class PreviewFraming {
    private PreviewFraming() {}

    static int surfaceRotationToDegrees(int surfaceRotation) {
        switch (surfaceRotation) {
            case Surface.ROTATION_90:
                return 90;
            case Surface.ROTATION_180:
                return 180;
            case Surface.ROTATION_270:
                return 270;
            case Surface.ROTATION_0:
            default:
                return 0;
        }
    }

    static int relativeRotationDegrees(int sensorOrientation,
                                       int displayRotationDegrees,
                                       boolean frontFacing) {
        int sensor = normalizeDegrees(sensorOrientation);
        int display = normalizeDegrees(displayRotationDegrees);
        return normalizeDegrees(frontFacing ? sensor + display : sensor - display);
    }

    /**
     * TextureView handles sensor orientation internally. This is the remaining
     * rotation needed to put the texture in the current display orientation.
     */
    static int displayRotationCompensationDegrees(int displayRotationDegrees) {
        return -normalizeDegrees(displayRotationDegrees);
    }

    /**
     * Returns the X/Y scale factors for the TextureView transform. These
     * compensate for TextureView's initial fill mapping and then uniformly
     * scale the preview to fill the view without changing its aspect ratio.
     *
     * The sensorOrientation == 0 branch is intentional: landscape-native
     * devices and camera modules have a different initial buffer-axis mapping.
     */
    static float[] textureViewScaleParameters(int viewWidth, int viewHeight,
                                              int streamWidth, int streamHeight,
                                              int sensorOrientation,
                                              int relativeRotationDegrees) {
        if (viewWidth <= 0 || viewHeight <= 0
                || streamWidth <= 0 || streamHeight <= 0) {
            return new float[]{1f, 1f};
        }

        boolean rotationRequired = normalizeDegrees(relativeRotationDegrees) % 180 != 0;
        float scaleX;
        float scaleY;

        if (normalizeDegrees(sensorOrientation) == 0) {
            scaleX = rotationRequired
                    ? viewWidth / (float) streamWidth
                    : viewWidth / (float) streamHeight;
            scaleY = rotationRequired
                    ? viewHeight / (float) streamHeight
                    : viewHeight / (float) streamWidth;
        } else {
            scaleX = rotationRequired
                    ? viewWidth / (float) streamHeight
                    : viewWidth / (float) streamWidth;
            scaleY = rotationRequired
                    ? viewHeight / (float) streamWidth
                    : viewHeight / (float) streamHeight;
        }

        float finalScale = Math.max(scaleX, scaleY);
        if (rotationRequired) {
            return new float[]{finalScale / scaleX, finalScale / scaleY};
        }

        return new float[]{
                viewHeight / (float) viewWidth / scaleY * finalScale,
                viewWidth / (float) viewHeight / scaleX * finalScale
        };
    }

    /**
     * Inverts the preview rotation for touch-to-sensor coordinate conversion.
     * The preview is not mirrored for front-facing cameras, so only the
     * computed rotation is reversed here.
     */
    static float[] mapViewToSensorCoordinates(float viewX, float viewY,
                                               int viewWidth, int viewHeight,
                                               int rotationDegrees) {
        if (viewWidth <= 0 || viewHeight <= 0) return new float[]{0.5f, 0.5f};
        float x = Math.max(0f, Math.min(1f, viewX / (float) viewWidth));
        float y = Math.max(0f, Math.min(1f, viewY / (float) viewHeight));
        int rotation = normalizeDegrees(rotationDegrees);
        switch (rotation) {
            case 90:
                return new float[]{y, 1f - x};
            case 180:
                return new float[]{1f - x, 1f - y};
            case 270:
                return new float[]{1f - y, x};
            default:
                return new float[]{x, y};
        }
    }

    static Matrix createTextureViewTransform(int viewWidth, int viewHeight,
                                              int streamWidth, int streamHeight,
                                              int sensorOrientation,
                                              int displayRotationDegrees,
                                              int relativeRotationDegrees) {
        Matrix transform = new Matrix();
        if (viewWidth <= 0 || viewHeight <= 0) return transform;

        float centerX = viewWidth / 2f;
        float centerY = viewHeight / 2f;
        float[] scale = textureViewScaleParameters(
                viewWidth, viewHeight, streamWidth, streamHeight,
                sensorOrientation, relativeRotationDegrees);

        transform.setScale(scale[0], scale[1], centerX, centerY);
        transform.postRotate(
                displayRotationCompensationDegrees(displayRotationDegrees),
                centerX, centerY);
        return transform;
    }

    private static int normalizeDegrees(int degrees) {
        int normalized = degrees % 360;
        return normalized < 0 ? normalized + 360 : normalized;
    }
}
