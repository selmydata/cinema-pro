package com.sonymobile.album.cinema.p003ui;

import android.graphics.Bitmap;

/* JADX INFO: loaded from: classes.dex */
class TopItem {
    private Bitmap mBitmap;
    private int mCount;
    private long mId;
    private String mMimeType;

    TopItem() {
    }

    public int getCount() {
        return this.mCount;
    }

    public void setCount(int i) {
        this.mCount = i;
    }

    public long getId() {
        return this.mId;
    }

    public void setId(long j) {
        this.mId = j;
    }

    public String getMimeType() {
        return this.mMimeType;
    }

    public void setMimeType(String str) {
        this.mMimeType = str;
    }

    public Bitmap getBitmap() {
        return this.mBitmap;
    }

    public void setBitmap(Bitmap bitmap) {
        this.mBitmap = bitmap;
    }
}
