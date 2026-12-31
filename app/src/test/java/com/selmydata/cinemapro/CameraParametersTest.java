package com.selmydata.cinemapro;

import static org.junit.Assert.assertEquals;

import org.junit.Test;

public final class CameraParametersTest {
    @Test
    public void frameDurationUsesSelectedThirtyFpsPeriod() {
        assertEquals(33_333_334L, CameraParameters.frameDurationNs(8_000_000L, 30));
    }

    @Test
    public void frameDurationAdaptsToHighFrameRate() {
        assertEquals(8_333_334L, CameraParameters.frameDurationNs(5_000_000L, 120));
    }

    @Test
    public void longExposureExtendsFrameDurationInsteadOfClippingExposure() {
        assertEquals(100_000_000L, CameraParameters.frameDurationNs(100_000_000L, 60));
    }

    @Test
    public void absentFpsRangeUsesThirtyFpsFallback() {
        assertEquals(33_333_334L, CameraParameters.frameDurationNs(1L, 30));
    }

    @Test
    public void daylightReferenceAtZeroTintIsNeutral() {
        float[] gains = CameraParameters.whiteBalanceGainsForKelvin(5600, 0);
        assertEquals(1f, gains[0], 0.001f);
        assertEquals(1f, gains[1], 0.001f);
        assertEquals(1f, gains[2], 0.001f);
    }

    @Test
    public void warmColorTemperatureRaisesBlueAndGreenCorrectionRelativeToRed() {
        float[] gains = CameraParameters.whiteBalanceGainsForKelvin(3200, 0);
        assertEquals(1f, gains[0], 0.001f);
        org.junit.Assert.assertTrue(gains[1] > gains[0]);
        org.junit.Assert.assertTrue(gains[2] > gains[1]);
    }

    @Test
    public void coolColorTemperatureRaisesRedAndGreenCorrectionRelativeToBlue() {
        float[] gains = CameraParameters.whiteBalanceGainsForKelvin(8000, 0);
        assertEquals(1f, gains[2], 0.001f);
        org.junit.Assert.assertTrue(gains[0] > gains[2]);
        org.junit.Assert.assertTrue(gains[1] > gains[2]);
    }

    @Test
    public void positiveTintRaisesRedAndBlueRelativeToGreen() {
        float[] gains = CameraParameters.whiteBalanceGainsForKelvin(5600, 100);
        assertEquals(1f, gains[1], 0.001f);
        org.junit.Assert.assertTrue(gains[0] > gains[1]);
        org.junit.Assert.assertTrue(gains[2] > gains[1]);
    }

    @Test
    public void negativeTintRaisesGreenRelativeToRedAndBlue() {
        float[] gains = CameraParameters.whiteBalanceGainsForKelvin(5600, -100);
        assertEquals(1f, gains[0], 0.001f);
        assertEquals(1f, gains[2], 0.001f);
        org.junit.Assert.assertTrue(gains[1] > 1f);
    }

    @Test
    public void extremeTemperatureAndTintStayWithinCameraGainLimits() {
        for (int kelvin : new int[]{2000, 10000}) {
            for (int tint : new int[]{-100, 100}) {
                float[] gains = CameraParameters.whiteBalanceGainsForKelvin(kelvin, tint);
                for (float gain : gains) {
                    org.junit.Assert.assertTrue(gain >= 1f && gain <= 8f);
                }
            }
        }
    }
}
