package com.sonymobile.album.cinema.p003ui.common;

import android.graphics.drawable.Drawable;
import android.graphics.drawable.DrawableWrapper;
import com.sonymobile.cinemapro.common.util.project.MemoryCacheManager;

/* JADX INFO: loaded from: classes.dex */
public class Thumbnail extends DrawableWrapper implements MemoryCacheManager.Cacheable {
    public final boolean corrupted;
    private final int size;

    public Thumbnail(Drawable drawable, int i, boolean z) {
        super(drawable);
        this.size = i;
        this.corrupted = z;
    }

    @Override // com.sonymobile.cinemapro.common.util.project.MemoryCacheManager.Cacheable
    public int size() {
        return this.size;
    }
}
