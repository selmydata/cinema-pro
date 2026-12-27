package com.sonymobile.cinemapro.util.capability;

import android.media.MediaCodecInfo;
import android.media.MediaCodecList;
import android.os.Bundle;
import com.sonymobile.cinemapro.common.util.CamLog;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class MediaCodecParametersHolder implements ParameterHolder {
    public static final int INVALID_PROFILE = 0;
    private Bundle mParameters;

    private enum Key {
        HDR_VIDEO_RECORDING_PROFILE
    }

    @Override // com.sonymobile.cinemapro.util.capability.ParameterHolder
    public void prepare() {
        if (this.mParameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("prepare parameters from media codec: E");
            }
            Bundle bundle = new Bundle();
            this.mParameters = bundle;
            bundle.putInt(Key.HDR_VIDEO_RECORDING_PROFILE.name(), decideVideoHdrProfile());
            if (CamLog.DEBUG) {
                CamLog.m77d("prepare parameters from media codec: X");
                return;
            }
            return;
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("already prepared");
        }
    }

    public int getVideoHdrProfile() {
        return getParameters().getInt(Key.HDR_VIDEO_RECORDING_PROFILE.name(), 1);
    }

    private Bundle getParameters() {
        if (this.mParameters == null) {
            CamLog.m85w("get parameters but not prepared it.");
            prepare();
        }
        return this.mParameters;
    }

    /* JADX WARN: Code duplicated, block: B:9:0x001c A[PHI: r1
      0x001c: PHI (r1v4 int) = (r1v1 int), (r1v2 int) binds: [B:8:0x001a, B:11:0x0027] A[DONT_GENERATE, DONT_INLINE]] */
    private int decideVideoHdrProfile() {
        List<Integer> supportedEncoderProfiles = getSupportedEncoderProfiles("video/hevc");
        int i = 1;
        if (supportedEncoderProfiles != null && !supportedEncoderProfiles.isEmpty()) {
            int i2 = 4096;
            if (!supportedEncoderProfiles.contains(4096)) {
                i2 = 2;
                i = supportedEncoderProfiles.contains(2) ? i2 : 1;
            }
            if (CamLog.DEBUG) {
                CamLog.m77d("decideVideoHdrProfile: Profile Found: " + i);
            }
        }
        return i;
    }

    private List<Integer> getSupportedEncoderProfiles(String str) {
        ArrayList arrayList = new ArrayList();
        MediaCodecInfo mediaCodecInfoFindEncoderCodec = findEncoderCodec(str);
        if (mediaCodecInfoFindEncoderCodec == null) {
            CamLog.m79e("codec is not found: type = " + str);
            return arrayList;
        }
        MediaCodecInfo.CodecCapabilities capabilitiesForType = mediaCodecInfoFindEncoderCodec.getCapabilitiesForType(str);
        if (capabilitiesForType == null) {
            CamLog.m79e("capabilities is not found: type = " + str + ", codec = " + mediaCodecInfoFindEncoderCodec.getName());
            return arrayList;
        }
        if (capabilitiesForType.profileLevels == null) {
            CamLog.m79e("profileLevel is not found: type = " + str + ", codec = " + mediaCodecInfoFindEncoderCodec.getName());
            return arrayList;
        }
        MediaCodecInfo.CodecProfileLevel[] codecProfileLevelArr = capabilitiesForType.profileLevels;
        for (MediaCodecInfo.CodecProfileLevel codecProfileLevel : codecProfileLevelArr) {
            arrayList.add(Integer.valueOf(codecProfileLevel.profile));
        }
        return arrayList;
    }

    private MediaCodecInfo findEncoderCodec(String str) {
        for (MediaCodecInfo mediaCodecInfo : new MediaCodecList(1).getCodecInfos()) {
            if (mediaCodecInfo.isEncoder()) {
                for (String str2 : mediaCodecInfo.getSupportedTypes()) {
                    if (str.equalsIgnoreCase(str2)) {
                        if (CamLog.DEBUG) {
                            CamLog.m77d("findEncoderCodec: found info for " + str + ": name = " + mediaCodecInfo.getName());
                        }
                        return mediaCodecInfo;
                    }
                }
            }
        }
        CamLog.m81i("Not found CodecInfo for: " + str);
        return null;
    }
}
