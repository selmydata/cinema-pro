package com.sonyericsson.album.video.player.subtitle;

import android.graphics.Bitmap;
import com.sonyericsson.album.video.player.subtitle.model.TimedTextRoot;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class TimedTextData {
    private final List<Bitmap> mBitmaps;
    private final TimedTextRoot mTtl;

    public TimedTextData(TimedTextRoot timedTextRoot, List<Bitmap> list) {
        this.mTtl = timedTextRoot;
        this.mBitmaps = list;
    }

    public TimedTextRoot getTimedTextRoot() {
        return this.mTtl;
    }

    public int getNumOfBitmaps() {
        List<Bitmap> list = this.mBitmaps;
        if (list == null) {
            return 0;
        }
        return list.size();
    }

    public Bitmap getBitmap(int i) {
        return this.mBitmaps.get(i);
    }
}
