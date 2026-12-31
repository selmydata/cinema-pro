package com.selmydata.cinemapro;

import static org.junit.Assert.assertEquals;

import android.util.Range;

import org.junit.Test;

public final class CameraParametersTest {
    @Test
    public void frameDurationUsesSelectedThirtyFpsPeriod() {
        assertEquals(33_333_334L, CameraParameters.frameDurationNs(
                8_000_000L, new Range<>(30, 30)));
    }

    @Test
    public void frameDurationAdaptsToHighFrameRate() {
        assertEquals(8_333_334L, CameraParameters.frameDurationNs(
                5_000_000L, new Range<>(120, 120)));
    }

    @Test
    public void longExposureExtendsFrameDurationInsteadOfClippingExposure() {
        assertEquals(100_000_000L, CameraParameters.frameDurationNs(
                100_000_000L, new Range<>(60, 60)));
    }

    @Test
    public void absentFpsRangeUsesThirtyFpsFallback() {
        assertEquals(33_333_334L, CameraParameters.frameDurationNs(1L, null));
    }
}
