package com.sonymobile.album.cinema.p003ui.common;

import android.content.ContentUris;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.net.Uri;
import androidx.core.content.ContextCompat;
import com.sonymobile.album.cinema.C0877R;
import com.sonymobile.album.cinema.common.app.LazyLoader;
import com.sonymobile.album.cinema.util.ThumbnailUtils;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;

/* JADX INFO: loaded from: classes.dex */
public class VideoThumbnailLoader extends LazyLoader<Thumbnail> {
    private final int mSize;
    private final Uri mUri;

    public VideoThumbnailLoader(Context context, long j, int i) {
        this(context, ContentUris.withAppendedId(MediaUtils.URI_VIDEOS, j), i);
    }

    public VideoThumbnailLoader(Context context, Uri uri, int i) {
        super(context);
        this.mUri = uri;
        this.mSize = i;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.sonymobile.album.cinema.common.app.LazyLoader
    public Thumbnail doInBackground() {
        Bitmap videoThumbnail;
        try {
            videoThumbnail = ThumbnailUtils.getVideoThumbnail(getContext(), this.mUri, this.mSize);
        } catch (InterruptedException unused) {
            videoThumbnail = null;
        }
        if (videoThumbnail != null) {
            return new Thumbnail(new BitmapDrawable(getContext().getResources(), videoThumbnail), videoThumbnail.getAllocationByteCount() / 1024, false);
        }
        return new Thumbnail(ContextCompat.getDrawable(getContext(), C0877R.drawable.cine_arch_thumb_corrupted_icn), 1, true);
    }
}
