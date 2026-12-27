package com.sonymobile.album.cinema.common.widget;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.PointF;
import android.graphics.PorterDuff;
import android.net.Uri;
import android.util.AttributeSet;
import android.util.Log;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewParent;
import android.view.animation.Animation;
import android.view.animation.ScaleAnimation;
import android.view.animation.Transformation;
import android.widget.ImageView;
import androidx.appcompat.widget.AppCompatImageView;
import androidx.core.view.GestureDetectorCompat;
import androidx.core.view.ViewCompat;
import com.sonymobile.album.cinema.C0877R;
import com.sonymobile.album.cinema.util.ThumbnailUtils;

/* JADX INFO: loaded from: classes.dex */
public class ScreenGrabCustomImageView extends AppCompatImageView implements View.OnTouchListener {
    private static final int ANIMATION_SCALE_DURATION = 200;
    private static final float APPROXIMATE_SCALE = 0.1f;
    private static final float DEFAULT_SCALE = 1.0f;
    private static final float DOUBLE_TAP_SCALE = 2.0f;
    private static final int IMAGE_SIZE = 2048;
    private static final int MATRIX_VALUES_NUM = 9;
    private static final float MAX_SCALE = 5.0f;
    private static final int MODE_DRAG = 1;
    private static final int MODE_NONE = 0;
    private static final int MODE_ZOOM = 2;
    private static final float SPAN_LIMIT = 10.0f;
    private static final int SWIPE_DOWN_THRESHOLD_PX = 400;
    private static final String TAG = "ScreenGrabCustomImageView";
    private DoubleTapAnimation mAnimation;
    private Bitmap mBitmap;
    private PointF mDownPoint;
    private GestureDetectorCompat mGestureDetector;
    private Matrix mImageMatrix;
    private Uri mImageUri;
    private float mInitialScale;
    private boolean mIsBroken;
    private PointF mMidPoint;
    private int mMode;
    private PointF mMovePoint;
    private Matrix mSavedImageMatrix;
    private float mSpan;
    private OnStateChangedListener mStateChangedListener;

    public enum ImageState {
        NONE,
        TRANSLATING
    }

    public interface OnStateChangedListener {
        void onStateChanged(ImageState imageState);

        void onSwipeDownFinished();

        void onSwipeDownStarted();
    }

    public ScreenGrabCustomImageView(Context context) {
        super(context);
        this.mImageUri = null;
        this.mBitmap = null;
        this.mMidPoint = new PointF();
        this.mMovePoint = new PointF();
        this.mDownPoint = new PointF();
        this.mImageMatrix = new Matrix();
        this.mSavedImageMatrix = new Matrix();
        this.mSpan = 0.0f;
        this.mInitialScale = 1.0f;
        this.mMode = 0;
        this.mIsBroken = false;
        initialize(context);
    }

    public ScreenGrabCustomImageView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mImageUri = null;
        this.mBitmap = null;
        this.mMidPoint = new PointF();
        this.mMovePoint = new PointF();
        this.mDownPoint = new PointF();
        this.mImageMatrix = new Matrix();
        this.mSavedImageMatrix = new Matrix();
        this.mSpan = 0.0f;
        this.mInitialScale = 1.0f;
        this.mMode = 0;
        this.mIsBroken = false;
        initialize(context);
    }

    public ScreenGrabCustomImageView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mImageUri = null;
        this.mBitmap = null;
        this.mMidPoint = new PointF();
        this.mMovePoint = new PointF();
        this.mDownPoint = new PointF();
        this.mImageMatrix = new Matrix();
        this.mSavedImageMatrix = new Matrix();
        this.mSpan = 0.0f;
        this.mInitialScale = 1.0f;
        this.mMode = 0;
        this.mIsBroken = false;
        initialize(context);
    }

    @Override // android.view.View.OnTouchListener
    public boolean onTouch(View view, MotionEvent motionEvent) {
        int action = motionEvent.getAction() & 255;
        boolean zOnTouchDragEvent = onTouchDragEvent(motionEvent, action);
        if (!zOnTouchDragEvent) {
            zOnTouchDragEvent = onTouchPointerEvent(motionEvent, action);
        }
        return this.mGestureDetector.onTouchEvent(motionEvent) | zOnTouchDragEvent;
    }

    @Override // android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        if (getWidth() == 0) {
            return;
        }
        Bitmap bitmap = this.mBitmap;
        if (bitmap != null) {
            bitmap.recycle();
        }
        drawInitialize();
    }

    @Override // android.widget.ImageView, android.view.View
    protected void onDraw(Canvas canvas) {
        Matrix imageMatrix = super.getImageMatrix();
        float[] fArr = new float[9];
        if (this.mMode == 2) {
            super.onDraw(canvas);
            imageMatrix = super.getImageMatrix();
            canvas.drawColor(ViewCompat.MEASURED_STATE_MASK, PorterDuff.Mode.SRC_OVER);
        }
        imageMatrix.getValues(fArr);
        setCenteringY(this.mBitmap, fArr[0], imageMatrix);
        setCenteringX(this.mBitmap, fArr[0], imageMatrix);
        checkAndSetXPosition(this.mBitmap, fArr[0], imageMatrix);
        checkAndSetYPosition(this.mBitmap, fArr[4], imageMatrix);
        super.setImageMatrix(imageMatrix);
        super.onDraw(canvas);
    }

    public void setImageUri(Uri uri) {
        if (uri == null) {
            return;
        }
        this.mImageUri = uri;
    }

    public void setOnStateChangedListener(OnStateChangedListener onStateChangedListener) {
        this.mStateChangedListener = onStateChangedListener;
    }

    private void initialize(Context context) {
        setScaleType(ImageView.ScaleType.MATRIX);
        setOnTouchListener(this);
        this.mGestureDetector = new GestureDetectorCompat(context, new OnGestureListener());
    }

    private void setMode(int i) {
        this.mMode = i;
    }

    private void drawInitialize() {
        Bitmap bitmap = this.mBitmap;
        if (bitmap != null) {
            bitmap.recycle();
        }
        if (this.mImageUri == null) {
            return;
        }
        Bitmap imageThumbnail = ThumbnailUtils.getImageThumbnail(getContext(), this.mImageUri, 2048);
        this.mBitmap = imageThumbnail;
        if (imageThumbnail == null) {
            this.mBitmap = BitmapFactory.decodeResource(getResources(), C0877R.drawable.cine_arch_image_broken_thumb);
            this.mIsBroken = true;
        }
        super.setImageBitmap(this.mBitmap);
        float[] fArr = new float[9];
        this.mImageMatrix.getValues(fArr);
        float initialScale = getInitialScale(this.mBitmap);
        this.mInitialScale = initialScale;
        setCenteringY(this.mBitmap, initialScale, this.mImageMatrix);
        if (fArr[0] == 1.0f) {
            Matrix matrix = this.mImageMatrix;
            float f = this.mInitialScale;
            matrix.postScale(f, f);
            this.mSavedImageMatrix.set(this.mImageMatrix);
        }
        super.setImageMatrix(this.mImageMatrix);
    }

    private float getInitialScale(Bitmap bitmap) {
        if (bitmap == null) {
            return 1.0f;
        }
        return Math.min(super.getWidth() / bitmap.getWidth(), super.getHeight() / bitmap.getHeight());
    }

    private boolean onTouchDragEvent(MotionEvent motionEvent, int i) {
        if (i == 0) {
            actionDown(motionEvent);
            setMode(1);
            return true;
        }
        if (i == 1) {
            setMode(0);
            actionUp(motionEvent);
            this.mSavedImageMatrix.set(super.getImageMatrix());
            return true;
        }
        if (i != 2) {
            if (i == 3) {
                setMode(0);
                actionCancel(motionEvent);
                this.mSavedImageMatrix.set(super.getImageMatrix());
                return true;
            }
        } else if (this.mMode == 1) {
            actionMove(motionEvent);
            this.mMovePoint.set(motionEvent.getX(), motionEvent.getY());
            return true;
        }
        return false;
    }

    private boolean onTouchPointerEvent(MotionEvent motionEvent, int i) {
        ViewParent parent = getParent();
        if (i == 2) {
            if (this.mMode == 2) {
                return actionPointerMove(motionEvent);
            }
            return false;
        }
        if (i == 5) {
            actionPointerDown(motionEvent);
            setMode(2);
            if (parent != null) {
                parent.requestDisallowInterceptTouchEvent(true);
            }
        } else {
            if (i != 6) {
                return false;
            }
            setMode(0);
            if (this.mStateChangedListener != null) {
                if (isScaled()) {
                    this.mStateChangedListener.onStateChanged(ImageState.TRANSLATING);
                } else {
                    Matrix matrix = this.mImageMatrix;
                    float f = this.mInitialScale;
                    matrix.setScale(f, f);
                    this.mStateChangedListener.onStateChanged(ImageState.NONE);
                    super.setImageMatrix(this.mImageMatrix);
                }
            }
            this.mSavedImageMatrix.set(super.getImageMatrix());
            if (parent != null) {
                parent.requestDisallowInterceptTouchEvent(false);
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setValueToMatrix(int i, float f, Matrix matrix) {
        float[] fArr = new float[9];
        matrix.getValues(fArr);
        fArr[i] = f;
        matrix.setValues(fArr);
    }

    private void setCenteringX(Bitmap bitmap, float f, Matrix matrix) {
        if (bitmap == null) {
            return;
        }
        float width = super.getWidth();
        float width2 = bitmap.getWidth() * f;
        matrix.getValues(new float[9]);
        float f2 = width - width2;
        if (f2 > 0.0f) {
            setValueToMatrix(2, f2 / 2.0f, matrix);
        }
    }

    private void setCenteringY(Bitmap bitmap, float f, Matrix matrix) {
        if (bitmap == null) {
            return;
        }
        float height = super.getHeight();
        float height2 = bitmap.getHeight() * f;
        matrix.getValues(new float[9]);
        float f2 = height - height2;
        if (f2 > 0.0f) {
            setValueToMatrix(5, f2 / 2.0f, matrix);
        }
    }

    private void checkAndSetXPosition(Bitmap bitmap, float f, Matrix matrix) {
        if (bitmap == null) {
            return;
        }
        float width = super.getWidth();
        float width2 = bitmap.getWidth() * f;
        float[] fArr = new float[9];
        matrix.getValues(fArr);
        float f2 = fArr[2];
        if (width > width2) {
            return;
        }
        if (f2 > 0.0f) {
            setValueToMatrix(2, 0.0f, matrix);
            return;
        }
        float f3 = width2 + f2;
        if (f3 < width) {
            setValueToMatrix(2, f2 + (width - f3), matrix);
        }
    }

    private void checkAndSetYPosition(Bitmap bitmap, float f, Matrix matrix) {
        if (bitmap == null) {
            return;
        }
        float height = super.getHeight();
        float height2 = bitmap.getHeight() * f;
        float[] fArr = new float[9];
        matrix.getValues(fArr);
        float f2 = fArr[5];
        if (height > height2) {
            return;
        }
        if (f2 > 0.0f) {
            setValueToMatrix(5, 0.0f, matrix);
            return;
        }
        float f3 = height2 + f2;
        if (f3 < height) {
            setValueToMatrix(5, f2 + (height - f3), matrix);
        }
    }

    private void actionDown(MotionEvent motionEvent) {
        this.mMovePoint.set(motionEvent.getX(), motionEvent.getY());
        this.mDownPoint.set(motionEvent.getX(), motionEvent.getY());
        this.mImageMatrix.set(this.mSavedImageMatrix);
    }

    private void actionMove(MotionEvent motionEvent) {
        PointF pointF = new PointF(motionEvent.getX(), motionEvent.getY());
        float f = pointF.x - this.mMovePoint.x;
        float f2 = pointF.y - this.mMovePoint.y;
        if (!isScaled()) {
            int rawY = (int) (this.mDownPoint.y - motionEvent.getRawY());
            if (rawY >= 0 || Math.abs(rawY) <= ViewConfiguration.get(getContext()).getScaledPagingTouchSlop()) {
                return;
            }
            setTranslationY(-rawY);
            this.mStateChangedListener.onStateChanged(ImageState.TRANSLATING);
            this.mStateChangedListener.onSwipeDownStarted();
            return;
        }
        this.mImageMatrix.postTranslate(f, f2);
        float[] fArr = new float[9];
        this.mImageMatrix.getValues(fArr);
        checkAndSetXPosition(this.mBitmap, fArr[0], this.mImageMatrix);
        checkAndSetYPosition(this.mBitmap, fArr[4], this.mImageMatrix);
        super.setImageMatrix(this.mImageMatrix);
    }

    private void actionUp(MotionEvent motionEvent) {
        if (isScaled()) {
            return;
        }
        this.mStateChangedListener.onStateChanged(ImageState.NONE);
        int rawY = (int) (this.mDownPoint.y - motionEvent.getRawY());
        if (rawY < 0 && Math.abs(rawY) > 400) {
            this.mStateChangedListener.onSwipeDownFinished();
        } else {
            setTranslationY(0.0f);
        }
    }

    private void actionCancel(MotionEvent motionEvent) {
        if (isScaled()) {
            return;
        }
        this.mStateChangedListener.onStateChanged(ImageState.NONE);
        setTranslationY(0.0f);
    }

    private boolean actionPointerDown(MotionEvent motionEvent) {
        float span = getSpan(motionEvent);
        if (span < 10.0f) {
            return false;
        }
        this.mSpan = span;
        this.mMidPoint.set((motionEvent.getX(0) + motionEvent.getX(1)) / 2.0f, (motionEvent.getY(0) + motionEvent.getY(1)) / 2.0f);
        this.mSavedImageMatrix.set(super.getImageMatrix());
        return true;
    }

    private boolean actionPointerMove(MotionEvent motionEvent) {
        this.mImageMatrix.set(this.mSavedImageMatrix);
        float matrixScale = getMatrixScale(this.mImageMatrix);
        float scale = getScale(motionEvent);
        float f = matrixScale * scale;
        if (this.mIsBroken || f < this.mInitialScale || f > 5.0f) {
            return false;
        }
        this.mImageMatrix.postScale(scale, scale, this.mMidPoint.x, this.mMidPoint.y);
        super.setImageMatrix(this.mImageMatrix);
        return true;
    }

    private float getScale(MotionEvent motionEvent) {
        return getSpan(motionEvent) / this.mSpan;
    }

    private float getMatrixScale(Matrix matrix) {
        float[] fArr = new float[9];
        matrix.getValues(fArr);
        float f = fArr[0];
        if (f == 0.0f) {
            return 1.0f;
        }
        return f;
    }

    private float getSpan(MotionEvent motionEvent) {
        float x = motionEvent.getX(0) - motionEvent.getX(1);
        float y = motionEvent.getY(0) - motionEvent.getY(1);
        return (float) Math.sqrt((x * x) + (y * y));
    }

    private boolean isScaled() {
        return getMatrixScale(this.mImageMatrix) > this.mInitialScale + 0.1f;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startScaleAnimation(int i, MotionEvent motionEvent) {
        final float f;
        final ImageState imageState;
        DoubleTapAnimation doubleTapAnimation = this.mAnimation;
        if (doubleTapAnimation == null || !doubleTapAnimation.hasStarted()) {
            this.mImageMatrix.set(this.mSavedImageMatrix);
            if (isScaled()) {
                f = this.mInitialScale;
                imageState = ImageState.NONE;
            } else {
                f = this.mInitialScale * 2.0f;
                imageState = ImageState.TRANSLATING;
            }
            Animation.AnimationListener animationListener = new Animation.AnimationListener() { // from class: com.sonymobile.album.cinema.common.widget.ScreenGrabCustomImageView.1
                @Override // android.view.animation.Animation.AnimationListener
                public void onAnimationRepeat(Animation animation) {
                }

                @Override // android.view.animation.Animation.AnimationListener
                public void onAnimationStart(Animation animation) {
                }

                @Override // android.view.animation.Animation.AnimationListener
                public void onAnimationEnd(Animation animation) {
                    if (ScreenGrabCustomImageView.this.mStateChangedListener != null) {
                        ScreenGrabCustomImageView.this.mStateChangedListener.onStateChanged(imageState);
                    }
                    ScreenGrabCustomImageView screenGrabCustomImageView = ScreenGrabCustomImageView.this;
                    screenGrabCustomImageView.setValueToMatrix(0, f, screenGrabCustomImageView.mImageMatrix);
                    ScreenGrabCustomImageView screenGrabCustomImageView2 = ScreenGrabCustomImageView.this;
                    screenGrabCustomImageView2.setValueToMatrix(4, f, screenGrabCustomImageView2.mImageMatrix);
                    ScreenGrabCustomImageView screenGrabCustomImageView3 = ScreenGrabCustomImageView.this;
                    screenGrabCustomImageView3.setImageMatrix(screenGrabCustomImageView3.mImageMatrix);
                    ScreenGrabCustomImageView.this.mSavedImageMatrix.set(ScreenGrabCustomImageView.this.mImageMatrix);
                    ScreenGrabCustomImageView.this.mAnimation = null;
                }
            };
            if (isScaled()) {
                float[] fArr = new float[9];
                this.mImageMatrix.getValues(fArr);
                if (fArr[0] > 2.0f) {
                    this.mAnimation = new DoubleTapAnimation(fArr[0], this.mInitialScale, motionEvent.getX(), motionEvent.getY());
                } else {
                    this.mAnimation = new DoubleTapAnimation(fArr[0], this.mInitialScale, Math.abs(fArr[2]), Math.abs(fArr[5]));
                }
            } else {
                float f2 = this.mInitialScale;
                this.mAnimation = new DoubleTapAnimation(f2, f2 * 2.0f, motionEvent.getX(), motionEvent.getY());
            }
            this.mAnimation.setDuration(i);
            this.mAnimation.setFillEnabled(true);
            this.mAnimation.setRepeatCount(0);
            this.mAnimation.setAnimationListener(animationListener);
            startAnimation(this.mAnimation);
        }
    }

    private void dumpMatrix(Matrix matrix) {
        float[] fArr = new float[9];
        matrix.getValues(fArr);
        int i = 0;
        for (int i2 = 0; i2 < 9; i2++) {
            Log.v(TAG, "matrix value[" + i + "] = " + fArr[i2]);
            i++;
        }
    }

    private final class OnGestureListener extends GestureDetector.SimpleOnGestureListener {
        private OnGestureListener() {
        }

        @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
        public boolean onDoubleTap(MotionEvent motionEvent) {
            if (ScreenGrabCustomImageView.this.mIsBroken) {
                return true;
            }
            ScreenGrabCustomImageView.this.startScaleAnimation(200, motionEvent);
            return true;
        }

        @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
        public boolean onSingleTapConfirmed(MotionEvent motionEvent) {
            return ScreenGrabCustomImageView.this.performClick();
        }
    }

    private class DoubleTapAnimation extends ScaleAnimation {
        float mFromScale;
        float mPivotX;
        float mPivotY;
        float mToScale;

        public DoubleTapAnimation(float f, float f2, float f3, float f4) {
            super(f, f2, f, f2, f3, f4);
            this.mFromScale = f;
            this.mToScale = f2;
            this.mPivotX = f3;
            this.mPivotY = f4;
        }

        @Override // android.view.animation.ScaleAnimation, android.view.animation.Animation
        protected void applyTransformation(float f, Transformation transformation) {
            float[] fArr = new float[9];
            ScreenGrabCustomImageView.this.mImageMatrix.getValues(fArr);
            float f2 = this.mFromScale;
            float f3 = (f2 + ((this.mToScale - f2) * f)) / fArr[0];
            ScreenGrabCustomImageView.this.mImageMatrix.postScale(f3, f3, this.mPivotX, this.mPivotY);
            ScreenGrabCustomImageView screenGrabCustomImageView = ScreenGrabCustomImageView.this;
            screenGrabCustomImageView.setImageMatrix(screenGrabCustomImageView.mImageMatrix);
        }
    }
}
