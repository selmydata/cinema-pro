package com.sonyericsson.album.video.player.controller;

import android.view.Surface;
import android.view.SurfaceHolder;
import com.sonyericsson.album.video.player.engine.IMediaPlayerEngine;

/* JADX INFO: loaded from: classes.dex */
public class SetDisplaySafeCaller implements SurfaceHolder.Callback {
    private boolean mIsSurfaceValid;
    private final SurfaceHolder mSurfaceHolder;

    @Override // android.view.SurfaceHolder.Callback
    public void surfaceChanged(SurfaceHolder surfaceHolder, int i, int i2, int i3) {
    }

    @Override // android.view.SurfaceHolder.Callback
    public void surfaceCreated(SurfaceHolder surfaceHolder) {
    }

    public SetDisplaySafeCaller(SurfaceHolder surfaceHolder) {
        this.mSurfaceHolder = surfaceHolder;
        if (surfaceHolder != null) {
            surfaceHolder.addCallback(this);
            Surface surface = surfaceHolder.getSurface();
            if (surface != null) {
                this.mIsSurfaceValid = surface.isValid();
            }
        }
    }

    public synchronized void setDisplay(IMediaPlayerEngine iMediaPlayerEngine) {
        if (iMediaPlayerEngine == null) {
            return;
        }
        if (this.mIsSurfaceValid) {
            iMediaPlayerEngine.setDisplay(this.mSurfaceHolder);
        } else {
            iMediaPlayerEngine.setDisplay(null);
        }
    }

    public synchronized void setFrameRate(float f, int i) {
        Surface surface;
        if (this.mIsSurfaceValid && (surface = this.mSurfaceHolder.getSurface()) != null) {
            surface.setFrameRate(f, i);
        }
    }

    @Override // android.view.SurfaceHolder.Callback
    public synchronized void surfaceDestroyed(SurfaceHolder surfaceHolder) {
        this.mIsSurfaceValid = false;
    }

    public synchronized boolean isSurfaceValid() {
        return this.mIsSurfaceValid;
    }
}
