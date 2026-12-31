package com.selmydata.cinemapro;

import static org.junit.Assert.assertEquals;

import org.junit.Test;

public final class ExposureTimingTest {
    private static final long MS = 1_000_000L;

    @Test
    public void keepsShutterWhenItFitsWithinFrameDuration() {
        assertEquals(20 * MS,
                ExposureTiming.adaptForFrameRate(20 * MS, 1_000L, 1_000 * MS, 30));
    }

    @Test
    public void movesLongExposureToward180DegreesAt30Fps() {
        assertEquals(16_666_666L,
                ExposureTiming.adaptForFrameRate(250 * MS, 1_000L, 1_000 * MS, 30));
    }

    @Test
    public void movesLongExposureToward180DegreesAt60Fps() {
        assertEquals(8_333_333L,
                ExposureTiming.adaptForFrameRate(250 * MS, 1_000L, 1_000 * MS, 60));
    }

    @Test
    public void respectsSensorMaximumBelowThe180DegreeTarget() {
        assertEquals(10 * MS,
                ExposureTiming.adaptForFrameRate(250 * MS, 1_000L, 10 * MS, 30));
    }

    @Test
    public void reportsWhenMinimumExposureCannotFitInsideFrame() {
        assertEquals(-1L,
                ExposureTiming.adaptForFrameRate(20 * MS, 40 * MS, 1_000 * MS, 30));
    }

    @Test
    public void shutterOptionsStayWithinTheSelectedThirtyFpsFrame() {
        java.util.List<Long> values = ExposureTiming.supportedShutterDurationsNs(
                1_000L, 1_000_000_000L, 30);
        org.junit.Assert.assertTrue(values.contains(33_333_333L));
        org.junit.Assert.assertFalse(values.contains(41_666_667L));
    }

    @Test
    public void shutterOptionsAllowOneSixtiethAtSixtyFps() {
        java.util.List<Long> values = ExposureTiming.supportedShutterDurationsNs(
                1_000L, 1_000_000_000L, 60);
        org.junit.Assert.assertTrue(values.contains(16_666_667L));
        org.junit.Assert.assertFalse(values.contains(20_000_000L));
    }

    @Test
    public void shutterOptionsUseSensorBoundaryWhenNoStandardFits() {
        java.util.List<Long> values = ExposureTiming.supportedShutterDurationsNs(
                4_500_000L, 6_000_000L, 60);
        assertEquals(1, values.size());
        assertEquals(6_000_000L, values.get(0).longValue());
    }

    @Test
    public void shutterOptionsAreEmptyWhenSensorMinimumExceedsFrameLimit() {
        java.util.List<Long> values = ExposureTiming.supportedShutterDurationsNs(
                40_000_000L, 1_000_000_000L, 30);
        assertEquals(0, values.size());
    }

    @Test
    public void isoOptionsUseAdvertisedSensorMinimumWhenNoStandardFits() {
        java.util.List<Integer> values = ExposureTiming.supportedIsoValues(73, 75);
        org.junit.Assert.assertEquals(1, values.size());
        org.junit.Assert.assertEquals(Integer.valueOf(73), values.get(0));
    }

    @Test
    public void isoOptionsIncludeOnlyStandardValuesWithinSensorRange() {
        java.util.List<Integer> values = ExposureTiming.supportedIsoValues(100, 400);
        org.junit.Assert.assertEquals(java.util.Arrays.asList(100, 125, 160, 200, 250, 320, 400),
                values);
    }

    @Test
    public void isoOptionsRejectInvalidSensorRanges() {
        org.junit.Assert.assertTrue(ExposureTiming.supportedIsoValues(800, 400).isEmpty());
        org.junit.Assert.assertTrue(ExposureTiming.supportedIsoValues(0, 400).isEmpty());
    }

    @Test
    public void rejectsInvalidRangesAndFrameRates() {
        assertEquals(-1L, ExposureTiming.adaptForFrameRate(10 * MS, 1_000L, 100L, 30));
        assertEquals(-1L, ExposureTiming.adaptForFrameRate(10 * MS, 1_000L, 100 * MS, 0));
    }
}
