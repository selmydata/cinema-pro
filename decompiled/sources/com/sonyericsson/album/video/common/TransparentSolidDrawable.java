package com.sonyericsson.album.video.common;

import android.graphics.Canvas;
import android.graphics.drawable.ColorDrawable;

/* JADX INFO: loaded from: classes.dex */
public class TransparentSolidDrawable extends ColorDrawable {
    @Override // android.graphics.drawable.ColorDrawable, android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
    }

    public TransparentSolidDrawable() {
        setTransparent();
    }

    public void setTransparent() {
        setColor(0);
    }

    public void setSolid() {
        setColor(-1);
    }
}
