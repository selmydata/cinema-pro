package com.sonymobile.p006ui.support;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public class SystemUiVisibilityWrapper {
    public static final int BACKGROUND_OPACITY_DEFAULT = -1;
    public static final int BACKGROUND_OPACITY_TRANSPARENT = -2;
    private static final int SOMC_EXTENSION_MASK;
    private static final int SYSTEM_UI_FLAG_DISABLE_ROUNDED_CORNERS;
    private static final int SYSTEM_UI_FLAG_FULL_TRANSPARENCY;
    private static final int SYSTEM_UI_FLAG_LIGHT;
    private static final int SYSTEM_UI_FLAG_ROUNDED_CORNERS;
    private static final int SYSTEM_UI_FLAG_SUPPRESS_NAVIGATION;
    private static final int SYSTEM_UI_FLAG_TRANSPARENT;
    private int mChangedMask = 0;
    private int mSystemUiVisibility;
    private final View mView;

    static {
        int value = getValue("SYSTEM_UI_FLAG_SUPPRESS_NAVIGATION");
        SYSTEM_UI_FLAG_SUPPRESS_NAVIGATION = value;
        int value2 = getValue("SYSTEM_UI_FLAG_TRANSPARENT");
        SYSTEM_UI_FLAG_TRANSPARENT = value2;
        int value3 = getValue("SYSTEM_UI_FLAG_FULL_TRANSPARENCY");
        SYSTEM_UI_FLAG_FULL_TRANSPARENCY = value3;
        int value4 = getValue("SYSTEM_UI_FLAG_ROUNDED_CORNERS");
        SYSTEM_UI_FLAG_ROUNDED_CORNERS = value4;
        int value5 = getValue("SYSTEM_UI_FLAG_DISABLE_ROUNDED_CORNERS");
        SYSTEM_UI_FLAG_DISABLE_ROUNDED_CORNERS = value5;
        int value6 = getValue("SYSTEM_UI_FLAG_LIGHT");
        SYSTEM_UI_FLAG_LIGHT = value6;
        SOMC_EXTENSION_MASK = value | value2 | value3 | value4 | value5 | value6;
    }

    private static int getValue(String str) {
        try {
            return View.class.getField(str).getInt(null);
        } catch (IllegalAccessException | IllegalArgumentException | NoSuchFieldException unused) {
            return 0;
        }
    }

    private SystemUiVisibilityWrapper(View view) {
        this.mView = view;
        this.mSystemUiVisibility = view.getSystemUiVisibility();
    }

    public static SystemUiVisibilityWrapper newInstance(View view) {
        view.getClass();
        return new SystemUiVisibilityWrapper(view);
    }

    public void apply() {
        int systemUiVisibility = this.mView.getSystemUiVisibility();
        int i = this.mSystemUiVisibility;
        int i2 = this.mChangedMask;
        this.mView.setSystemUiVisibility((systemUiVisibility & (~i2)) | (i & i2));
        this.mChangedMask = 0;
    }

    private void setFlag(int i, boolean z) {
        if (z) {
            this.mSystemUiVisibility |= i;
        } else {
            this.mSystemUiVisibility &= ~i;
        }
        this.mChangedMask = i | this.mChangedMask;
    }

    private boolean getFlag(int i) {
        return (this.mView.getSystemUiVisibility() & i) != 0;
    }

    public SystemUiVisibilityWrapper setSystemUiVisibility(int i) {
        int i2 = SOMC_EXTENSION_MASK;
        this.mSystemUiVisibility = (i & (~i2)) | (this.mSystemUiVisibility & i2);
        this.mChangedMask |= ~i2;
        return this;
    }

    public SystemUiVisibilityWrapper setVisibilityFlag(int i, boolean z) {
        setFlag(i & (~SOMC_EXTENSION_MASK), z);
        return this;
    }

    public SystemUiVisibilityWrapper setSuppressNavigationBar(boolean z) {
        setFlag(SYSTEM_UI_FLAG_SUPPRESS_NAVIGATION, z);
        return this;
    }

    public SystemUiVisibilityWrapper setTranslucentBackground(boolean z) {
        setFlag(SYSTEM_UI_FLAG_TRANSPARENT, z);
        return this;
    }

    public SystemUiVisibilityWrapper setTranslucentBackgroundOpacity(int i) {
        if (i == -1 || i == -2) {
            setFlag(SYSTEM_UI_FLAG_FULL_TRANSPARENCY, i == -2);
        }
        return this;
    }

    public SystemUiVisibilityWrapper setLightBackground(boolean z) {
        setFlag(SYSTEM_UI_FLAG_LIGHT, z);
        return this;
    }

    public SystemUiVisibilityWrapper setRoundedCorners(boolean z) {
        setFlag(SYSTEM_UI_FLAG_ROUNDED_CORNERS, z);
        setFlag(SYSTEM_UI_FLAG_DISABLE_ROUNDED_CORNERS, !z);
        return this;
    }

    public int getSystemUiVisibility() {
        return this.mView.getSystemUiVisibility() & (~SOMC_EXTENSION_MASK);
    }

    public boolean getVisibilityFlag(int i) {
        return getFlag(i & (~SOMC_EXTENSION_MASK));
    }

    public boolean getSuppressNavigationBar() {
        return getFlag(SYSTEM_UI_FLAG_SUPPRESS_NAVIGATION);
    }

    public boolean getTranslucentBackground() {
        return getFlag(SYSTEM_UI_FLAG_TRANSPARENT);
    }

    public int getTranslucentBackgroundOpacity() {
        return getFlag(SYSTEM_UI_FLAG_FULL_TRANSPARENCY) ? -2 : -1;
    }

    public boolean getLightBackground() {
        return getFlag(SYSTEM_UI_FLAG_LIGHT);
    }

    public boolean getRoundedCorners() {
        return getFlag(SYSTEM_UI_FLAG_ROUNDED_CORNERS) && !getFlag(SYSTEM_UI_FLAG_DISABLE_ROUNDED_CORNERS);
    }

    public boolean supportsSuppressNavigationBar() {
        return SYSTEM_UI_FLAG_SUPPRESS_NAVIGATION != 0;
    }

    public boolean supportsTranslucentBackground() {
        return SYSTEM_UI_FLAG_TRANSPARENT != 0;
    }

    public boolean supportsTranslucentBackgroundOpacity(int i) {
        return i == -1 || (SYSTEM_UI_FLAG_FULL_TRANSPARENCY != 0 && i == -2);
    }

    public boolean supportsLightBackground() {
        return SYSTEM_UI_FLAG_LIGHT != 0;
    }

    public boolean supportsRoundedCorners() {
        return SYSTEM_UI_FLAG_ROUNDED_CORNERS != 0;
    }
}
