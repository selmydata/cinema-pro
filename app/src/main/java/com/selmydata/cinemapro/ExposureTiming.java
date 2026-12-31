package com.selmydata.cinemapro;

/** Frame-rate-aware manual shutter limits for Camera2 video capture. */
final class ExposureTiming {
    private static final long NANOS_PER_SECOND = 1_000_000_000L;

    private ExposureTiming() {}

    /**
     * Keeps manual exposure within the frame duration. If the selected exposure no longer
     * fits, it moves toward a 180-degree shutter while respecting the sensor's advertised
     * exposure range. Returns -1 when the sensor cannot expose within one frame at this FPS.
     */
    static long adaptForFrameRate(long exposureNs, long minimumNs, long maximumNs, int fps) {
        if (fps <= 0 || minimumNs <= 0L || maximumNs < minimumNs) return -1L;
        long frameLimit = NANOS_PER_SECOND / fps;
        long upper = Math.min(maximumNs, frameLimit);
        if (upper < minimumNs) return -1L;

        long bounded = Math.max(minimumNs, Math.min(maximumNs, exposureNs));
        if (bounded <= upper) return bounded;

        long shutter180 = (NANOS_PER_SECOND / 2L) / fps;
        return Math.max(minimumNs, Math.min(upper, shutter180));
    }
}
