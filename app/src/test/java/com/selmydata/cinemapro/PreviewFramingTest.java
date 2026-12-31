package com.selmydata.cinemapro;

import static org.junit.Assert.assertEquals;

import android.util.Size;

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
    public void centerCropsSixteenByNineIntoSonyTwentyOneByNineViewport() {
        float[] scale = PreviewFraming.centerCropScale(
                1124, 481, new Size(1920, 1080), 0);

        assertEquals(1f, scale[0], EPSILON);
        assertEquals((1124f / 481f) / (16f / 9f), scale[1], EPSILON);
    }

    @Test
    public void centerCropsFourByThreeIntoSonyTwentyOneByNineViewport() {
        float[] scale = PreviewFraming.centerCropScale(
                1124, 481, new Size(1440, 1080), 0);

        assertEquals(1f, scale[0], EPSILON);
        assertEquals((1124f / 481f) / (4f / 3f), scale[1], EPSILON);
    }

    @Test
    public void rotatedPortraitBufferIsFramedAsLandscapeAfterRotation() {
        float[] scale = PreviewFraming.centerCropScale(
                1124, 481, new Size(1080, 1920), 90);

        assertEquals(1f, scale[0], EPSILON);
        assertEquals((1124f / 481f) / (16f / 9f), scale[1], EPSILON);
    }

    @Test
    public void matchingAspectRatioDoesNotScaleOrCrop() {
        float[] scale = PreviewFraming.centerCropScale(
                1120, 480, new Size(2240, 960), 0);

        assertEquals(1f, scale[0], EPSILON);
        assertEquals(1f, scale[1], EPSILON);
    }
}
