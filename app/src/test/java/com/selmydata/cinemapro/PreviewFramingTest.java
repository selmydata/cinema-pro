package com.selmydata.cinemapro;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;

import org.junit.Test;

public final class PreviewFramingTest {
    private static final float EPSILON = 0.001f;

    @Test
    public void rearCameraRelativeRotationAccountsForLandscapeDisplay() {
        assertEquals(0, PreviewFraming.relativeRotationDegrees(90, 90, false));
    }

    @Test
    public void rearCameraRelativeRotationAccountsForPortraitDisplay() {
        assertEquals(90, PreviewFraming.relativeRotationDegrees(90, 0, false));
        assertEquals(270, PreviewFraming.relativeRotationDegrees(90, 180, false));
    }

    @Test
    public void frontCameraUsesFrontFacingRotationDirection() {
        assertEquals(0, PreviewFraming.relativeRotationDegrees(270, 90, true));
        assertEquals(90, PreviewFraming.relativeRotationDegrees(270, 180, true));
    }

    @Test
    public void textureViewCompensatesForDisplayRotationNotRelativeRotation() {
        assertEquals(-90, PreviewFraming.displayRotationCompensationDegrees(90));
        assertEquals(-270, PreviewFraming.displayRotationCompensationDegrees(270));
        assertEquals(-180, PreviewFraming.displayRotationCompensationDegrees(180));
        assertEquals(0, PreviewFraming.displayRotationCompensationDegrees(0));
    }

    @Test
    public void portraitNativeRearSensorUsesUnswappedAxesInLandscape() {
        float[] scale = PreviewFraming.textureViewScaleParameters(
                1124, 481, 1920, 1080, 90, 0);
        float rawScaleX = 1124f / 1920f;
        float rawScaleY = 481f / 1080f;
        float finalScale = Math.max(rawScaleX, rawScaleY);

        assertEquals(481f / 1124f / rawScaleY * finalScale, scale[0], EPSILON);
        assertEquals(1124f / 481f / rawScaleX * finalScale, scale[1], EPSILON);
        assertTrue(Float.isFinite(scale[0]));
        assertTrue(Float.isFinite(scale[1]));
    }

    @Test
    public void quarterTurnRelativeRotationSwapsPreviewAxes() {
        float[] scale = PreviewFraming.textureViewScaleParameters(
                1124, 481, 1920, 1080, 90, 90);
        float rawScaleX = 1124f / 1080f;
        float rawScaleY = 481f / 1920f;
        float finalScale = Math.max(rawScaleX, rawScaleY);

        assertEquals(finalScale / rawScaleX, scale[0], EPSILON);
        assertEquals(finalScale / rawScaleY, scale[1], EPSILON);
    }

    @Test
    public void zeroSensorOrientationUsesLandscapeNativeBufferMapping() {
        float[] scale = PreviewFraming.textureViewScaleParameters(
                1124, 481, 1920, 1080, 0, 0);
        float rawScaleX = 1124f / 1080f;
        float rawScaleY = 481f / 1920f;
        float finalScale = Math.max(rawScaleX, rawScaleY);

        assertEquals(481f / 1124f / rawScaleY * finalScale, scale[0], EPSILON);
        assertEquals(1124f / 481f / rawScaleX * finalScale, scale[1], EPSILON);
    }

    @Test
    public void touchCoordinatesRemainUnchangedForZeroRotation() {
        float[] p = PreviewFraming.mapViewToSensorCoordinates(25f, 75f,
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
    public void invalidStreamSizeReturnsIdentityScale() {
        float[] scale = PreviewFraming.textureViewScaleParameters(
                1124, 481, 0, 0, 90, 0);
        assertEquals(1f, scale[0], EPSILON);
        assertEquals(1f, scale[1], EPSILON);
    }
}
