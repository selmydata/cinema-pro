package com.sonymobile.cinemapro.configuration.parameters;

import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.device.CameraParameters;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.CameraCapabilityList;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public enum FocusMode implements UserSettingValue {
    SINGLE(-1, -1, CameraParameters.FOCUS_MODE_CONTINUOUS_PICTURE, CameraParameters.FOCUS_MODE_CONTINUOUS_VIDEO, CameraParameters.FOCUS_AREA_CENTER, true),
    FIXED(-1, -1, CameraParameters.FOCUS_MODE_FIXED, CameraParameters.FOCUS_MODE_FIXED, CameraParameters.FOCUS_AREA_CENTER, false),
    FACE_DETECTION(-1, -1, CameraParameters.FOCUS_MODE_CONTINUOUS_PICTURE, CameraParameters.FOCUS_MODE_CONTINUOUS_VIDEO, CameraParameters.FOCUS_AREA_CENTER, true),
    TOUCH_FOCUS(-1, -1, CameraParameters.FOCUS_MODE_CONTINUOUS_PICTURE, "auto", CameraParameters.FOCUS_AREA_CENTER, true),
    INFINITY(-1, -1, CameraParameters.FOCUS_MODE_INFINITY, CameraParameters.FOCUS_MODE_INFINITY, CameraParameters.FOCUS_AREA_CENTER, true),
    OBJECT_TRACKING(-1, -1, CameraParameters.FOCUS_MODE_CONTINUOUS_PICTURE, CameraParameters.FOCUS_MODE_CONTINUOUS_VIDEO, CameraParameters.FOCUS_AREA_CENTER, true);

    public static final String TAG = "FocusMode";
    private static final int sParameterTextId = -1;
    private final String mFocusArea;
    private final int mIconId;
    private final boolean mSuccessSound;
    private final int mTextId;
    private String mValue;
    private String mValueForVideo;

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getKeyTextId() {
        return -1;
    }

    FocusMode(int i, int i2, String str, String str2, String str3, boolean z) {
        this.mIconId = i;
        this.mTextId = i2;
        this.mValue = str;
        this.mValueForVideo = str2;
        this.mFocusArea = str3;
        this.mSuccessSound = z;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public void apply(UserSettingApplicable userSettingApplicable) {
        userSettingApplicable.set(this);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public UserSettingKey getKey() {
        return UserSettingKey.FOCUS_MODE;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getIconId() {
        return this.mIconId;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getTextId() {
        return this.mTextId;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public String getValue() {
        return this.mValue;
    }

    public String getValueForVideo() {
        return this.mValueForVideo;
    }

    public String getFocusArea() {
        return this.mFocusArea;
    }

    public boolean isSuccessSound() {
        return this.mSuccessSound;
    }

    public static FocusMode[] getOptions(CapturingMode capturingMode) {
        ArrayList arrayList = new ArrayList();
        if (PlatformCapability.isPrepared()) {
            CameraCapabilityList cameraCapability = PlatformCapability.getCameraCapability(CameraInfoUtil.getCameraId(capturingMode));
            List<String> list = cameraCapability.FOCUS_MODE.get();
            List<String> list2 = cameraCapability.FOCUS_AREA.get();
            if (!list.isEmpty()) {
                ArrayList<FocusMode> arrayList2 = new ArrayList();
                for (FocusMode focusMode : values()) {
                    if (list.contains(focusMode.getValue())) {
                        arrayList2.add(focusMode);
                    }
                }
                if (list2.isEmpty()) {
                    arrayList = arrayList2;
                } else {
                    for (FocusMode focusMode2 : arrayList2) {
                        if (list2.contains(focusMode2.getFocusArea())) {
                            arrayList.add(focusMode2);
                        }
                    }
                }
                if (cameraCapability.MAX_NUM_FACE.get().intValue() < 1) {
                    remove(FACE_DETECTION, arrayList);
                }
                if (cameraCapability.MAX_NUM_FOCUS_AREA.get().intValue() < 1) {
                    remove(TOUCH_FOCUS, arrayList);
                }
                if (!cameraCapability.OBJECT_TRACKING.get().booleanValue()) {
                    remove(OBJECT_TRACKING, arrayList);
                }
            }
        } else {
            arrayList.add(TOUCH_FOCUS);
        }
        return (FocusMode[]) arrayList.toArray(new FocusMode[0]);
    }

    private static void remove(FocusMode focusMode, List<FocusMode> list) {
        if (list.contains(focusMode)) {
            list.remove(focusMode);
        }
    }

    private static FocusMode[] getExpectedOptions(String[] strArr) {
        ArrayList arrayList = new ArrayList();
        if (strArr != null) {
            for (String str : strArr) {
                arrayList.add((FocusMode) valueOf(FocusMode.class, str));
            }
            return (FocusMode[]) arrayList.toArray(new FocusMode[0]);
        }
        return values();
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public String getName() {
        return getClass().getName();
    }

    public static FocusMode getDefaultValue(CapturingMode capturingMode) {
        if (PlatformCapability.isFocusSupported(CameraInfoUtil.getCameraId(capturingMode))) {
            return TOUCH_FOCUS;
        }
        return FIXED;
    }
}
