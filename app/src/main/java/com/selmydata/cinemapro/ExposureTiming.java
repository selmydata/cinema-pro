package com.selmydata.cinemapro;

import java.util.ArrayList;
import java.util.List;

/** Frame-rate-aware manual shutter limits for Camera2 video capture. */
final class ExposureTiming {
    private static final long NANOS_PER_SECOND = 1_000_000_000L;
    private static final long[] STANDARD_SHUTTER_DURATIONS_NS = {
            125_000L, 250_000L, 500_000L, 1_000_000L,
            2_000_000L, 4_000_000L, 8_000_000L, 16_666_667L,
            20_000_000L, 33_333_333L, 41_666_667L, 66_666_667L,
            100_000_000L, 250_000_000L, 500_000_000L, 1_000_000_000L
    };

    private static final int[] STANDARD_ISO_VALUES = {
            50, 64, 80, 100, 125, 160, 200, 250, 320, 400,
            500, 640, 800, 1000, 1250, 1600, 2000, 2500, 3200, 4000, 5000, 6400
    };

    private ExposureTiming() {}

    /** Standard sensitivity choices, with a valid sensor-boundary fallback. */
    static List<Integer> supportedIsoValues(int minimumIso, int maximumIso) {
        List<Integer> values = new ArrayList<>();
        if (minimumIso <= 0 || maximumIso < minimumIso) return values;
        for (int value : STANDARD_ISO_VALUES) {
            if (value >= minimumIso && value <= maximumIso) values.add(value);
        }
        if (values.isEmpty()) values.add(minimumIso);
        return values;
    }

    /**
     * Keeps manual exposure within the frame duration. If the selected exposure no longer
     * fits, it moves toward a 180-degree shutter while respecting the sensor's advertised
     * exposure range. Returns -1 when the sensor cannot expose within one frame at this FPS.
     */
    static long frameLimitNs(int fps) {
        if (fps <= 0) return -1L;
        return (NANOS_PER_SECOND + fps - 1L) / fps;
    }

    /**
     * Standard manual shutter choices that fit inside one frame at the selected
     * project rate. The sensor's maximum exposure and minimum exposure are both
     * respected; an exact sensor boundary is retained when no standard value fits.
     */
    static List<Long> supportedShutterDurationsNs(long minimumNs, long maximumNs, int fps) {
        List<Long> values = new ArrayList<>();
        long frameLimit = frameLimitNs(fps);
        if (frameLimit <= 0L || minimumNs <= 0L || maximumNs < minimumNs) return values;
        long upper = Math.min(maximumNs, frameLimit);
        if (upper < minimumNs) return values;
        for (long value : STANDARD_SHUTTER_DURATIONS_NS) {
            if (value >= minimumNs && value <= upper) values.add(value);
        }
        if (values.isEmpty()) values.add(upper);
        return values;
    }

    static long adaptForFrameRate(long exposureNs, long minimumNs, long maximumNs, int fps) {
        if (fps <= 0 || minimumNs <= 0L || maximumNs < minimumNs) return -1L;
        long frameLimit = frameLimitNs(fps);
        long upper = Math.min(maximumNs, frameLimit);
        if (upper < minimumNs) return -1L;

        long bounded = Math.max(minimumNs, Math.min(maximumNs, exposureNs));
        if (bounded <= upper) return bounded;

        long shutter180 = (NANOS_PER_SECOND / 2L) / fps;
        return Math.max(minimumNs, Math.min(upper, shutter180));
    }
}
