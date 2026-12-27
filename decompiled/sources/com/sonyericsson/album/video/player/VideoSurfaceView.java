package com.sonyericsson.album.video.player;

import android.content.Context;
import android.graphics.Rect;
import android.os.Bundle;
import android.util.AttributeSet;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import android.view.View;
import android.view.ViewGroup;
import android.widget.RelativeLayout;
import androidx.core.view.ViewCompat;
import com.sonyericsson.album.video.common.Logger;
import com.sonyericsson.album.video.common.VideoRect;
import com.sonyericsson.album.video.metadata.common.VideoMetadata;
import com.sonyericsson.album.video.player.service.SurfaceHolderWrapper;
import com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper;

/* JADX INFO: loaded from: classes.dex */
public class VideoSurfaceView extends SurfaceView implements SurfaceHolder.Callback, SubtitleSurfaceHandler.Callback {
    private boolean mAdjustForWidth;
    private AdjustType mAdjustType;
    private final Context mContext;
    private boolean mInitialized;
    private boolean mIsError;
    private boolean mIsFitCrop;
    private boolean mIsPlayingOnDevice;
    private boolean mIsSubtitleEnabled;
    private int mMeasuredHeight;
    private int mMeasuredWidth;
    private final VideoPlayerControllerListenerWrapper mPlayerControllerListener;
    private float mScale;
    private double mScreenAspectRatio;
    private int mScreenHeight;
    private int mScreenWidth;
    private boolean mStretchVideo;
    private SubtitleSurfaceHandler mSubtitleSurfaceHandler;
    private boolean mSurfaceCreated;
    private VideoSurfaceListener mSurfaceListener;
    private float mTranslationX;
    private float mTranslationY;
    private double mVideoAspectRatio;
    private int mVideoOriginalHeight;
    private int mVideoOriginalWidth;
    private VideoPlayerControllerWrapper mVideoPlayerController;
    private VideoSizeChangeListener mVideoSizeListener;

    private enum AdjustType {
        None,
        LeftTop,
        RightTop,
        LeftBottom,
        RightBottom,
        Left,
        Right,
        Center
    }

    public interface VideoSizeChangeListener {
        void onVideoSizeChanged(int i, int i2);
    }

    public interface VideoSurfaceListener {
        void onSubtitleSurfaceCreated(VideoSurfaceView videoSurfaceView, boolean z);

        void onSurfaceCreated(VideoSurfaceView videoSurfaceView);

        void onSurfaceDestroyed(VideoSurfaceView videoSurfaceView);
    }

    public VideoSurfaceView(Context context) {
        super(context);
        this.mPlayerControllerListener = new VideoPlayerControllerListenerWrapper() { // from class: com.sonyericsson.album.video.player.VideoSurfaceView.1
            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onVideoSizeChanged(int i, int i2) {
                VideoSurfaceView.this.recalculateAspectRatio(i, i2);
                if (VideoSurfaceView.this.mVideoSizeListener != null) {
                    VideoSurfaceView.this.mVideoSizeListener.onVideoSizeChanged(i, i2);
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlaybackError(Bundle bundle) {
                VideoSurfaceView.this.mIsError = true;
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlaybackReady(VideoMetadata videoMetadata, boolean z, boolean z2, int i, int i2) {
                VideoSurfaceView.this.prepareSubtitleSurfaceView(z, z2);
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onRequestVideoSize(int i, int i2) {
                if (i == 0 || i2 == 0) {
                    return;
                }
                VideoSurfaceView.this.recalculateAspectRatio(i, i2);
                if (VideoSurfaceView.this.mVideoSizeListener != null) {
                    VideoSurfaceView.this.mVideoSizeListener.onVideoSizeChanged(i, i2);
                }
            }
        };
        this.mScale = 1.0f;
        this.mTranslationX = -1.0f;
        this.mTranslationY = -1.0f;
        if (context == null) {
            throw new IllegalArgumentException("context must not be null.");
        }
        this.mContext = context;
        getHolder().addCallback(this);
    }

    public VideoSurfaceView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mPlayerControllerListener = new VideoPlayerControllerListenerWrapper() { // from class: com.sonyericsson.album.video.player.VideoSurfaceView.1
            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onVideoSizeChanged(int i, int i2) {
                VideoSurfaceView.this.recalculateAspectRatio(i, i2);
                if (VideoSurfaceView.this.mVideoSizeListener != null) {
                    VideoSurfaceView.this.mVideoSizeListener.onVideoSizeChanged(i, i2);
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlaybackError(Bundle bundle) {
                VideoSurfaceView.this.mIsError = true;
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlaybackReady(VideoMetadata videoMetadata, boolean z, boolean z2, int i, int i2) {
                VideoSurfaceView.this.prepareSubtitleSurfaceView(z, z2);
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onRequestVideoSize(int i, int i2) {
                if (i == 0 || i2 == 0) {
                    return;
                }
                VideoSurfaceView.this.recalculateAspectRatio(i, i2);
                if (VideoSurfaceView.this.mVideoSizeListener != null) {
                    VideoSurfaceView.this.mVideoSizeListener.onVideoSizeChanged(i, i2);
                }
            }
        };
        this.mScale = 1.0f;
        this.mTranslationX = -1.0f;
        this.mTranslationY = -1.0f;
        if (context == null) {
            throw new IllegalArgumentException("context must not be null.");
        }
        this.mContext = context;
        getHolder().addCallback(this);
    }

    public VideoSurfaceView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mPlayerControllerListener = new VideoPlayerControllerListenerWrapper() { // from class: com.sonyericsson.album.video.player.VideoSurfaceView.1
            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onVideoSizeChanged(int i2, int i3) {
                VideoSurfaceView.this.recalculateAspectRatio(i2, i3);
                if (VideoSurfaceView.this.mVideoSizeListener != null) {
                    VideoSurfaceView.this.mVideoSizeListener.onVideoSizeChanged(i2, i3);
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlaybackError(Bundle bundle) {
                VideoSurfaceView.this.mIsError = true;
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlaybackReady(VideoMetadata videoMetadata, boolean z, boolean z2, int i2, int i3) {
                VideoSurfaceView.this.prepareSubtitleSurfaceView(z, z2);
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onRequestVideoSize(int i2, int i3) {
                if (i2 == 0 || i3 == 0) {
                    return;
                }
                VideoSurfaceView.this.recalculateAspectRatio(i2, i3);
                if (VideoSurfaceView.this.mVideoSizeListener != null) {
                    VideoSurfaceView.this.mVideoSizeListener.onVideoSizeChanged(i2, i3);
                }
            }
        };
        this.mScale = 1.0f;
        this.mTranslationX = -1.0f;
        this.mTranslationY = -1.0f;
        if (context == null) {
            throw new IllegalArgumentException("context must not be null.");
        }
        this.mContext = context;
        getHolder().addCallback(this);
    }

    public void init(VideoPlayerControllerWrapper videoPlayerControllerWrapper, boolean z, boolean z2, boolean z3, boolean z4, VideoSizeChangeListener videoSizeChangeListener) {
        if (this.mInitialized) {
            throw new IllegalStateException("already initialized");
        }
        if (videoPlayerControllerWrapper == null) {
            throw new IllegalArgumentException("PlayerController must not be null");
        }
        this.mVideoPlayerController = videoPlayerControllerWrapper;
        this.mStretchVideo = z;
        this.mIsPlayingOnDevice = z3;
        this.mIsSubtitleEnabled = z2;
        this.mIsFitCrop = z4;
        this.mVideoSizeListener = videoSizeChangeListener;
        if (z4) {
            videoPlayerControllerWrapper.setVideoScalingMode(2);
        } else {
            videoPlayerControllerWrapper.setVideoScalingMode(1);
        }
        this.mInitialized = true;
        if (arePlayConditionsReady()) {
            setupSurfaceView();
        }
        if (this.mIsPlayingOnDevice) {
            return;
        }
        setBackgroundColor(ViewCompat.MEASURED_STATE_MASK);
        resetVideoSize();
    }

    public void destroy() {
        if (this.mInitialized) {
            teardownSurfaceView();
            this.mIsSubtitleEnabled = false;
            this.mInitialized = false;
        }
    }

    public void showBlackScreen() {
        if (this.mScreenWidth > 0 && this.mScreenHeight > 0) {
            getHolder().setFixedSize(this.mScreenWidth - 1, this.mScreenHeight - 1);
        }
        setBackgroundColor(ViewCompat.MEASURED_STATE_MASK);
    }

    public void toggleStretchVideo() {
        if (!arePlayConditionsReady()) {
            Logger.m68i("Already released, ignored.");
        } else {
            this.mStretchVideo = !this.mStretchVideo;
            adjustVideoSize();
        }
    }

    public boolean isVideoStretched() {
        return this.mStretchVideo;
    }

    public boolean isStretchEnabled() {
        return (this.mVideoOriginalWidth == 0 || ((int) Math.abs(this.mScreenAspectRatio * 10.0d)) == ((int) Math.abs(this.mVideoAspectRatio * 10.0d))) ? false : true;
    }

    public void setZoom(float f) {
        if (this.mVideoOriginalWidth == 0 || this.mVideoOriginalHeight == 0) {
            return;
        }
        this.mScale = f;
        requestLayout();
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        if (layoutParams == null) {
            return;
        }
        int i = layoutParams.width;
        int i2 = layoutParams.height;
        if (i > 1 || i2 > 1) {
            this.mMeasuredWidth = (int) Math.ceil(i * this.mScale);
            this.mMeasuredHeight = (int) Math.ceil(i2 * this.mScale);
        }
    }

    public void resetZoom() {
        this.mScale = 1.0f;
        this.mMeasuredWidth = 0;
        this.mMeasuredHeight = 0;
        this.mTranslationX = 0.0f;
        this.mTranslationY = 0.0f;
        requestLayout();
    }

    public float setZoomToFit() {
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        if (layoutParams == null) {
            return this.mScale;
        }
        this.mTranslationX = 0.0f;
        this.mTranslationY = 0.0f;
        float fMax = Math.max((this.mScale * this.mScreenWidth) / layoutParams.width, (this.mScale * this.mScreenHeight) / layoutParams.height);
        if (fMax > 4.0f) {
            return this.mScale;
        }
        setZoom(fMax);
        return this.mScale;
    }

    public void setSubtitleViewVisibility(boolean z) {
        SubtitleSurfaceHandler subtitleSurfaceHandler = this.mSubtitleSurfaceHandler;
        if (subtitleSurfaceHandler != null) {
            if (z) {
                subtitleSurfaceHandler.setVisibility(0);
            } else {
                subtitleSurfaceHandler.setVisibility(8);
            }
        }
    }

    private void calculateAdjustType() {
        VideoRect videoSurfaceViewPoint = getVideoSurfaceViewPoint();
        if (getResources().getConfiguration().orientation == 2) {
            calculateAdjustTypeForLandscape(videoSurfaceViewPoint);
        } else {
            calculateAdjustTypeForPortrait(videoSurfaceViewPoint);
        }
    }

    private void calculateAdjustTypeForLandscape(VideoRect videoRect) {
        this.mAdjustType = AdjustType.Center;
        if (videoRect.getLeftTop().x >= 0 && videoRect.getLeftTop().x <= this.mScreenWidth && videoRect.getLeftTop().y >= 0 && videoRect.getLeftTop().y <= this.mScreenHeight) {
            this.mAdjustType = AdjustType.LeftTop;
        } else if (videoRect.getRightTop().x >= 0 && videoRect.getRightTop().x <= this.mScreenWidth && videoRect.getRightTop().y >= 0 && videoRect.getRightTop().y <= this.mScreenHeight) {
            this.mAdjustType = AdjustType.RightTop;
        } else if (videoRect.getLeftBottom().x >= 0 && videoRect.getLeftBottom().x <= this.mScreenWidth && videoRect.getLeftBottom().y >= 0 && videoRect.getLeftBottom().y <= this.mScreenHeight) {
            this.mAdjustType = AdjustType.LeftBottom;
        } else if (videoRect.getRightBottom().x >= 0 && videoRect.getRightBottom().x <= this.mScreenWidth && videoRect.getRightBottom().y >= 0 && videoRect.getRightBottom().y <= this.mScreenHeight) {
            this.mAdjustType = AdjustType.RightBottom;
        }
        if (!AdjustType.Center.equals(this.mAdjustType) || videoRect.getLeftTop().x >= 0 || this.mScreenWidth >= videoRect.getRightTop().x || videoRect.getLeftTop().y >= 0 || this.mScreenHeight >= videoRect.getLeftBottom().y) {
            return;
        }
        this.mAdjustType = AdjustType.None;
    }

    private void calculateAdjustTypeForPortrait(VideoRect videoRect) {
        this.mAdjustType = AdjustType.None;
        if (videoRect.getLeftTop().x > 0) {
            this.mAdjustType = AdjustType.Left;
        } else {
            if ((videoRect.getRightTop().x <= 0 || videoRect.getRightTop().x >= this.mScreenWidth) && videoRect.getRightTop().x >= 0) {
                return;
            }
            this.mAdjustType = AdjustType.Right;
        }
    }

    private VideoRect getVideoSurfaceViewPoint() {
        int[] iArr = new int[2];
        getLocationOnScreen(iArr);
        int i = iArr[0];
        int i2 = iArr[1];
        return new VideoRect(new Rect(i, i2, this.mMeasuredWidth + i, this.mMeasuredHeight + i2));
    }

    public void adjustSurfaceViewLocationOnScreen() {
        calculateAdjustType();
        if (AdjustType.None.equals(this.mAdjustType)) {
            return;
        }
        adjustLocation();
    }

    private void adjustLocation() {
        float fCeil = (int) Math.ceil(((double) (this.mScreenWidth - this.mMeasuredWidth)) / 2.0d);
        float fCeil2 = (int) Math.ceil(((double) (this.mScreenHeight - this.mMeasuredHeight)) / 2.0d);
        if (AdjustType.LeftTop.equals(this.mAdjustType)) {
            setTranslationX(Math.abs(fCeil));
            setTranslationY(Math.abs(fCeil2));
            return;
        }
        if (AdjustType.RightTop.equals(this.mAdjustType)) {
            setTranslationX(fCeil);
            setTranslationY(Math.abs(fCeil2));
            return;
        }
        if (AdjustType.LeftBottom.equals(this.mAdjustType)) {
            setTranslationX(Math.abs(fCeil));
            setTranslationY(fCeil2);
            return;
        }
        if (AdjustType.RightBottom.equals(this.mAdjustType)) {
            setTranslationX(fCeil);
            setTranslationY(fCeil2);
            return;
        }
        if (AdjustType.Left.equals(this.mAdjustType)) {
            setTranslationX(Math.abs(fCeil));
            setTranslationY(0.0f);
        } else if (AdjustType.Right.equals(this.mAdjustType)) {
            setTranslationX(fCeil);
            setTranslationY(0.0f);
        } else if (AdjustType.Center.equals(this.mAdjustType)) {
            setTranslationX(0.0f);
            setTranslationY(0.0f);
        }
    }

    public void move(float f, float f2) {
        float translationX = getTranslationX() - f;
        float translationY = getTranslationY() - f2;
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        int iCeil = (int) Math.ceil(((double) (this.mMeasuredWidth - layoutParams.width)) / 2.0d);
        int iCeil2 = (int) Math.ceil(((double) (this.mMeasuredHeight - layoutParams.height)) / 2.0d);
        float f3 = iCeil;
        if (Math.abs(translationX) > f3) {
            translationX = translationX >= 0.0f ? f3 : -iCeil;
        }
        float f4 = iCeil2;
        if (Math.abs(translationY) > f4) {
            translationY = translationY >= 0.0f ? f4 : -iCeil2;
        }
        translate(translationX, translationY);
    }

    public void translate(float f, float f2) {
        setTranslationX(f);
        setTranslationY(f2);
    }

    @Override // android.view.SurfaceView, android.view.View
    protected void onMeasure(int i, int i2) {
        if (!this.mInitialized) {
            super.onMeasure(i, i2);
            return;
        }
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        if (layoutParams == null) {
            super.onMeasure(i, i2);
            return;
        }
        int i3 = layoutParams.width;
        int i4 = layoutParams.height;
        if (i3 <= 1 && i4 <= 1) {
            super.onMeasure(i, i2);
            return;
        }
        if (this.mScale != 1.0f) {
            setMeasuredDimension(this.mMeasuredWidth, this.mMeasuredHeight);
            return;
        }
        int size = View.MeasureSpec.getSize(i);
        int size2 = View.MeasureSpec.getSize(i2);
        if (size == getMeasuredWidth() && size2 == getMeasuredHeight()) {
            super.onMeasure(i, i2);
            return;
        }
        int i5 = 0;
        if (size <= 0 || size2 <= 0) {
            size2 = 0;
        } else {
            boolean z = this.mVideoAspectRatio > ((double) size) / ((double) size2);
            this.mAdjustForWidth = z;
            if (z) {
                size2 = (i4 * size) / i3;
            } else {
                size = (i3 * size2) / i4;
            }
            i5 = size;
        }
        setMeasuredDimension(i5, size2);
    }

    @Override // android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        moveSurfaceViewIfNeed();
    }

    @Override // android.view.SurfaceHolder.Callback
    public void surfaceDestroyed(SurfaceHolder surfaceHolder) {
        if (!this.mSurfaceCreated) {
            Logger.m70w("surfaceDestroyed has come before surfaceCreated!");
        }
        VideoSurfaceListener videoSurfaceListener = this.mSurfaceListener;
        if (videoSurfaceListener != null) {
            videoSurfaceListener.onSurfaceDestroyed(this);
        }
        this.mSurfaceCreated = false;
    }

    @Override // android.view.SurfaceHolder.Callback
    public void surfaceCreated(SurfaceHolder surfaceHolder) {
        if (this.mSurfaceCreated) {
            Logger.m70w("surfaceCreated() is already called, just falls through");
            return;
        }
        if (this.mIsError) {
            return;
        }
        this.mSurfaceCreated = true;
        VideoSurfaceListener videoSurfaceListener = this.mSurfaceListener;
        if (videoSurfaceListener != null) {
            videoSurfaceListener.onSurfaceCreated(this);
        }
        if (arePlayConditionsReady()) {
            setupSurfaceView();
        }
    }

    @Override // android.view.SurfaceHolder.Callback
    public void surfaceChanged(SurfaceHolder surfaceHolder, int i, int i2, int i3) {
        if (!this.mSurfaceCreated) {
            Logger.m66e("Surface is already destroyed");
        } else {
            updateScreenDimensions(i2, i3);
        }
    }

    @Override // com.sonyericsson.album.video.player.SubtitleSurfaceHandler.Callback
    public void onSubtitleViewPrepared() {
        if (!arePlayConditionsReady()) {
            Logger.m68i("Controller is not available for now, ignored.");
            return;
        }
        adjustVideoSize();
        VideoSurfaceListener videoSurfaceListener = this.mSurfaceListener;
        if (videoSurfaceListener != null) {
            videoSurfaceListener.onSubtitleSurfaceCreated(this, true);
        }
    }

    private void adjustVideoSize() {
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        if (layoutParams == null) {
            return;
        }
        if (!this.mInitialized) {
            setBackgroundColor(ViewCompat.MEASURED_STATE_MASK);
        } else if (!this.mIsPlayingOnDevice) {
            return;
        }
        int i = getResources().getConfiguration().orientation;
        int i2 = layoutParams.width;
        int i3 = layoutParams.height;
        if (this.mVideoOriginalWidth == 0 || this.mVideoOriginalHeight == 0) {
            layoutParams.height = 1;
            layoutParams.width = 1;
        } else if (this.mIsFitCrop || (this.mStretchVideo && i == 2)) {
            layoutParams.height = this.mScreenHeight;
            layoutParams.width = this.mScreenWidth;
        } else if (this.mAdjustForWidth) {
            layoutParams.width = this.mScreenWidth;
            layoutParams.height = (int) Math.round(((double) this.mScreenWidth) / this.mVideoAspectRatio);
        } else {
            layoutParams.height = this.mScreenHeight;
            layoutParams.width = (int) Math.round(((double) this.mScreenHeight) * this.mVideoAspectRatio);
        }
        if (i2 == layoutParams.width && i3 == layoutParams.height) {
            return;
        }
        setLayoutParams(layoutParams);
        SubtitleSurfaceHandler subtitleSurfaceHandler = this.mSubtitleSurfaceHandler;
        if (subtitleSurfaceHandler != null) {
            subtitleSurfaceHandler.changeViewSize(layoutParams.width, layoutParams.height);
        }
    }

    private void resetVideoSize() {
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        if (layoutParams != null) {
            layoutParams.width = -1;
            layoutParams.height = -1;
            setLayoutParams(layoutParams);
        }
    }

    private void calculateAspectRatio(int i, int i2) {
        if (i == 0 || i2 == 0) {
            this.mVideoAspectRatio = 1.0d;
        } else {
            this.mVideoAspectRatio = ((double) i) / ((double) i2);
        }
        this.mVideoOriginalWidth = i;
        this.mVideoOriginalHeight = i2;
        this.mAdjustForWidth = this.mVideoAspectRatio > this.mScreenAspectRatio;
        adjustVideoSize();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void recalculateAspectRatio(int i, int i2) {
        if (this.mVideoOriginalWidth == i && this.mVideoOriginalHeight == i2) {
            return;
        }
        calculateAspectRatio(i, i2);
    }

    public void updateScreenDimensions(int i, int i2) {
        updateScreenDimensions(i, i2, true);
    }

    void updateScreenDimensions(int i, int i2, boolean z) {
        if (i == 0 || i2 == 0) {
            return;
        }
        if (i == this.mScreenWidth && i2 == this.mScreenHeight) {
            return;
        }
        this.mScreenWidth = i;
        this.mScreenHeight = i2;
        if (z) {
            getHolder().setFixedSize(this.mScreenWidth, this.mScreenHeight);
        }
        this.mScreenAspectRatio = ((double) this.mScreenWidth) / ((double) this.mScreenHeight);
        calculateAspectRatio(this.mVideoOriginalWidth, this.mVideoOriginalHeight);
        adjustVideoSize();
    }

    public void updateSize(int i, int i2) {
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        if (layoutParams != null && this.mInitialized && this.mIsPlayingOnDevice) {
            if (i == layoutParams.width && i2 == layoutParams.height) {
                return;
            }
            layoutParams.width = i;
            layoutParams.height = i2;
            setLayoutParams(layoutParams);
            SubtitleSurfaceHandler subtitleSurfaceHandler = this.mSubtitleSurfaceHandler;
            if (subtitleSurfaceHandler != null) {
                subtitleSurfaceHandler.changeViewSize(layoutParams.width, layoutParams.height);
            }
        }
    }

    public void resetSize() {
        adjustVideoSize();
    }

    public double getVideoAspectRatio() {
        return this.mVideoAspectRatio;
    }

    public double getScreenAspectRatio() {
        return this.mScreenAspectRatio;
    }

    private void setupSurfaceView() {
        SubtitleSurfaceHandler subtitleSurfaceHandler = this.mSubtitleSurfaceHandler;
        if (subtitleSurfaceHandler != null) {
            subtitleSurfaceHandler.release();
        }
        setVisibility(0);
        this.mVideoPlayerController.setVideoDisplay(-1, new SurfaceHolderWrapper(getHolder()));
        this.mVideoPlayerController.addListener(this.mPlayerControllerListener);
        this.mVideoPlayerController.requestVideoSize();
        prepareSubtitleSurfaceView(this.mVideoPlayerController.hasSubtitle(), this.mVideoPlayerController.hasClosedCaption());
        if (this.mIsPlayingOnDevice) {
            setBackground(null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void prepareSubtitleSurfaceView(boolean z, boolean z2) {
        ViewGroup.LayoutParams layoutParams;
        if (this.mVideoPlayerController == null) {
            return;
        }
        if (this.mSubtitleSurfaceHandler == null) {
            VideoPlayerControllerWrapper videoPlayerControllerWrapper = this.mVideoPlayerController;
            this.mSubtitleSurfaceHandler = new SubtitleSurfaceHandler(videoPlayerControllerWrapper, this, isScreenCaptureAllowed(videoPlayerControllerWrapper));
        }
        if (this.mIsSubtitleEnabled && (z || z2)) {
            this.mSubtitleSurfaceHandler.prepareSurface(this.mContext, (RelativeLayout) getParent(), z, z2);
        } else {
            deleteSubtitleSurfaceView();
        }
        if (this.mSubtitleSurfaceHandler == null || (layoutParams = getLayoutParams()) == null || layoutParams.width <= 0 || layoutParams.height <= 0) {
            return;
        }
        this.mSubtitleSurfaceHandler.changeViewSize(layoutParams.width, layoutParams.height);
    }

    private void deleteSubtitleSurfaceView() {
        if (this.mVideoPlayerController == null) {
            return;
        }
        this.mSubtitleSurfaceHandler.deleteSurface();
        VideoSurfaceListener videoSurfaceListener = this.mSurfaceListener;
        if (videoSurfaceListener != null) {
            videoSurfaceListener.onSubtitleSurfaceCreated(this, false);
        }
    }

    private void teardownSurfaceView() {
        VideoPlayerControllerWrapper videoPlayerControllerWrapper = this.mVideoPlayerController;
        if (videoPlayerControllerWrapper != null) {
            if (this.mSurfaceCreated) {
                videoPlayerControllerWrapper.removeVideoDisplay(-1);
            }
            this.mVideoPlayerController.removeListener(this.mPlayerControllerListener);
        }
        this.mVideoOriginalWidth = 0;
        this.mVideoOriginalHeight = 0;
        this.mScale = 1.0f;
        if (this.mSubtitleSurfaceHandler != null) {
            deleteSubtitleSurfaceView();
            this.mSubtitleSurfaceHandler.release();
            this.mSubtitleSurfaceHandler = null;
        }
    }

    private void moveSurfaceViewIfNeed() {
        float f = this.mTranslationX;
        if (f == -1.0f || this.mTranslationY == -1.0f) {
            return;
        }
        setTranslationX(f);
        setTranslationY(this.mTranslationY);
        this.mTranslationX = -1.0f;
        this.mTranslationY = -1.0f;
    }

    public void setSurfaceListener(VideoSurfaceListener videoSurfaceListener) {
        this.mSurfaceListener = videoSurfaceListener;
    }

    private boolean arePlayConditionsReady() {
        return this.mInitialized && this.mSurfaceCreated;
    }

    private boolean isScreenCaptureAllowed(VideoPlayerControllerWrapper videoPlayerControllerWrapper) {
        PlaylistSeed playlistSeed = videoPlayerControllerWrapper.getPlaylistSeed();
        Context context = getContext();
        if (playlistSeed == null || context == null) {
            return true;
        }
        return playlistSeed.getParams().isScreenCaptureAllowed(context);
    }

    public boolean isInitialized() {
        return this.mInitialized;
    }

    public boolean isSurfaceCreated() {
        return this.mSurfaceCreated;
    }

    public void updateController(VideoPlayerControllerWrapper videoPlayerControllerWrapper) {
        if (!this.mInitialized) {
            throw new IllegalStateException("Not initialized yet");
        }
        this.mVideoPlayerController = videoPlayerControllerWrapper;
        if (arePlayConditionsReady()) {
            setupSurfaceView();
        }
    }

    public boolean isZooming() {
        return this.mScale != 1.0f;
    }

    public float getZoomScale() {
        return this.mScale;
    }

    void setMoveX(float f) {
        int iCeil = ((int) Math.ceil(this.mMeasuredWidth - getLayoutParams().width)) / 2;
        float f2 = iCeil;
        if (Math.abs(f) > f2) {
            f = f >= 0.0f ? f2 : -iCeil;
        }
        setTranslationX(f);
    }

    void setMoveY(float f) {
        int iCeil = ((int) Math.ceil(this.mMeasuredHeight - getLayoutParams().height)) / 2;
        float f2 = iCeil;
        if (Math.abs(f) > f2) {
            f = f >= 0.0f ? f2 : -iCeil;
        }
        setTranslationY(f);
    }
}
