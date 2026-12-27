package com.sonymobile.cinemapro.recorder;

import android.graphics.Rect;
import android.media.MediaCodec;
import android.media.MediaCodecList;
import android.media.MediaCrypto;
import android.media.MediaFormat;
import android.view.Surface;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.configuration.parameters.CaptureFps;
import com.sonymobile.cinemapro.configuration.parameters.Fps;
import com.sonymobile.cinemapro.configuration.parameters.VideoHdr;
import com.sonymobile.cinemapro.configuration.parameters.VideoSize;
import com.sonymobile.cinemapro.util.FpsUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class RecordingProfile {
    public static final int HIGH_BIT_RATE_THRESHOLD_FOR_SD = 55000000;
    public static final int I_FRAME_INTERVAL_SECONDS = 1;
    public static final int MIN_RECORDING_DURATION = 1;
    public static final int VIDEO_AUDIO_BIT_RATE_AAC = 156000;
    public static final int VIDEO_AUDIO_SAMPLE_RATE = 48000;
    public static final int VIDEO_BIT_RATE_1920_1080_30FPS = 17500000;
    public static final int VIDEO_BIT_RATE_2520_1080_HDR_120FPS = 140000000;
    public static final int VIDEO_BIT_RATE_2520_1080_HDR_24FPS = 23000000;
    public static final int VIDEO_BIT_RATE_2520_1080_HDR_25FPS = 24000000;
    public static final int VIDEO_BIT_RATE_2520_1080_HDR_30FPS = 29000000;
    public static final int VIDEO_BIT_RATE_2520_1080_HDR_60FPS = 45000000;
    public static final int VIDEO_BIT_RATE_3840_1644_HDR_120FPS = 140000000;
    public static final int VIDEO_BIT_RATE_3840_1644_HDR_24FPS = 55000000;
    public static final int VIDEO_BIT_RATE_3840_1644_HDR_25FPS = 55000000;
    public static final int VIDEO_BIT_RATE_3840_1644_HDR_30FPS = 55000000;
    public static final int VIDEO_BIT_RATE_3840_1644_HDR_60FPS = 90000000;
    public static final int VIDEO_BIT_RATE_3840_2160_30FPS = 35000000;
    private static MediaCodec sEncoder;
    private final int audioBitRate;
    private final int audioChannels;
    private final int audioCodec;
    private final int audioSampleRate;
    private final RecorderParameters.DataSpace dataSpace;
    private final String extension;
    private final int fileFormat;
    private final boolean isHdr;
    private final String mimeType;
    private final long minFileSize;
    private final int operatingRate;
    private final int progressInterval;
    private final int videoBitRate;
    private final int videoBitRateMode;
    private final double videoCaptureRate;
    private final int videoCodec;
    private final int videoFrameHeight;
    private final int videoFrameRate;
    private final int videoFrameWidth;

    private RecordingProfile(int i, int i2, double d, int i3, int i4, int i5, int i6, int i7, int i8, int i9, int i10, int i11, int i12, String str, String str2, long j, int i13, RecorderParameters.DataSpace dataSpace, boolean z) {
        this.fileFormat = i;
        this.videoFrameRate = i2;
        this.videoCaptureRate = d;
        this.videoFrameWidth = i3;
        this.videoFrameHeight = i4;
        this.videoBitRate = i5;
        this.videoBitRateMode = i6;
        this.videoCodec = i7;
        this.audioBitRate = i8;
        this.audioChannels = i9;
        this.audioSampleRate = i10;
        this.audioCodec = i11;
        this.operatingRate = i12;
        this.extension = str;
        this.mimeType = str2;
        this.minFileSize = j;
        this.progressInterval = i13;
        this.dataSpace = dataSpace;
        this.isHdr = z;
    }

    public String getExtension() {
        return this.extension;
    }

    public String getMime() {
        return this.mimeType;
    }

    public int getProgressInterval() {
        return this.progressInterval;
    }

    public static class Builder {
        private int mAudioBitRate;
        private int mAudioChannels;
        private int mAudioCodec;
        private int mAudioSampleRate;
        private CaptureFps mCaptureFps;
        private int mFileFormat;
        private Fps mFps;
        private boolean mIsIntelligentActive;
        private int mOperatingRate;
        private int mVideoBitRate;
        private int mVideoBitRateMode;
        private int mVideoCaptureBitRate;
        private double mVideoCaptureRate;
        private int mVideoCodec;
        private int mVideoFrameHeight;
        private int mVideoFrameRate;
        private int mVideoFrameWidth;
        private VideoHdr mVideoHdr;
        private VideoSize mVideoSize;

        public Builder videoSize(VideoSize videoSize) {
            this.mVideoSize = videoSize;
            return this;
        }

        public Builder videoHdr(VideoHdr videoHdr) {
            this.mVideoHdr = videoHdr;
            return this;
        }

        public Builder fps(Fps fps) {
            this.mFps = fps;
            return this;
        }

        public Builder captureFps(CaptureFps captureFps) {
            this.mCaptureFps = captureFps;
            return this;
        }

        public Builder intelligentActive(boolean z) {
            this.mIsIntelligentActive = z;
            return this;
        }

        public RecordingProfile build() {
            int i;
            int i2;
            setupRecordingProfile();
            long jComputeSize = RecordingProfile.computeSize(this.mAudioBitRate, this.mVideoCaptureBitRate, 1L);
            if (this.mVideoHdr == VideoHdr.HDR_ON) {
                i = 6;
                i2 = 7;
            } else {
                i = this.mVideoFrameHeight >= 720 ? 1 : 4;
                i2 = 3;
            }
            return new RecordingProfile(this.mFileFormat, this.mVideoFrameRate, this.mVideoCaptureRate, this.mVideoFrameWidth, this.mVideoFrameHeight, this.mVideoBitRate, this.mVideoBitRateMode, this.mVideoCodec, this.mAudioBitRate, this.mAudioChannels, this.mAudioSampleRate, this.mAudioCodec, this.mOperatingRate, ".mp4", "video/mp4", jComputeSize, 50, new RecorderParameters.DataSpace(i, i2, 2), this.mVideoHdr == VideoHdr.HDR_ON);
        }

        private void setupRecordingProfile() {
            this.mFileFormat = 2;
            this.mVideoCodec = 5;
            this.mVideoBitRateMode = 1;
            this.mVideoFrameRate = this.mFps.getFpsIntValue();
            this.mVideoCaptureRate = this.mCaptureFps.getCaptureFpsIntValue();
            this.mAudioCodec = 3;
            this.mAudioBitRate = RecordingProfile.VIDEO_AUDIO_BIT_RATE_AAC;
            this.mAudioSampleRate = RecordingProfile.VIDEO_AUDIO_SAMPLE_RATE;
            this.mAudioChannels = AudioDeviceManager.getInstance().getAudioChannelsCount();
            if (this.mVideoFrameRate != this.mVideoCaptureRate || this.mIsIntelligentActive || FpsUtil.INSTANCE.isHighSpeedFps(this.mVideoFrameRate)) {
                this.mOperatingRate = 120;
            } else {
                this.mOperatingRate = 0;
            }
            int videoBitrate = RecordingProfile.getVideoBitrate(this.mVideoSize, this.mCaptureFps);
            this.mVideoCaptureBitRate = videoBitrate;
            this.mVideoBitRate = (int) (((double) videoBitrate) * (((double) this.mVideoFrameRate) / this.mVideoCaptureRate));
            Rect videoRect = this.mVideoSize.getVideoRect();
            if (videoRect.width() == this.mVideoFrameWidth && videoRect.height() == this.mVideoFrameHeight) {
                return;
            }
            this.mVideoFrameWidth = videoRect.width();
            this.mVideoFrameHeight = videoRect.height();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static long computeSize(long j, long j2, long j3) {
        return (((j + j2) * j3) / 8) / 1000;
    }

    public int getFileFormat() {
        return this.fileFormat;
    }

    public int getVideoFrameRate() {
        return this.videoFrameRate;
    }

    public double getVideoCaptureRate() {
        return this.videoCaptureRate;
    }

    public boolean isHighSpeedRecording() {
        return FpsUtil.INSTANCE.isHighSpeedFps((int) this.videoCaptureRate);
    }

    public int getVideoFrameWidth() {
        return this.videoFrameWidth;
    }

    public int getVideoFrameHeight() {
        return this.videoFrameHeight;
    }

    public int getVideoBitRate() {
        return this.videoBitRate;
    }

    public int getVideoBitRateMode() {
        return this.videoBitRateMode;
    }

    public int getVideoCodec() {
        return this.videoCodec;
    }

    public int getAudioBitRate() {
        return this.audioBitRate;
    }

    public int getAudioChannels() {
        return this.audioChannels;
    }

    public int getAudioSampleRate() {
        return this.audioSampleRate;
    }

    public int getAudioCodec() {
        return this.audioCodec;
    }

    public boolean getIsHdr() {
        return this.isHdr;
    }

    public RecorderParameters.DataSpace getDataSpace() {
        return this.dataSpace;
    }

    public int getOperatingRate() {
        return this.operatingRate;
    }

    public long getMinFileSize() {
        return this.minFileSize;
    }

    public int getVideoEncodingProfile() {
        if (this.isHdr) {
            return PlatformCapability.getVideoHdrRecordingProfile();
        }
        return getVideoCodec() == 2 ? 8 : 1;
    }

    public int getVideoEncodingProfileLevel() {
        if (this.videoCodec == 5) {
            return HevcProfileLevel.getHevcProfileLevel(this.videoFrameWidth, this.videoFrameHeight, this.videoFrameRate, this.videoCaptureRate, this.videoBitRate);
        }
        return AvcProfileLevel.getAvcProfileLevel(this.videoFrameWidth, this.videoFrameHeight, this.videoFrameRate, this.videoCaptureRate, this.videoBitRate);
    }

    public boolean compare(RecordingProfile recordingProfile) {
        if (this == recordingProfile) {
            return true;
        }
        return recordingProfile != null && getClass() == recordingProfile.getClass() && recordingProfile.dataSpace != null && this.isHdr == recordingProfile.isHdr && this.minFileSize == recordingProfile.minFileSize && this.dataSpace.range == recordingProfile.dataSpace.range && this.dataSpace.standard == recordingProfile.dataSpace.standard && this.dataSpace.transfer == recordingProfile.dataSpace.transfer && this.extension.equals(recordingProfile.extension) && this.mimeType.equals(recordingProfile.mimeType) && this.progressInterval == recordingProfile.progressInterval && this.fileFormat == recordingProfile.fileFormat && this.videoFrameRate == recordingProfile.videoFrameRate && this.videoCaptureRate == recordingProfile.videoCaptureRate && this.videoFrameWidth == recordingProfile.videoFrameWidth && this.videoFrameHeight == recordingProfile.videoFrameHeight && this.videoBitRate == recordingProfile.videoBitRate && this.videoBitRateMode == recordingProfile.videoBitRateMode && this.videoCodec == recordingProfile.videoCodec && this.audioBitRate == recordingProfile.audioBitRate && this.audioChannels == recordingProfile.audioChannels && this.audioSampleRate == recordingProfile.audioSampleRate && this.audioCodec == recordingProfile.audioCodec && this.operatingRate == recordingProfile.operatingRate;
    }

    public static Surface setupRecordingSurface(RecordingProfile recordingProfile) {
        Surface surfaceCreatePersistentInputSurface = MediaCodec.createPersistentInputSurface();
        setupEncoder(createMediaFormat(recordingProfile), surfaceCreatePersistentInputSurface);
        return surfaceCreatePersistentInputSurface;
    }

    public static void releaseEncoder() {
        if (sEncoder == null) {
            return;
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("releaseEncoder");
        }
        sEncoder.start();
        sEncoder.stop();
        sEncoder.release();
        sEncoder = null;
    }

    public static boolean isHighBitrateForSDcard(VideoSize videoSize, Fps fps) {
        return isHighBitrateForSDcard(videoSize, FpsUtil.getCaptureFpsSameAsFps(fps));
    }

    public static boolean isHighBitrateForSDcard(VideoSize videoSize, CaptureFps captureFps) {
        return (PlatformCapability.isNagaraBoard() || PlatformCapability.isSagamiBoard()) && getVideoBitrate(videoSize, captureFps) > 55000000;
    }

    private static void setupEncoder(MediaFormat mediaFormat, Surface surface) {
        releaseEncoder();
        if (CamLog.DEBUG) {
            CamLog.m77d("setupEncoder");
        }
        try {
            MediaCodec mediaCodecCreateByCodecName = MediaCodec.createByCodecName(new MediaCodecList(0).findEncoderForFormat(mediaFormat));
            sEncoder = mediaCodecCreateByCodecName;
            mediaCodecCreateByCodecName.configure(mediaFormat, (Surface) null, (MediaCrypto) null, 1);
            sEncoder.setInputSurface(surface);
            if (CamLog.VERBOSE) {
                dumpMediaFormatParameters(mediaFormat);
            }
        } catch (IOException e) {
            if (CamLog.VERBOSE) {
                dumpMediaFormatParameters(mediaFormat);
            }
            throw new RuntimeException("unknown codec e : " + e);
        }
    }

    private static MediaFormat createMediaFormat(RecordingProfile recordingProfile) {
        MediaFormat mediaFormatCreateVideoFormat = MediaFormat.createVideoFormat(recordingProfile.getVideoCodec() == 5 ? "video/hevc" : "video/avc", recordingProfile.getVideoFrameWidth(), recordingProfile.getVideoFrameHeight());
        mediaFormatCreateVideoFormat.setInteger("color-format", 2130708361);
        mediaFormatCreateVideoFormat.setInteger("bitrate", recordingProfile.getVideoBitRate());
        mediaFormatCreateVideoFormat.setInteger("frame-rate", recordingProfile.getVideoFrameRate());
        mediaFormatCreateVideoFormat.setInteger("priority", 0);
        if (recordingProfile.getVideoFrameRate() != recordingProfile.getVideoCaptureRate()) {
            mediaFormatCreateVideoFormat.setInteger("capture-rate", (int) recordingProfile.getVideoCaptureRate());
        }
        mediaFormatCreateVideoFormat.setInteger("i-frame-interval", 1);
        if (recordingProfile.getOperatingRate() > 0) {
            mediaFormatCreateVideoFormat.setInteger("operating-rate", recordingProfile.getOperatingRate());
            mediaFormatCreateVideoFormat.setString("ts-schema", "none");
        }
        mediaFormatCreateVideoFormat.setInteger("profile", recordingProfile.getVideoEncodingProfile());
        mediaFormatCreateVideoFormat.setInteger("level", recordingProfile.getVideoEncodingProfileLevel());
        mediaFormatCreateVideoFormat.setInteger("color-standard", recordingProfile.getDataSpace().standard);
        mediaFormatCreateVideoFormat.setInteger("color-transfer", recordingProfile.getDataSpace().transfer);
        mediaFormatCreateVideoFormat.setInteger("color-range", recordingProfile.getDataSpace().range);
        if (recordingProfile.getVideoBitRateMode() >= 0) {
            mediaFormatCreateVideoFormat.setInteger("bitrate-mode", recordingProfile.getVideoBitRateMode());
        }
        return mediaFormatCreateVideoFormat;
    }

    public static void dumpMediaFormatParameters(MediaFormat mediaFormat) {
        CamLog.m77d("##### ##### dumpSetMediaFormatParameters ##### #####");
        dumpMediaFormatIntParameter("color-format", mediaFormat);
        dumpMediaFormatIntParameter("bitrate", mediaFormat);
        dumpMediaFormatIntParameter("bitrate-mode", mediaFormat);
        dumpMediaFormatIntParameter("frame-rate", mediaFormat);
        dumpMediaFormatIntParameter("i-frame-interval", mediaFormat);
        dumpMediaFormatIntParameter("priority", mediaFormat);
        dumpMediaFormatIntParameter("operating-rate", mediaFormat);
        dumpMediaFormatStringParameter("ts-schema", mediaFormat);
        dumpMediaFormatIntParameter("profile", mediaFormat);
        dumpMediaFormatIntParameter("level", mediaFormat);
        dumpMediaFormatIntParameter("color-standard", mediaFormat);
        dumpMediaFormatIntParameter("color-transfer", mediaFormat);
        dumpMediaFormatIntParameter("color-range", mediaFormat);
    }

    private static void dumpMediaFormatIntParameter(String str, MediaFormat mediaFormat) {
        try {
            CamLog.m77d("##### " + str + " , value = " + mediaFormat.getInteger(str));
        } catch (NullPointerException unused) {
            CamLog.m77d("##### " + str + " , value = null");
        }
    }

    private static void dumpMediaFormatStringParameter(String str, MediaFormat mediaFormat) {
        try {
            CamLog.m77d("##### " + str + " , value = " + mediaFormat.getString(str));
        } catch (NullPointerException unused) {
            CamLog.m77d("##### " + str + " , value = null");
        }
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.recorder.RecordingProfile$1 */
    static /* synthetic */ class C10911 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$CaptureFps */
        static final /* synthetic */ int[] f270xa3393aef;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoSize */
        static final /* synthetic */ int[] f271x7f0f2270;

        static {
            int[] iArr = new int[VideoSize.values().length];
            f271x7f0f2270 = iArr;
            try {
                iArr[VideoSize._3840_2160.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f271x7f0f2270[VideoSize._3840_1644.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f271x7f0f2270[VideoSize.UHD.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f271x7f0f2270[VideoSize._2520_1080.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f271x7f0f2270[VideoSize.QUHD.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f271x7f0f2270[VideoSize._1920_1080.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            int[] iArr2 = new int[CaptureFps.values().length];
            f270xa3393aef = iArr2;
            try {
                iArr2[CaptureFps.CAPTURE_FPS_24.ordinal()] = 1;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f270xa3393aef[CaptureFps.CAPTURE_FPS_25.ordinal()] = 2;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                f270xa3393aef[CaptureFps.CAPTURE_FPS_30.ordinal()] = 3;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                f270xa3393aef[CaptureFps.CAPTURE_FPS_60.ordinal()] = 4;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                f270xa3393aef[CaptureFps.CAPTURE_FPS_119_88.ordinal()] = 5;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                f270xa3393aef[CaptureFps.CAPTURE_FPS_120.ordinal()] = 6;
            } catch (NoSuchFieldError unused12) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int getVideoBitrate(VideoSize videoSize, CaptureFps captureFps) {
        int i;
        int i2 = C10911.f271x7f0f2270[videoSize.ordinal()];
        if (i2 == 1) {
            return VIDEO_BIT_RATE_3840_2160_30FPS;
        }
        if (i2 == 2 || i2 == 3) {
            int i3 = C10911.f270xa3393aef[captureFps.ordinal()];
            i = 55000000;
            switch (i3) {
                case 4:
                    return VIDEO_BIT_RATE_3840_1644_HDR_60FPS;
                case 5:
                case 6:
                    return 140000000;
            }
        }
        if (i2 != 4 && i2 != 5) {
            return VIDEO_BIT_RATE_1920_1080_30FPS;
        }
        int i4 = C10911.f270xa3393aef[captureFps.ordinal()];
        i = VIDEO_BIT_RATE_2520_1080_HDR_24FPS;
        switch (i4) {
            case 2:
                return VIDEO_BIT_RATE_2520_1080_HDR_25FPS;
            case 3:
                return VIDEO_BIT_RATE_2520_1080_HDR_30FPS;
            case 4:
                return VIDEO_BIT_RATE_2520_1080_HDR_60FPS;
            case 5:
            case 6:
                return 140000000;
        }
        return i;
    }
}
