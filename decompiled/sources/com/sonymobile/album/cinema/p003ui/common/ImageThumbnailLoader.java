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
public class ImageThumbnailLoader extends LazyLoader<Thumbnail> {
    private final int mSize;
    private final Uri mUri;

    public ImageThumbnailLoader(Context context, long j, int i) {
        this(context, ContentUris.withAppendedId(MediaUtils.URI_IMAGES, j), i);
    }

    public ImageThumbnailLoader(Context context, Uri uri, int i) {
        super(context);
        this.mUri = uri;
        this.mSize = i;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.sonymobile.album.cinema.common.app.LazyLoader
    public Thumbnail doInBackground() {
        Bitmap imageThumbnail = ThumbnailUtils.getImageThumbnail(getContext(), this.mUri, this.mSize);
        if (imageThumbnail != null) {
            return new Thumbnail(new BitmapDrawable(getContext().getResources(), imageThumbnail), imageThumbnail.getAllocationByteCount() / 1024, false);
        }
        return new Thumbnail(ContextCompat.getDrawable(getContext(), C0877R.drawable.cine_arch_thumb_corrupted_icn), 1, true);
    }
}
