package com.sonyericsson.album.video.player.subtitle;

import android.content.Context;
import android.view.SurfaceHolder;
import com.sonyericsson.album.video.common.Logger;
import com.sonyericsson.album.video.common.UserSetting;

/* JADX INFO: loaded from: classes.dex */
public class SubtitleHandler {
    private static final int INVALID_TIME = -1;
    private final Context mContext;
    private boolean mIsSeeking;
    private ISubtitleRenderer mRenderer;
    private ISubtitleAdapter mSubtitleAdapter;
    private SubtitleData mSubtitleData;
    private final UserSetting mUserSetting;
    private int mCurrentStartPosition = -1;
    private int mNextUpdatePosition = -1;

    public SubtitleHandler(Context context) {
        if (context == null) {
            throw new IllegalArgumentException("Context not allowed to be null");
        }
        this.mContext = context;
        UserSetting userSetting = UserSetting.getInstance(context);
        this.mUserSetting = userSetting;
        userSetting.ensureLoaded();
    }

    public boolean isPrepared() {
        return this.mRenderer != null;
    }

    public void prepare(SurfaceHolder surfaceHolder, boolean z, ISubtitleAdapter iSubtitleAdapter) {
        if (surfaceHolder == null) {
            throw new IllegalArgumentException("SurfaceHolder not allowed to be null");
        }
        if (iSubtitleAdapter == null) {
            throw new IllegalArgumentException("ISubtitleAdapter not allowed to be null");
        }
        if (isPrepared()) {
            this.mRenderer.clear();
        }
        this.mSubtitleAdapter = iSubtitleAdapter;
        ISubtitleRenderer iSubtitleRendererCreateSubtitleRenderer = createSubtitleRenderer(this.mContext, surfaceHolder, iSubtitleAdapter.getDataType());
        this.mRenderer = iSubtitleRendererCreateSubtitleRenderer;
        iSubtitleRendererCreateSubtitleRenderer.enable(z);
        this.mRenderer.clear();
        SubtitleData subtitleData = this.mSubtitleData;
        if (subtitleData != null) {
            boolean zEquals = subtitleData.getDataType().equals(iSubtitleAdapter.getDataType());
            int i = this.mCurrentStartPosition;
            if (i != -1 && zEquals) {
                this.mRenderer.render(this.mSubtitleData, i, this.mUserSetting.getSubtitleSetting());
            }
            if (zEquals) {
                return;
            }
            this.mSubtitleData = null;
        }
    }

    public void release() {
        this.mRenderer = null;
    }

    public void clear() {
        ISubtitleRenderer iSubtitleRenderer = this.mRenderer;
        if (iSubtitleRenderer != null) {
            iSubtitleRenderer.clear();
        }
        ISubtitleAdapter iSubtitleAdapter = this.mSubtitleAdapter;
        if (iSubtitleAdapter != null) {
            iSubtitleAdapter.clear();
            this.mSubtitleAdapter = null;
        }
        this.mSubtitleData = null;
        clearPositionInfo();
    }

    public void clearCurrentData() {
        this.mSubtitleData = null;
    }

    public void render(int i) {
        if (i < 0) {
            throw new IllegalArgumentException("Invalid startPosition.");
        }
        if (this.mRenderer == null) {
            Logger.m66e("Render is ignored since Renderer is not set yet.");
            return;
        }
        ISubtitleAdapter iSubtitleAdapter = this.mSubtitleAdapter;
        if (iSubtitleAdapter == null) {
            return;
        }
        SubtitleData subtitleData = iSubtitleAdapter.getSubtitleData(i);
        boolean zIsSubtitleDataChanged = isSubtitleDataChanged(subtitleData);
        if (needToRender(i) || zIsSubtitleDataChanged) {
            if (zIsSubtitleDataChanged) {
                this.mSubtitleData = subtitleData;
            }
            SubtitleData subtitleData2 = this.mSubtitleData;
            if (subtitleData2 != null) {
                int iRender = this.mRenderer.render(subtitleData2, i, this.mUserSetting.getSubtitleSetting());
                this.mNextUpdatePosition = iRender;
                if (iRender != -1) {
                    this.mCurrentStartPosition = i;
                    return;
                } else {
                    this.mCurrentStartPosition = -1;
                    this.mSubtitleData = null;
                    return;
                }
            }
            this.mRenderer.clear();
        }
    }

    public void enable(boolean z) {
        ISubtitleRenderer iSubtitleRenderer = this.mRenderer;
        if (iSubtitleRenderer == null) {
            throw new IllegalStateException("Not prepared SurfaceHolder.");
        }
        iSubtitleRenderer.enable(z);
        clearPositionInfo();
    }

    public boolean isEnabled() {
        ISubtitleRenderer iSubtitleRenderer = this.mRenderer;
        if (iSubtitleRenderer == null) {
            throw new IllegalStateException("Not prepared SurfaceHolder.");
        }
        return iSubtitleRenderer.isEnabled();
    }

    public void onSeekStarted() {
        this.mIsSeeking = true;
    }

    public void onSeekStopped() {
        this.mIsSeeking = false;
    }

    public void clear(int i) {
        SubtitleData subtitleData;
        if (isPrepared() && this.mIsSeeking && (subtitleData = this.mSubtitleData) != null) {
            if (subtitleData.getDataType() == SubtitleData.Type.TIMED_TEXT || i < this.mSubtitleData.getStartTime() || i >= this.mSubtitleData.getEndTime()) {
                this.mRenderer.clear();
                this.mSubtitleData = null;
                clearPositionInfo();
            }
        }
    }

    private boolean needToRender(int i) {
        int i2 = this.mCurrentStartPosition;
        return i2 == -1 || i < i2 || i >= this.mNextUpdatePosition;
    }

    private void clearPositionInfo() {
        this.mCurrentStartPosition = -1;
        this.mNextUpdatePosition = -1;
    }

    private boolean isSubtitleDataChanged(SubtitleData subtitleData) {
        if (subtitleData == null) {
            return this.mSubtitleData != null;
        }
        SubtitleData subtitleData2 = this.mSubtitleData;
        return subtitleData2 == null || subtitleData2.getStartTime() != subtitleData.getStartTime();
    }

    private static ISubtitleRenderer createSubtitleRenderer(Context context, SurfaceHolder surfaceHolder, SubtitleData.Type type) {
        if (SubtitleData.Type.TIMED_TEXT.equals(type)) {
            return new TimedTextRenderer(context, surfaceHolder);
        }
        if (SubtitleData.Type.SUBTITLE_IMAGE.equals(type)) {
            return new SubtitleRenderer(context, surfaceHolder);
        }
        throw new IllegalArgumentException("Invalid SubtitleData.Type.");
    }
}
