package com.sonyericsson.album.video.player;

/* JADX INFO: loaded from: classes.dex */
public class PlayerOptionMenuSettings {
    public static final int CINEMA_MODE = 1;
    private static final int NUM_OF_MODE = 2;
    public static final int PLAYER_MODE = 0;
    private int mMode;
    private final VisibilitySetting[] mSettings;

    protected static class VisibilitySetting {
        protected boolean mIsAudioTrackEnabled;
        protected boolean mIsCinemaFlagEnabled;
        protected boolean mIsDeleteEnabled;
        protected boolean mIsDetailsEnabled;
        protected boolean mIsDisplaySettingsEnabled;
        protected boolean mIsEditMovieEnabled;
        protected boolean mIsMoviesSettingsEnabled;
        protected boolean mIsShareEnabled;
        protected boolean mIsSoundSettingsEnabled;
        protected boolean mIsSubtitleTrackEnabled;
        protected boolean mIsThrowEnabled;
        protected boolean mIsVideoEditorEnabled;

        protected VisibilitySetting() {
        }
    }

    PlayerOptionMenuSettings() {
        this.mSettings = new VisibilitySetting[]{visibilitySetting, visibilitySetting};
        VisibilitySetting visibilitySetting = new VisibilitySetting();
        setPlayerModeSetting(visibilitySetting);
        VisibilitySetting visibilitySetting2 = new VisibilitySetting();
        setCinemaModeSetting(visibilitySetting2);
    }

    protected void setPlayerModeSetting(VisibilitySetting visibilitySetting) {
        visibilitySetting.mIsCinemaFlagEnabled = false;
        visibilitySetting.mIsVideoEditorEnabled = false;
        visibilitySetting.mIsEditMovieEnabled = true;
        visibilitySetting.mIsDeleteEnabled = false;
        visibilitySetting.mIsThrowEnabled = true;
        visibilitySetting.mIsShareEnabled = true;
        visibilitySetting.mIsAudioTrackEnabled = true;
        visibilitySetting.mIsSubtitleTrackEnabled = true;
        visibilitySetting.mIsSoundSettingsEnabled = true;
        visibilitySetting.mIsDisplaySettingsEnabled = true;
        visibilitySetting.mIsMoviesSettingsEnabled = true;
        visibilitySetting.mIsDetailsEnabled = false;
    }

    protected void setCinemaModeSetting(VisibilitySetting visibilitySetting) {
        visibilitySetting.mIsCinemaFlagEnabled = true;
        visibilitySetting.mIsVideoEditorEnabled = true;
        visibilitySetting.mIsEditMovieEnabled = false;
        visibilitySetting.mIsDeleteEnabled = true;
        visibilitySetting.mIsThrowEnabled = true;
        visibilitySetting.mIsShareEnabled = true;
        visibilitySetting.mIsAudioTrackEnabled = true;
        visibilitySetting.mIsSubtitleTrackEnabled = true;
        visibilitySetting.mIsSoundSettingsEnabled = true;
        visibilitySetting.mIsDisplaySettingsEnabled = true;
        visibilitySetting.mIsMoviesSettingsEnabled = true;
        visibilitySetting.mIsDetailsEnabled = true;
    }

    void setMode(int i) {
        if (i < 0 || i >= 2) {
            throw new IllegalArgumentException("invalid mode number");
        }
        this.mMode = i;
    }

    int getMode() {
        return this.mMode;
    }

    boolean isCinemaFlagEnabled() {
        return this.mSettings[this.mMode].mIsCinemaFlagEnabled;
    }

    boolean isVideoEditorEnabled() {
        return this.mSettings[this.mMode].mIsVideoEditorEnabled;
    }

    boolean isEditMovieEnabled() {
        return this.mSettings[this.mMode].mIsEditMovieEnabled;
    }

    boolean isDeleteEnabled() {
        return this.mSettings[this.mMode].mIsDeleteEnabled;
    }

    boolean isThrowEnabled() {
        return this.mSettings[this.mMode].mIsThrowEnabled;
    }

    boolean isShareEnabled() {
        return this.mSettings[this.mMode].mIsShareEnabled;
    }

    boolean isAudioTrackEnabled() {
        return this.mSettings[this.mMode].mIsAudioTrackEnabled;
    }

    boolean isSubtitleTrackEnabled() {
        return this.mSettings[this.mMode].mIsSubtitleTrackEnabled;
    }

    boolean isSoundSettingsEnabled() {
        return this.mSettings[this.mMode].mIsSoundSettingsEnabled;
    }

    boolean isDisplaySettingsEnabled() {
        return this.mSettings[this.mMode].mIsDisplaySettingsEnabled;
    }

    boolean isMoviesSettingsEnabled() {
        return this.mSettings[this.mMode].mIsMoviesSettingsEnabled;
    }

    boolean isDetailsEnabled() {
        return this.mSettings[this.mMode].mIsDetailsEnabled;
    }
}
