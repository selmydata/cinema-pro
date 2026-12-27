package com.sonymobile.cinemapro.configuration;

/* JADX INFO: loaded from: classes.dex */
public enum UserSettingKey {
    CAPTURING_MODE(true, false, ParameterCategory.CAPTURING_MODE, -1),
    FOCUS_MODE(true, false, ParameterCategory.CAPTURING_MODE, -1),
    ISO(true, false, ParameterCategory.CAPTURING_MODE, -1),
    VIDEO_SIZE(true, false, ParameterCategory.CAPTURING_MODE, -1),
    VIDEO_HDR(true, false, ParameterCategory.CAPTURING_MODE, -1),
    VIDEO_MFHDR(true, false, ParameterCategory.CAPTURING_MODE, -1),
    VIDEO_STABILIZER(true, false, ParameterCategory.CAPTURING_MODE, -1),
    WHITE_BALANCE(true, false, ParameterCategory.CAPTURING_MODE, -1),
    WB_MODE(true, false, ParameterCategory.CAPTURING_MODE, -1),
    AWB_LOCK(true, false, ParameterCategory.CAPTURING_MODE, -1),
    VIDEO_CODEC(true, false, ParameterCategory.CAPTURING_MODE, -1),
    SHUTTER_SPEED(true, false, ParameterCategory.CAPTURING_MODE, -1),
    FOCUS_RANGE(true, false, ParameterCategory.CAPTURING_MODE, 0),
    CAPTURE_FPS(true, false, ParameterCategory.CAPTURING_MODE, -1),
    FPS(true, false, ParameterCategory.CAPTURING_MODE, -1),
    HISTOGRAM(true, false, ParameterCategory.CAPTURING_MODE, -1),
    LENS(true, true, ParameterCategory.COMMON, -1),
    LOOK(true, false, ParameterCategory.CAPTURING_MODE, -1),
    METERED_MANUAL(true, false, ParameterCategory.CAPTURING_MODE, -1),
    IRIS(true, false, ParameterCategory.CAPTURING_MODE, -1),
    ZOOM_RATIO(true, false, ParameterCategory.CAPTURING_MODE, -1),
    PEAKING(true, false, ParameterCategory.CAPTURING_MODE, -1),
    PEAKING_COLOR(true, false, ParameterCategory.CAPTURING_MODE, -1);

    public static final String TAG = "UserSettingKey";
    private final ParameterCategory mCategory;
    private final boolean mIsCommon;
    private boolean mIsSaved;
    private UserSettingSelectability mSelectability;
    private final int mTitleTextId;

    UserSettingKey(boolean z, boolean z2, ParameterCategory parameterCategory, int i) {
        this.mIsSaved = z;
        this.mIsCommon = z2;
        this.mCategory = parameterCategory;
        this.mTitleTextId = i;
    }

    public boolean isSaved() {
        return this.mIsSaved;
    }

    public void setSaved(boolean z) {
        this.mIsSaved = z;
    }

    public boolean isCommon() {
        return this.mIsCommon;
    }

    public ParameterCategory getCategory() {
        return this.mCategory;
    }

    public int getTitleTextId() {
        return this.mTitleTextId;
    }

    public void setSelectability(UserSettingSelectability userSettingSelectability) {
        this.mSelectability = userSettingSelectability;
    }

    public UserSettingSelectability getSelectability() {
        return this.mSelectability;
    }

    public boolean isSelectable() {
        return getSelectability() == UserSettingSelectability.SELECTABLE;
    }

    public boolean isInvalid() {
        return getSelectability() == UserSettingSelectability.INVALID;
    }
}
