package com.selmydata.cinemapro;

import static org.junit.Assert.assertEquals;

import org.junit.Test;

public final class PreviewFramingTest {
    private static final float EPSILON = 0.001f;

    @Test
    public void rearCameraRotationAccountsForLandscapeDisplay() {
        assertEquals(0, PreviewFraming.relativeRotationDegrees(90, 90, false));
    }

    @Test
    public void rearCameraRotationAccountsForPortraitDisplay() {
        assertEquals(90, PreviewFraming.relativeRotationDegrees(90, 0, false));
        assertEquals(270, PreviewFraming.relativeRotationDegrees(90, 180, false));
    }

    @Test
    public void frontCameraUsesFrontFacingRotationDirection() {
        assertEquals(0, PreviewFraming.relativeRotationDegrees(270, 90, true));
        assertEquals(90, PreviewFraming.relativeRotationDegrees(270, 180, true));
    }

    @Test
    public void sixteenByNineBufferIsUndistortedAndCenterCroppedToWideFinder() {
        float[] p = PreviewFraming.centerCropParameters(1124, 481, 1920, 1080, 0);
        float fillScale = Math.max(1124f / 1920f, 481f / 1080f);

        assertEquals(1920f / 1124f, p[0], EPSILON);
        assertEquals(1080f / 481f, p[1], EPSILON);
        assertEquals(fillScale, p[2], EPSILON);
        assertEquals(1f, p[0] * p[2], EPSILON);
        assertEquals((1124f / 481f) / (16f / 9f), p[1] * p[2], EPSILON);
    }

    @Test
    public void fourByThreeBufferIsUndistortedAndCenterCroppedToWideFinder() {
        float[] p = PreviewFraming.centerCropParameters(1124, 481, 1440, 1080, 0);
        float fillScale = Math.max(1124f / 1440f, 481f / 1080f);

        assertEquals(fillScale, p[2], EPSILON);
        assertEquals(1f, p[0] * p[2], EPSILON);
        assertEquals((1124f / 481f) / (4f / 3f), p[1] * p[2], EPSILON);
    }

    @Test
    public void rotatedPortraitBufferUsesUniformFillScaleAfterRotation() {
        float[] p = PreviewFraming.centerCropParameters(1124, 481, 1080, 1920, 90);
        float fillScale = Math.max(1124f / 1920f, 481f / 1080f);

        assertEquals(fillScale, p[2], EPSILON);
        // After a 90-degree rotation, X receives the original Y correction
        // and Y receives the original X correction.
        assertEquals((1124f / 481f), p[1] * p[2], EPSILON);
        assertEquals((1080f / 1124f) * fillScale, p[0] * p[2], EPSILON);
    }

    @Test
    public void touchCoordinatesRemainUnchangedForZeroRotation() {
        float[] p = PreviewFraming.mapViewToSensorCoordinates(0.25f, 0.75f,
                100, 100, 0);
        assertEquals(0.25f, p[0], EPSILON);
        assertEquals(0.75f, p[1], EPSILON);
    }

    @Test
    public void touchCoordinatesInvertNinetyDegreePreviewRotation() {
        float[] p = PreviewFraming.mapViewToSensorCoordinates(25f, 75f,
                100, 100, 90);
        assertEquals(0.75f, p[0], EPSILON);
        assertEquals(0.75f, p[1], EPSILON);
    }

    @Test
    public void touchCoordinatesInvertOneHundredEightyDegreePreviewRotation() {
        float[] p = PreviewFraming.mapViewToSensorCoordinates(25f, 75f,
                100, 100, 180);
        assertEquals(0.75f, p[0], EPSILON);
        assertEquals(0.25f, p[1], EPSILON);
    }

    @Test
    public void touchCoordinatesInvertTwoHundredSeventyDegreePreviewRotation() {
        float[] p = PreviewFraming.mapViewToSensorCoordinates(25f, 75f,
                100, 100, 270);
        assertEquals(0.25f, p[0], EPSILON);
        assertEquals(0.25f, p[1], EPSILON);
    }

    @Test
    public void touchCoordinatesClampToVisibleViewBounds() {
        float[] p = PreviewFraming.mapViewToSensorCoordinates(-10f, 120f,
                100, 100, 0);
        assertEquals(0f, p[0], EPSILON);
        assertEquals(1f, p[1], EPSILON);
    }

    @Test
    public void invalidViewSizeMapsToSensorCenter() {
        float[] p = PreviewFraming.mapViewToSensorCoordinates(10f, 10f,
                0, 0, 0);
        assertEquals(0.5f, p[0], EPSILON);
        assertEquals(0.5f, p[1], EPSILON);
    }

    @Test
    public void matchingAspectRatioRequiresNoCorrectionAfterFill() {
        float[] p = PreviewFraming.centerCropParameters(1120, 480, 2240, 960, 0);

        assertEquals(0.5f, p[2], EPSILON);
        assertEquals(1f, p[0] * p[2], EPSILON);
        assertEquals(1f, p[1] * p[2], EPSILON);
    }
}
