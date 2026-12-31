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
     * Returns the TextureView correction scales after accounting for rotation.
     * TextureView initially maps its buffer into the view bounds; one axis must
     * be enlarged to remove that non-uniform stretch and produce a center crop.
     */
    static float[] centerCropScale(int viewWidth, int viewHeight,
                                   int streamWidth, int streamHeight,
                                   int rotationDegrees) {
        if (viewWidth <= 0 || viewHeight <= 0 || streamWidth <= 0 || streamHeight <= 0) {
            return new float[]{1f, 1f};
        }

        float viewAspect = viewWidth / (float) viewHeight;
        float streamAspect = streamWidth / (float) streamHeight;
        float displayedStreamAspect = normalizeDegrees(rotationDegrees) % 180 == 0
                ? streamAspect : 1f / streamAspect;

        if (viewAspect > displayedStreamAspect + 0.001f) {
            return new float[]{1f, viewAspect / displayedStreamAspect};
        }
        if (displayedStreamAspect > viewAspect + 0.001f) {
            return new float[]{displayedStreamAspect / viewAspect, 1f};
        }
        return new float[]{1f, 1f};
    }

    static Matrix createCenterCropTransform(int viewWidth, int viewHeight,
                                             int streamWidth, int streamHeight,
                                             int rotationDegrees) {
        Matrix transform = new Matrix();
        if (viewWidth <= 0 || viewHeight <= 0) return transform;

        float centerX = viewWidth / 2f;
        float centerY = viewHeight / 2f;
        int rotation = normalizeDegrees(rotationDegrees);
        transform.setRotate(rotation, centerX, centerY);

        float[] scale = centerCropScale(viewWidth, viewHeight,
                streamWidth, streamHeight, rotation);
        transform.postScale(scale[0], scale[1], centerX, centerY);
        return transform;
    }

    private static int normalizeDegrees(int degrees) {
        int normalized = degrees % 360;
        return normalized < 0 ? normalized + 360 : normalized;
    }
}
