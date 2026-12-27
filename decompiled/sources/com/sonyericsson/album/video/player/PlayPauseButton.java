package com.sonyericsson.album.video.player;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.os.Handler;
import android.os.Looper;
import android.util.AttributeSet;
import android.view.View;
import com.sonyericsson.album.video.C0686R;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes.dex */
public class PlayPauseButton extends View {
    private static final int[] RES_PLAY_PAUSE_ANIMATION = {C0686R.drawable.movie_playview_play, C0686R.drawable.movie_playview_play_pause_1, C0686R.drawable.movie_playview_play_pause_2, C0686R.drawable.movie_playview_play_pause_3, C0686R.drawable.movie_playview_play_pause_4, C0686R.drawable.movie_playview_play_pause_5, C0686R.drawable.movie_playview_play_pause_6, C0686R.drawable.movie_playview_play_pause_7, C0686R.drawable.movie_playview_play_pause_8, C0686R.drawable.movie_playview_play_pause_9, C0686R.drawable.movie_playview_play_pause_10, C0686R.drawable.movie_playview_play_pause_11, C0686R.drawable.movie_playview_play_pause_12, C0686R.drawable.movie_playview_play_pause_13, C0686R.drawable.movie_playview_play_pause_14, C0686R.drawable.movie_playview_play_pause_15, C0686R.drawable.movie_playview_play_pause_16, C0686R.drawable.movie_playview_play_pause_17, C0686R.drawable.movie_playview_pause};
    private Runnable mAnimator;
    private final ArrayList<Bitmap> mBitmaps;
    private int mCurrentImage;
    private Handler mHandler;
    private Matrix mMatrix;
    private OnAnimationListener mOnAnimationListener;
    private final Paint mPaint;
    private boolean mPlaying;
    private float mScaleX;
    private float mScaleY;

    public interface OnAnimationListener {
        void onAnimationEnd();
    }

    public PlayPauseButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mBitmaps = new ArrayList<>();
        this.mMatrix = new Matrix();
        this.mHandler = new Handler(Looper.getMainLooper());
        this.mAnimator = new Runnable() { // from class: com.sonyericsson.album.video.player.PlayPauseButton.1
            @Override // java.lang.Runnable
            public void run() {
                PlayPauseButton.this.mCurrentImage += PlayPauseButton.this.mPlaying ? 1 : -1;
                PlayPauseButton.this.invalidate();
                if ((PlayPauseButton.this.mPlaying && PlayPauseButton.this.mCurrentImage < PlayPauseButton.this.mBitmaps.size() - 1) || (!PlayPauseButton.this.mPlaying && PlayPauseButton.this.mCurrentImage > 0)) {
                    PlayPauseButton.this.postOnAnimationDelayed(this, 16L);
                } else if (PlayPauseButton.this.mOnAnimationListener != null) {
                    PlayPauseButton.this.mOnAnimationListener.onAnimationEnd();
                }
            }
        };
        setFocusable(true);
        this.mPaint = new Paint(2);
        loadBitmaps(RES_PLAY_PAUSE_ANIMATION);
    }

    public void setPlaying(boolean z, boolean z2) {
        if (this.mPlaying == z) {
            OnAnimationListener onAnimationListener = this.mOnAnimationListener;
            if (onAnimationListener != null) {
                onAnimationListener.onAnimationEnd();
                return;
            }
            return;
        }
        this.mPlaying = z;
        if (z2) {
            removeCallbacks(this.mAnimator);
            postOnAnimation(this.mAnimator);
            return;
        }
        this.mCurrentImage = z ? this.mBitmaps.size() - 1 : 0;
        invalidate();
        OnAnimationListener onAnimationListener2 = this.mOnAnimationListener;
        if (onAnimationListener2 != null) {
            onAnimationListener2.onAnimationEnd();
        }
    }

    public void setColorFilter(int i) {
        this.mPaint.setColorFilter(new PorterDuffColorFilter(i, PorterDuff.Mode.SRC_ATOP));
        invalidate();
    }

    public void clearColorFilter() {
        this.mPaint.setColorFilter(null);
        invalidate();
    }

    @Override // android.view.View
    public void setPressed(boolean z) {
        super.setPressed(z);
        invalidate();
    }

    @Override // android.view.View
    protected void onFocusChanged(boolean z, int i, Rect rect) {
        super.onFocusChanged(z, i, rect);
        invalidate();
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        setMeasuredDimension(this.mBitmaps.get(0).getWidth() + getPaddingLeft() + getPaddingRight(), this.mBitmaps.get(0).getHeight() + getPaddingTop() + getPaddingBottom());
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        Bitmap currentBitmap = getCurrentBitmap();
        int i = this.mCurrentImage;
        if (i == 0 || i == this.mBitmaps.size() - 1) {
            this.mMatrix.setScale(1.0f, 1.0f);
        } else {
            this.mMatrix.setScale(this.mScaleX, this.mScaleY);
        }
        this.mMatrix.postTranslate(getPaddingLeft(), getPaddingTop());
        if (currentBitmap == null || currentBitmap.isRecycled()) {
            return;
        }
        canvas.drawBitmap(currentBitmap, this.mMatrix, this.mPaint);
    }

    @Override // android.view.View
    public void setEnabled(boolean z) {
        super.setEnabled(z);
        invalidate();
    }

    @Override // android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        recycleBitmaps(this.mBitmaps);
        this.mBitmaps.clear();
    }

    void clearButtonAnimation() {
        removeCallbacks(this.mAnimator);
        this.mCurrentImage = this.mPlaying ? this.mBitmaps.size() - 1 : 0;
        invalidate();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void recycleBitmaps(List<Bitmap> list) {
        for (Bitmap bitmap : list) {
            if (bitmap != null && !bitmap.isRecycled()) {
                bitmap.recycle();
            }
        }
    }

    private void loadBitmaps(int[] iArr) {
        Resources resources = getResources();
        this.mBitmaps.add(BitmapFactory.decodeResource(resources, iArr[0]));
        this.mBitmaps.add(BitmapFactory.decodeResource(resources, iArr[iArr.length - 1]));
        ExecutorService executorServiceNewSingleThreadExecutor = Executors.newSingleThreadExecutor();
        executorServiceNewSingleThreadExecutor.execute(new LoadBitmapsTask(iArr));
        executorServiceNewSingleThreadExecutor.shutdown();
    }

    private Bitmap getCurrentBitmap() {
        int size = this.mBitmaps.size();
        int i = this.mCurrentImage;
        if (i < 0) {
            this.mCurrentImage = 0;
        } else {
            int i2 = size - 1;
            if (i > i2) {
                this.mCurrentImage = i2;
            }
        }
        return this.mBitmaps.get(this.mCurrentImage);
    }

    void setOnAnimationListener(OnAnimationListener onAnimationListener) {
        this.mOnAnimationListener = onAnimationListener;
    }

    private class LoadBitmapsTask implements Runnable {
        private int[] mResIds;

        private LoadBitmapsTask(int[] iArr) {
            this.mResIds = iArr;
        }

        @Override // java.lang.Runnable
        public void run() {
            Resources resources = PlayPauseButton.this.getResources();
            final ArrayList arrayList = new ArrayList(this.mResIds.length - 2);
            int length = this.mResIds.length - 1;
            for (int i = 1; i < length; i++) {
                arrayList.add(BitmapFactory.decodeResource(resources, this.mResIds[i]));
            }
            PlayPauseButton.this.mHandler.post(new Runnable() { // from class: com.sonyericsson.album.video.player.PlayPauseButton.LoadBitmapsTask.1
                @Override // java.lang.Runnable
                public void run() {
                    if (PlayPauseButton.this.mBitmaps.size() == 0) {
                        PlayPauseButton.recycleBitmaps(arrayList);
                        return;
                    }
                    PlayPauseButton.this.mBitmaps.addAll(1, arrayList);
                    if (PlayPauseButton.this.mCurrentImage > 0) {
                        PlayPauseButton.this.mCurrentImage += arrayList.size();
                    }
                    PlayPauseButton.this.mScaleX = ((Bitmap) PlayPauseButton.this.mBitmaps.get(0)).getWidth() / ((Bitmap) PlayPauseButton.this.mBitmaps.get(1)).getWidth();
                    PlayPauseButton.this.mScaleY = ((Bitmap) PlayPauseButton.this.mBitmaps.get(0)).getHeight() / ((Bitmap) PlayPauseButton.this.mBitmaps.get(1)).getHeight();
                }
            });
        }
    }
}
