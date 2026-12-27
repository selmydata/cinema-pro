package com.sonymobile.cameracommon.evf;

import android.content.Context;
import android.graphics.Rect;
import android.hardware.display.DisplayManager;
import android.util.Size;
import android.view.Display;
import android.view.Surface;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import android.view.View;
import android.view.ViewGroup;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.common.util.CamLog;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public class SurfaceViewEvf implements Evf {
    private static final float SURFACE_FRAME_RATE = 60.0f;
    private static final String TAG = "SurfaceViewEvf";
    private Size mSurfaceSize;
    private SurfaceView mSurfaceView = null;
    private Rect mEvfRect = new Rect();
    private SurfaceViewCallback mSurfaceViewCallback = new SurfaceViewCallback();
    private Evf.LifeCycleCallback mLifeCycleCallback = null;

    @Override // com.sonymobile.cameracommon.evf.Evf
    public void show() {
        if (CamLog.DEBUG) {
            CamLog.m77d("show()");
        }
        SurfaceView surfaceView = this.mSurfaceView;
        if (surfaceView != null) {
            surfaceView.setVisibility(0);
        }
    }

    @Override // com.sonymobile.cameracommon.evf.Evf
    public void hide() {
        if (CamLog.DEBUG) {
            CamLog.m77d("hide()");
        }
        SurfaceView surfaceView = this.mSurfaceView;
        if (surfaceView != null) {
            surfaceView.setVisibility(8);
        }
    }

    @Override // com.sonymobile.cameracommon.evf.Evf
    public boolean isShown() {
        SurfaceView surfaceView = this.mSurfaceView;
        return surfaceView != null && surfaceView.getVisibility() == 0;
    }

    @Override // com.sonymobile.cameracommon.evf.Evf
    public View asView() {
        if (CamLog.DEBUG) {
            CamLog.m77d("asView()");
        }
        return this.mSurfaceView;
    }

    @Override // com.sonymobile.cameracommon.evf.Evf
    public Rect getRect() {
        this.mEvfRect.set(this.mSurfaceView.getLeft(), this.mSurfaceView.getTop(), this.mSurfaceView.getRight(), this.mSurfaceView.getBottom());
        if (CamLog.DEBUG) {
            CamLog.m77d("getRect() : Rect=" + this.mEvfRect.toString());
        }
        return this.mEvfRect;
    }

    @Override // com.sonymobile.cameracommon.evf.Evf
    public void resize(int i, int i2) {
        if (CamLog.DEBUG) {
            CamLog.m77d("resize() : Width=" + i + ", Height = " + i2);
        }
        ViewGroup.LayoutParams layoutParams = this.mSurfaceView.getLayoutParams();
        layoutParams.width = i;
        layoutParams.height = i2;
        this.mSurfaceView.setLayoutParams(layoutParams);
    }

    @Override // com.sonymobile.cameracommon.evf.Evf
    public void setLifeCycleCallback(Evf.LifeCycleCallback lifeCycleCallback) {
        this.mLifeCycleCallback = lifeCycleCallback;
    }

    @Override // com.sonymobile.cameracommon.evf.Evf
    public void onCreate(Context context) {
        if (CamLog.DEBUG) {
            CamLog.m77d("onCreate() : E");
        }
        SurfaceView surfaceView = new SurfaceView(context);
        this.mSurfaceView = surfaceView;
        surfaceView.setVisibility(4);
        this.mSurfaceView.getHolder().addCallback(this.mSurfaceViewCallback);
        if (CamLog.DEBUG) {
            CamLog.m77d("onCreate() : X");
        }
    }

    @Override // com.sonymobile.cameracommon.evf.Evf
    public void onResume() {
        if (CamLog.DEBUG) {
            CamLog.m77d("onResume() : E");
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("onResume() : X");
        }
    }

    @Override // com.sonymobile.cameracommon.evf.Evf
    public void onPause() {
        if (CamLog.DEBUG) {
            CamLog.m77d("onPause() : E");
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("onPause() : X");
        }
    }

    @Override // com.sonymobile.cameracommon.evf.Evf
    public void onDestroy() {
        if (CamLog.DEBUG) {
            CamLog.m77d("onDestroy() : E");
        }
        SurfaceView surfaceView = this.mSurfaceView;
        if (surfaceView != null) {
            surfaceView.getHolder().removeCallback(this.mSurfaceViewCallback);
            this.mSurfaceView = null;
        }
        this.mLifeCycleCallback = null;
        if (CamLog.DEBUG) {
            CamLog.m77d("onDestroy() : X");
        }
    }

    private class SurfaceViewCallback implements SurfaceHolder.Callback {
        private SurfaceViewCallback() {
        }

        @Override // android.view.SurfaceHolder.Callback
        public void surfaceCreated(SurfaceHolder surfaceHolder) {
            Rect surfaceFrame = surfaceHolder.getSurfaceFrame();
            if (CamLog.DEBUG) {
                CamLog.m77d("surfaceCreated(" + surfaceFrame.width() + "," + surfaceFrame.height() + ") : E");
            }
            if (verifySurfaceSize(surfaceFrame.width(), surfaceFrame.height())) {
                SurfaceViewEvf surfaceViewEvf = SurfaceViewEvf.this;
                surfaceViewEvf.setSurfaceFrameRate(surfaceViewEvf.mSurfaceView.getHolder().getSurface());
                SurfaceViewEvf.this.mSurfaceSize = new Size(surfaceFrame.width(), surfaceFrame.height());
                SurfaceViewEvf.this.mLifeCycleCallback.onEvfInitialized(SurfaceViewEvf.this, surfaceFrame.width(), surfaceFrame.height());
                if (CamLog.DEBUG) {
                    CamLog.m77d("surfaceCreated() : X");
                }
            }
        }

        @Override // android.view.SurfaceHolder.Callback
        public void surfaceChanged(SurfaceHolder surfaceHolder, int i, int i2, int i3) {
            if (CamLog.DEBUG) {
                CamLog.m77d("surfaceChanged(" + i2 + "," + i3 + ") : E");
            }
            if (verifySurfaceSize(i2, i3)) {
                SurfaceViewEvf.this.mSurfaceSize = new Size(i2, i3);
                SurfaceViewEvf.this.mLifeCycleCallback.onEvfSizeChanged(SurfaceViewEvf.this, i2, i3);
                if (CamLog.DEBUG) {
                    CamLog.m77d("surfaceChanged() : X");
                }
            }
        }

        @Override // android.view.SurfaceHolder.Callback
        public void surfaceDestroyed(SurfaceHolder surfaceHolder) {
            if (CamLog.DEBUG) {
                CamLog.m77d("surfaceDestroyed() : E");
            }
            SurfaceViewEvf.this.mSurfaceSize = null;
            SurfaceViewEvf.this.mLifeCycleCallback.onEvfFinalized(SurfaceViewEvf.this);
            if (CamLog.DEBUG) {
                CamLog.m77d("surfaceDestroyed() : X");
            }
        }

        private boolean verifySurfaceSize(int i, int i2) {
            if (SurfaceViewEvf.this.mSurfaceView == null) {
                CamLog.m85w("Surface view has been destroyed");
                return false;
            }
            int iWidth = SurfaceViewEvf.this.mSurfaceView.getHolder().getSurfaceFrame().width();
            if (i != iWidth) {
                CamLog.m85w("Surface width is not matched: expected = " + iWidth + " actual = " + i);
                return false;
            }
            int iHeight = SurfaceViewEvf.this.mSurfaceView.getHolder().getSurfaceFrame().height();
            if (i2 == iHeight) {
                return true;
            }
            CamLog.m85w("Surface height is not matched: expected = " + iHeight + " actual = " + i2);
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setSurfaceFrameRate(Surface surface) {
        Float f;
        DisplayManager displayManager = (DisplayManager) CinemaProApplication.getContext().getSystemService("display");
        if (displayManager == null) {
            CamLog.m77d("Application failed to get displayManager is null.");
            return;
        }
        Display display = displayManager.getDisplay(0);
        if (display == null) {
            CamLog.m77d("Application failed to get displayManager.getDisplay is null.");
            return;
        }
        Display.Mode[] supportedModes = display.getSupportedModes();
        if (supportedModes.length > 0) {
            ArrayList arrayList = new ArrayList();
            for (Display.Mode mode : supportedModes) {
                arrayList.add(Float.valueOf(mode.getRefreshRate()));
            }
            Collections.sort(arrayList);
            Iterator it = arrayList.iterator();
            do {
                if (!it.hasNext()) {
                    f = null;
                    break;
                }
                f = (Float) it.next();
            } while (f.floatValue() <= SURFACE_FRAME_RATE);
            if (f == null) {
                f = (Float) arrayList.get(arrayList.size() - 1);
            }
            surface.setFrameRate(f.floatValue(), 1);
        }
    }

    @Override // com.sonymobile.cameracommon.evf.Evf
    public Surface asSurface() {
        if (CamLog.DEBUG) {
            CamLog.m77d("asSurface()");
        }
        return this.mSurfaceView.getHolder().getSurface();
    }

    @Override // com.sonymobile.cameracommon.evf.Evf
    public void setFixedSurfaceSize(int i, int i2) {
        if (CamLog.DEBUG) {
            CamLog.m77d("setFixedSurfaceSize(w:" + i + ", h:" + i2 + ")");
        }
        this.mSurfaceView.getHolder().setFixedSize(i, i2);
    }

    @Override // com.sonymobile.cameracommon.evf.Evf
    public Size getSurfaceSize() {
        return this.mSurfaceSize;
    }
}
