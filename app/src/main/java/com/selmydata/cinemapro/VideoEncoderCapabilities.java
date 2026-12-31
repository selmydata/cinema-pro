package com.selmydata.cinemapro;

import android.media.MediaCodecInfo;
import android.media.MediaCodecList;
import android.util.Range;
import android.util.Size;

/** Conservative AVC bitrate selection bounded by advertised encoder capabilities. */
final class VideoEncoderCapabilities {
    private static final String AVC_MIME = "video/avc";
    private static volatile java.util.List<MediaCodecInfo.VideoCapabilities> cachedAvcCapabilities;

    private VideoEncoderCapabilities() {}

    /**
     * Returns encoder capabilities once per process. Capability enumeration is
     * relatively expensive and is also used while populating the camera picker.
     */
    private static java.util.List<MediaCodecInfo.VideoCapabilities> avcCapabilities() {
        java.util.List<MediaCodecInfo.VideoCapabilities> cached = cachedAvcCapabilities;
        if (cached != null) return cached;
        synchronized (VideoEncoderCapabilities.class) {
            cached = cachedAvcCapabilities;
            if (cached != null) return cached;
            java.util.List<MediaCodecInfo.VideoCapabilities> found = new java.util.ArrayList<>();
            try {
                MediaCodecList codecs = new MediaCodecList(MediaCodecList.REGULAR_CODECS);
                for (MediaCodecInfo codec : codecs.getCodecInfos()) {
                    if (!codec.isEncoder()) continue;
                    for (String type : codec.getSupportedTypes()) {
                        if (!AVC_MIME.equalsIgnoreCase(type)) continue;
                        try {
                            MediaCodecInfo.VideoCapabilities video =
                                    codec.getCapabilitiesForType(type).getVideoCapabilities();
                            if (video != null) found.add(video);
                        } catch (IllegalArgumentException | IllegalStateException ignored) {
                            // Ignore malformed vendor codec entries.
                        }
                    }
                }
            } catch (RuntimeException ignored) {
                // An empty list selects the conservative compatibility fallback below.
            }
            cached = java.util.Collections.unmodifiableList(found);
            cachedAvcCapabilities = cached;
            return cached;
        }
    }

    static boolean supportsSize(Size size) {
        if (size == null || size.getWidth() <= 0 || size.getHeight() <= 0) return false;
        java.util.List<MediaCodecInfo.VideoCapabilities> capabilities = avcCapabilities();
        if (capabilities.isEmpty()) return true;
        for (MediaCodecInfo.VideoCapabilities video : capabilities) {
            try {
                if (video.isSizeSupported(size.getWidth(), size.getHeight())) return true;
            } catch (IllegalArgumentException | IllegalStateException ignored) {
            }
        }
        return false;
    }

    static boolean supportsSizeAndRate(Size size, int frameRate) {
        if (size == null || size.getWidth() <= 0 || size.getHeight() <= 0 || frameRate <= 0) {
            return false;
        }
        java.util.List<MediaCodecInfo.VideoCapabilities> capabilities = avcCapabilities();
        if (capabilities.isEmpty()) return frameRate <= 60;
        for (MediaCodecInfo.VideoCapabilities video : capabilities) {
            try {
                if (video.areSizeAndRateSupported(
                        size.getWidth(), size.getHeight(), frameRate)) return true;
            } catch (IllegalArgumentException | IllegalStateException ignored) {
            }
        }
        return false;
    }

    static int recommendedAvcBitrate(Size size, int frameRate) {
        int fallback = fallbackBitrate(size.getWidth(), size.getHeight(), frameRate);
        int fps = Math.max(1, frameRate);
        Integer conservativeUpperBound = null;
        Integer conservativeLowerBound = null;
        MediaCodecList codecList = new MediaCodecList(MediaCodecList.ALL_CODECS);
        for (MediaCodecInfo codec : codecList.getCodecInfos()) {
            if (!codec.isEncoder()) continue;
            boolean supportsAvc = false;
            for (String type : codec.getSupportedTypes()) {
                if (AVC_MIME.equalsIgnoreCase(type)) {
                    supportsAvc = true;
                    break;
                }
            }
            if (!supportsAvc) continue;
            try {
                MediaCodecInfo.VideoCapabilities video =
                        codec.getCapabilitiesForType(AVC_MIME).getVideoCapabilities();
                if (!video.areSizeAndRateSupported(
                        size.getWidth(), size.getHeight(), fps)) continue;
                Range<Integer> range = video.getBitrateRange();
                if (range == null) continue;
                int upper = range.getUpper();
                int lower = range.getLower();
                conservativeUpperBound = conservativeUpperBound == null
                        ? upper : Math.min(conservativeUpperBound, upper);
                conservativeLowerBound = conservativeLowerBound == null
                        ? lower : Math.max(conservativeLowerBound, lower);
            } catch (IllegalArgumentException | IllegalStateException ignored) {
                // A malformed vendor codec entry must not prevent recording.
            }
        }
        if (conservativeUpperBound == null || conservativeLowerBound == null
                || conservativeLowerBound > conservativeUpperBound) return fallback;
        return Math.max(conservativeLowerBound, Math.min(conservativeUpperBound, fallback));
    }

    static int fallbackBitrate(int width, int height, int frameRate) {
        long target = (long) Math.max(1, width) * Math.max(1, height)
                * Math.max(1, frameRate) / 10L;
        return (int) Math.max(2_000_000L, Math.min(50_000_000L, target));
    }
}
