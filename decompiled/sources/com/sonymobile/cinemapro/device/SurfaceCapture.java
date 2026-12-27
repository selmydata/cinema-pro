package com.sonymobile.cinemapro.device;

import android.graphics.Bitmap;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.os.Handler;
import android.os.HandlerThread;
import android.view.PixelCopy;
import android.view.Surface;
import com.sonymobile.cinemapro.common.util.CamLog;

/* JADX INFO: loaded from: classes.dex */
class SurfaceCapture {
    private static final String WORKER_THREAD_NAME = "SurfaceCapture";
    private static final int WORKER_THREAD_PRIORITY = 10;
    private Handler mHandler;
    private HandlerThread mHandlerThread;
    private Surface mSurface;

    public interface ResultCallback {
        void onPreviewThumbnailCreated(Bitmap bitmap);
    }

    SurfaceCapture() {
    }

    void initialize() {
        if (this.mHandlerThread == null) {
            HandlerThread handlerThread = new HandlerThread(WORKER_THREAD_NAME, 10);
            this.mHandlerThread = handlerThread;
            handlerThread.start();
            this.mHandler = new Handler(this.mHandlerThread.getLooper());
        }
    }

    void release() {
        HandlerThread handlerThread = this.mHandlerThread;
        if (handlerThread != null) {
            handlerThread.quit();
            this.mHandlerThread = null;
            this.mHandler = null;
        }
    }

    void setSurface(Surface surface) {
        this.mSurface = surface;
    }

    void createThumbnail(int i, Rect rect, ResultCallback resultCallback) {
        this.mHandler.post(new CaptureTask(i, this.mSurface, rect, resultCallback));
    }

    private class CaptureTask implements Runnable, PixelCopy.OnPixelCopyFinishedListener {
        private ResultCallback mCallback;
        private Bitmap mCopiedBitmap;
        private int mSensorOrientation;
        private Surface mSurface;
        private Rect mSurfaceRect;

        private CaptureTask(int i, Surface surface, Rect rect, ResultCallback resultCallback) {
            this.mSensorOrientation = i;
            this.mSurface = surface;
            this.mSurfaceRect = rect;
            this.mCallback = resultCallback;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.mCopiedBitmap = Bitmap.createBitmap(this.mSurfaceRect.height(), this.mSurfaceRect.width(), Bitmap.Config.ARGB_8888);
            Surface surface = this.mSurface;
            if (surface == null || !surface.isValid()) {
                CamLog.m77d("PixelCopy source Surface is not valid");
                ResultCallback resultCallback = this.mCallback;
                if (resultCallback != null) {
                    resultCallback.onPreviewThumbnailCreated(null);
                    return;
                }
                return;
            }
            PixelCopy.request(this.mSurface, this.mCopiedBitmap, this, SurfaceCapture.this.mHandler);
        }

        @Override // android.view.PixelCopy.OnPixelCopyFinishedListener
        public void onPixelCopyFinished(int i) {
            Bitmap bitmapCreateBitmap;
            if (this.mCallback == null) {
                return;
            }
            if (i == 0 || this.mCopiedBitmap != null) {
                Matrix matrix = new Matrix();
                if (2 == this.mSensorOrientation) {
                    matrix.postRotate(-90.0f);
                }
                Bitmap bitmap = this.mCopiedBitmap;
                bitmapCreateBitmap = Bitmap.createBitmap(bitmap, 0, 0, bitmap.getWidth(), this.mCopiedBitmap.getHeight(), matrix, true);
            } else {
                CamLog.m77d("Error in PixelCopy: " + i);
                bitmapCreateBitmap = null;
            }
            this.mCallback.onPreviewThumbnailCreated(bitmapCreateBitmap);
        }
    }
}
