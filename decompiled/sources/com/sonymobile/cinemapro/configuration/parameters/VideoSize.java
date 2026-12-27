package com.sonymobile.cinemapro.configuration.parameters;

import android.graphics.Rect;
import android.text.TextUtils;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.CameraCapabilityList;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import com.sonymobile.cinemapro.util.capability.VideoConfigurationMap;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public enum VideoSize implements UserSettingValue {
    _3840_2160(new Rect(0, 0, 3840, 2160)),
    _3840_1644(new Rect(0, 0, 3840, 1644)),
    _2520_1080(new Rect(0, 0, 2520, 1080)),
    _1920_1080(new Rect(0, 0, 1920, 1080)),
    UHD(new Rect(0, 0, 3840, 1644)),
    QUHD(new Rect(0, 0, 2520, 1080));

    public static final String TAG = "VideoSize";
    private static final int sParameterTextId = -1;
    private Rect mVideoRect;

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getIconId() {
        return -1;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getKeyTextId() {
        return -1;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getTextId() {
        return -1;
    }

    VideoSize(Rect rect) {
        this.mVideoRect = rect;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public void apply(UserSettingApplicable userSettingApplicable) {
        userSettingApplicable.set(this);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public UserSettingKey getKey() {
        return UserSettingKey.VIDEO_SIZE;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public String getValue() {
        return toString();
    }

    public static VideoSize valueOf(CapturingMode capturingMode, String str) {
        if (TextUtils.isEmpty(str)) {
            if (CamLog.DEBUG) {
                CamLog.m77d("value is empty.");
            }
            return null;
        }
        try {
            int i = C10221.f256x7f0f2270[valueOf(str).ordinal()];
            if (i == 1) {
                return _3840_1644;
            }
            if (i == 2) {
                return _2520_1080;
            }
            for (VideoSize videoSize : getOptions(capturingMode)) {
                if (videoSize == valueOf(str)) {
                    return videoSize;
                }
            }
            return null;
        } catch (IllegalArgumentException unused) {
            CamLog.m79e("Argument value does not exist in enum. value = [ " + str + " ]");
        }
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.configuration.parameters.VideoSize$1 */
    static /* synthetic */ class C10221 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoSize */
        static final /* synthetic */ int[] f256x7f0f2270;

        static {
            int[] iArr = new int[VideoSize.values().length];
            f256x7f0f2270 = iArr;
            try {
                iArr[VideoSize.UHD.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f256x7f0f2270[VideoSize.QUHD.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    public static VideoSize[] getOptions(CapturingMode capturingMode) {
        ArrayList arrayList = new ArrayList();
        if (PlatformCapability.isPrepared()) {
            CameraCapabilityList cameraCapability = PlatformCapability.getCameraCapability(CameraInfoUtil.getCameraId(capturingMode));
            List<VideoConfigurationMap> list = cameraCapability.VIDEO_CONFIGURATION_MAP.get();
            for (VideoSize videoSize : getExpectedOptions(cameraCapability.RESOLUTION_CAPABILITY.get().getVideoSizeOptions())) {
                for (VideoConfigurationMap videoConfigurationMap : list) {
                    if (equals(videoSize.mVideoRect, new Rect(0, 0, videoConfigurationMap.width, videoConfigurationMap.height))) {
                        if (arrayList.contains(videoSize)) {
                            break;
                        }
                        arrayList.add(videoSize);
                    }
                }
            }
        } else {
            arrayList.add(getDefaultValue(CameraInfoUtil.getCameraId(capturingMode)));
        }
        return (VideoSize[]) arrayList.toArray(new VideoSize[0]);
    }

    private static boolean equals(Rect rect, Rect rect2) {
        return rect.width() == rect2.width() && rect.height() == rect2.height();
    }

    private static VideoSize[] getExpectedOptions(String[] strArr) {
        ArrayList arrayList = new ArrayList();
        if (strArr != null) {
            for (String str : strArr) {
                arrayList.add((VideoSize) valueOf(VideoSize.class, str));
            }
            return (VideoSize[]) arrayList.toArray(new VideoSize[0]);
        }
        return values();
    }

    public static VideoSize getDefaultValue(CameraInfo.CameraId cameraId) {
        if (PlatformCapability.isPrepared()) {
            return valueOf(PlatformCapability.getCameraCapability(cameraId).RESOLUTION_CAPABILITY.get().getDefaultVideoSize());
        }
        return _3840_1644;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public String getName() {
        return getClass().getName();
    }

    public Rect getVideoRect() {
        return this.mVideoRect;
    }

    public float getAspect() {
        return (this.mVideoRect.width() * 1.0f) / this.mVideoRect.height();
    }
}
