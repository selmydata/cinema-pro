package com.sonyericsson.album.video.player;

import android.content.Context;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import android.view.ViewGroup;
import android.widget.RelativeLayout;
import com.sonyericsson.album.video.player.service.SurfaceHolderWrapper;

/* JADX INFO: loaded from: classes.dex */
class SubtitleSurfaceHandler {
    private static final int CC_INDEX = 1;
    private static final int MAX_GENERATOR_NUM = 2;
    private static final int SUBTITLE_INDEX = 0;
    private final Callback mCallback;
    private final VideoPlayerControllerWrapper mController;
    private SubtitleGenerator[] mGeneratorList;
    private final boolean mIsScreenCaptureAllowed;
    private RelativeLayout mParent;

    interface Callback {
        void onSubtitleViewPrepared();
    }

    SubtitleSurfaceHandler(VideoPlayerControllerWrapper videoPlayerControllerWrapper, Callback callback, boolean z) {
        SubtitleGenerator[] subtitleGeneratorArr = new SubtitleGenerator[2];
        this.mGeneratorList = subtitleGeneratorArr;
        if (videoPlayerControllerWrapper == null) {
            throw new IllegalArgumentException("VideoPlayerController cannot be null");
        }
        this.mController = videoPlayerControllerWrapper;
        this.mCallback = callback;
        this.mIsScreenCaptureAllowed = z;
        subtitleGeneratorArr[0] = new SubtitleGenerator() { // from class: com.sonyericsson.album.video.player.SubtitleSurfaceHandler.1
            @Override // com.sonyericsson.album.video.player.SubtitleSurfaceHandler.SubtitleGenerator
            void setToController(SurfaceHolder surfaceHolder) {
                SubtitleSurfaceHandler.this.mController.setSubtitleDisplay(new SurfaceHolderWrapper(surfaceHolder));
            }
        };
        this.mGeneratorList[1] = new SubtitleGenerator() { // from class: com.sonyericsson.album.video.player.SubtitleSurfaceHandler.2
            @Override // com.sonyericsson.album.video.player.SubtitleSurfaceHandler.SubtitleGenerator
            void setToController(SurfaceHolder surfaceHolder) {
                SubtitleSurfaceHandler.this.mController.setClosedCaptionDisplay(new SurfaceHolderWrapper(surfaceHolder));
            }
        };
    }

    void prepareSurface(Context context, RelativeLayout relativeLayout, boolean z, boolean z2) {
        this.mParent = relativeLayout;
        if (z) {
            this.mGeneratorList[0].prepare(context);
        }
        if (z2) {
            this.mGeneratorList[1].prepare(context);
        }
    }

    void deleteSurface() {
        for (SubtitleGenerator subtitleGenerator : this.mGeneratorList) {
            subtitleGenerator.delete();
        }
    }

    void release() {
        for (SubtitleGenerator subtitleGenerator : this.mGeneratorList) {
            subtitleGenerator.release();
        }
    }

    void changeViewSize(int i, int i2) {
        for (SubtitleGenerator subtitleGenerator : this.mGeneratorList) {
            subtitleGenerator.changeViewSize(i, i2);
        }
    }

    void setVisibility(int i) {
        for (SubtitleGenerator subtitleGenerator : this.mGeneratorList) {
            subtitleGenerator.setVisibility(i);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void notifyPrepared() {
        for (SubtitleGenerator subtitleGenerator : this.mGeneratorList) {
            if (subtitleGenerator.isWaitingSurface()) {
                return;
            }
        }
        this.mCallback.onSubtitleViewPrepared();
    }

    private abstract class SubtitleGenerator implements SurfaceHolder.Callback {
        private boolean mShouldNotify;
        private SurfaceHolder mSurfaceHolder;
        private SurfaceView mSurfaceView;

        abstract void setToController(SurfaceHolder surfaceHolder);

        private SubtitleGenerator() {
        }

        @Override // android.view.SurfaceHolder.Callback
        public void surfaceCreated(SurfaceHolder surfaceHolder) {
            this.mSurfaceHolder = surfaceHolder;
            if (this.mShouldNotify) {
                SurfaceView surfaceView = this.mSurfaceView;
                if (surfaceView != null) {
                    surfaceView.setVisibility(0);
                }
                setToController(this.mSurfaceHolder);
                SubtitleSurfaceHandler.this.notifyPrepared();
            }
        }

        @Override // android.view.SurfaceHolder.Callback
        public void surfaceChanged(SurfaceHolder surfaceHolder, int i, int i2, int i3) {
            setToController(this.mSurfaceHolder);
        }

        @Override // android.view.SurfaceHolder.Callback
        public void surfaceDestroyed(SurfaceHolder surfaceHolder) {
            this.mSurfaceHolder = null;
            setToController(null);
        }

        void prepare(Context context) {
            this.mShouldNotify = true;
            SurfaceView surfaceView = this.mSurfaceView;
            if (surfaceView != null) {
                SurfaceHolder holder = surfaceView.getHolder();
                this.mSurfaceHolder = holder;
                holder.addCallback(this);
                if (this.mSurfaceHolder.getSurface() != null) {
                    setToController(this.mSurfaceHolder);
                    SubtitleSurfaceHandler.this.notifyPrepared();
                    return;
                }
                return;
            }
            RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
            layoutParams.addRule(13);
            this.mSurfaceView = new SurfaceView(context);
            if (!SubtitleSurfaceHandler.this.mIsScreenCaptureAllowed) {
                this.mSurfaceView.setSecure(true);
            }
            SubtitleSurfaceHandler.this.mParent.addView(this.mSurfaceView, layoutParams);
            this.mSurfaceView.setZOrderMediaOverlay(true);
            SurfaceHolder holder2 = this.mSurfaceView.getHolder();
            holder2.setFormat(-2);
            holder2.addCallback(this);
        }

        void delete() {
            if (this.mSurfaceView != null) {
                SubtitleSurfaceHandler.this.mParent.removeView(this.mSurfaceView);
                this.mSurfaceView = null;
            }
        }

        void release() {
            this.mShouldNotify = false;
            SurfaceHolder surfaceHolder = this.mSurfaceHolder;
            if (surfaceHolder != null) {
                surfaceHolder.removeCallback(this);
            }
        }

        void changeViewSize(int i, int i2) {
            SurfaceView surfaceView = this.mSurfaceView;
            if (surfaceView != null) {
                ViewGroup.LayoutParams layoutParams = surfaceView.getLayoutParams();
                layoutParams.width = i;
                layoutParams.height = i2;
                this.mSurfaceView.setLayoutParams(layoutParams);
            }
        }

        void setVisibility(int i) {
            SurfaceView surfaceView = this.mSurfaceView;
            if (surfaceView != null) {
                surfaceView.setVisibility(i);
            }
        }

        boolean isWaitingSurface() {
            return this.mSurfaceView != null && this.mSurfaceHolder == null;
        }
    }
}
