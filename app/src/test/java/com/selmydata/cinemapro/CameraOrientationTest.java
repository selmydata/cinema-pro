package com.selmydata.cinemapro;

import static org.junit.Assert.assertEquals;

import org.junit.Test;

public final class CameraOrientationTest {
    @Test
    public void rearCameraSubtractsDisplayRotation() {
        assertEquals(270, CameraOrientation.calculate(90, 180, false));
    }

    @Test
    public void frontCameraAddsDisplayRotation() {
        assertEquals(180, CameraOrientation.calculate(270, 270, true));
    }

    @Test
    public void orientationIsNormalizedToQuadrant() {
        assertEquals(90, CameraOrientation.calculate(270, 180, false));
    }

    @Test
    public void displayRotationIsMappedToDegrees() {
        assertEquals(270, CameraOrientation.displayRotationDegrees(
                android.view.Surface.ROTATION_270));
    }
}
