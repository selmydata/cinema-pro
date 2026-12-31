package com.selmydata.cinemapro;

import static org.junit.Assert.assertEquals;

import org.junit.Test;

public final class VideoEncoderCapabilitiesTest {
    @Test
    public void fallbackBitrateIsConservativeForFullHdThirtyFps() {
        assertEquals(6_220_800, VideoEncoderCapabilities.fallbackBitrate(1920, 1080, 30));
    }

    @Test
    public void fallbackBitrateIsBoundedForFourKUHD() {
        assertEquals(24_883_200, VideoEncoderCapabilities.fallbackBitrate(3840, 2160, 30));
    }

    @Test
    public void fallbackBitrateHasAReasonableMinimum() {
        assertEquals(2_000_000, VideoEncoderCapabilities.fallbackBitrate(320, 240, 15));
    }

    @Test
    public void fallbackBitrateHasAnUpperLimit() {
        assertEquals(50_000_000, VideoEncoderCapabilities.fallbackBitrate(7680, 4320, 120));
    }
}
