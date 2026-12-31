package com.selmydata.cinemapro;

import android.graphics.Matrix;
import android.view.Surface;

/**
 * Converts a sensor-oriented Camera2 buffer into a correctly oriented,
 * center-cropped image for the fixed 21:9 Cinema Pro viewfinder.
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
     * Returns {inverseBufferScaleX, inverseBufferScaleY, uniformFillScale}.
     * TextureView maps the camera buffer into the view bounds before applying
     * its transform. Undo that non-uniform mapping, rotate the raw buffer, then
     * uniformly scale it until the viewport is filled (center crop).
     */
    static float[] centerCropParameters(int viewWidth, int viewHeight,
                                        int streamWidth, int streamHeight,
                                        int rotationDegrees) {
        if (viewWidth <= 0 || viewHeight <= 0 || streamWidth <= 0 || streamHeight <= 0) {
            return new float[]{1f, 1f, 1f};
        }
        float inverseBufferScaleX = streamWidth / (float) viewWidth;
        float inverseBufferScaleY = streamHeight / (float) viewHeight;
        boolean quarterTurn = normalizeDegrees(rotationDegrees) % 180 != 0;
        float displayedWidth = quarterTurn ? streamHeight : streamWidth;
        float displayedHeight = quarterTurn ? streamWidth : streamHeight;
        float fillScale = Math.max(viewWidth / displayedWidth,
                viewHeight / displayedHeight);
        return new float[]{inverseBufferScaleX, inverseBufferScaleY, fillScale};
    }

    /**
     * Inverts the rotation applied to the preview transform. The current preview
     * is not mirrored for front-facing cameras, so this mapping deliberately
     * mirrors only the actual display rotation and not the camera facing.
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

    static Matrix createCenterCropTransform(int viewWidth, int viewHeight,
                                             int streamWidth, int streamHeight,
                                             int rotationDegrees) {
        Matrix transform = new Matrix();
        if (viewWidth <= 0 || viewHeight <= 0) return transform;

        float centerX = viewWidth / 2f;
        float centerY = viewHeight / 2f;
        int rotation = normalizeDegrees(rotationDegrees);
        float[] parameters = centerCropParameters(
                viewWidth, viewHeight, streamWidth, streamHeight, rotation);

        // Matrix post operations left-multiply: final = uniformScale * rotation
        // * inverseInitialTextureMapping. This produces the standard Camera2
        // center-crop mapping for both 0/180 and 90/270 degree orientations.
        transform.setScale(parameters[0], parameters[1], centerX, centerY);
        transform.postRotate(rotation, centerX, centerY);
        transform.postScale(parameters[2], parameters[2], centerX, centerY);
        return transform;
    }

    private static int normalizeDegrees(int degrees) {
        int normalized = degrees % 360;
        return normalized < 0 ? normalized + 360 : normalized;
    }
}
