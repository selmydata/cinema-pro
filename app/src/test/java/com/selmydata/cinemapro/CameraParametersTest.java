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
    public void customWhiteBalanceNormalizesEveryChannelAgainstTheMinimum() {
        float[] gains = CameraParameters.normalizeWhiteBalanceGains(200f, 100f, 50f, 0);
        assertEquals(4f, gains[0], 0.001f);
        assertEquals(2f, gains[1], 0.001f);
        assertEquals(1f, gains[2], 0.001f);
    }

    @Test
    public void positiveTintPreservesARealBlueChannelAdjustment() {
        float[] gains = CameraParameters.normalizeWhiteBalanceGains(100f, 100f, 100f, 20);
        assertEquals(1.44f, gains[0], 0.001f);
        assertEquals(1.2f, gains[1], 0.001f);
        assertEquals(1f, gains[2], 0.001f);
    }

    @Test
    public void negativeTintMovesTheBalanceInTheOppositeDirection() {
        float[] gains = CameraParameters.normalizeWhiteBalanceGains(100f, 100f, 100f, -20);
        assertEquals(1f, gains[0], 0.001f);
        assertEquals(1.25f, gains[1], 0.001f);
        assertEquals(1.5625f, gains[2], 0.001f);
    }

    @Test
    public void invalidWhiteBalanceChannelFallsBackToNeutralGain() {
        float[] gains = CameraParameters.normalizeWhiteBalanceGains(Float.NaN, 1f, 1f, 0);
        assertEquals(1f, gains[0], 0.001f);
        assertEquals(1f, gains[1], 0.001f);
        assertEquals(1f, gains[2], 0.001f);
    }
}
