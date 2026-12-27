package com.sonymobile.album.cinema.util;

import android.content.ContentUris;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.media.MediaMetadataRetriever;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import java.io.IOException;
import java.util.concurrent.Semaphore;

/* JADX INFO: loaded from: classes.dex */
public class ThumbnailUtils {
    private static final Semaphore SEMAPHORE_MEDIA_METADATA_RETRIEVER = new Semaphore(5);
    private static final int SEMAPHORE_PERMITS = 5;
    private static final long VIDEO_THUMBNAIL_POSITION_MICROS = 0;

    public static Bitmap getVideoThumbnail(Context context, long j, int i) throws InterruptedException {
        return getVideoThumbnail(context, ContentUris.withAppendedId(MediaUtils.URI_VIDEOS, j), i);
    }

    public static Bitmap getVideoThumbnail(Context context, Uri uri, int i) throws InterruptedException {
        SEMAPHORE_MEDIA_METADATA_RETRIEVER.acquire();
        try {
            return createVideoThumbnail(context, uri, i);
        } finally {
            SEMAPHORE_MEDIA_METADATA_RETRIEVER.release();
        }
    }

    private static Bitmap createVideoThumbnail(Context context, Uri uri, int i) {
        if (!isPermissionGranted(context)) {
            return null;
        }
        MediaMetadataRetriever mediaMetadataRetriever = new MediaMetadataRetriever();
        try {
            try {
                mediaMetadataRetriever.setDataSource(context, uri);
                String strExtractMetadata = mediaMetadataRetriever.extractMetadata(18);
                if (strExtractMetadata == null) {
                    try {
                        mediaMetadataRetriever.release();
                    } catch (IOException unused) {
                    }
                    return null;
                }
                int i2 = Integer.parseInt(strExtractMetadata);
                String strExtractMetadata2 = mediaMetadataRetriever.extractMetadata(19);
                if (strExtractMetadata2 == null) {
                    try {
                        mediaMetadataRetriever.release();
                    } catch (IOException unused2) {
                    }
                    return null;
                }
                int i3 = Integer.parseInt(strExtractMetadata2);
                float fMax = i / Math.max(Math.max(i2, i3), 1);
                if (fMax < 1.0f) {
                    i2 = (int) (i2 * fMax);
                    i3 = (int) (i3 * fMax);
                }
                Bitmap scaledFrameAtTime = mediaMetadataRetriever.getScaledFrameAtTime(0L, 2, i2, i3);
                try {
                    mediaMetadataRetriever.release();
                } catch (IOException unused3) {
                }
                return scaledFrameAtTime;
            } catch (IOException unused4) {
            }
        } catch (Exception unused5) {
            mediaMetadataRetriever.release();
            return null;
        } catch (Throwable th) {
            try {
                mediaMetadataRetriever.release();
            } catch (IOException unused6) {
            }
            throw th;
        }
        return null;
    }

    public static Bitmap getImageThumbnail(Context context, long j, int i) {
        return getImageThumbnail(context, ContentUris.withAppendedId(MediaUtils.URI_IMAGES, j), i);
    }

    public static Bitmap getImageThumbnail(Context context, Uri uri, int i) {
        if (!isPermissionGranted(context)) {
            return null;
        }
        try {
            ParcelFileDescriptor parcelFileDescriptorOpenFileDescriptor = context.getContentResolver().openFileDescriptor(uri, "r");
            if (parcelFileDescriptorOpenFileDescriptor == null) {
                if (parcelFileDescriptorOpenFileDescriptor != null) {
                    parcelFileDescriptorOpenFileDescriptor.close();
                }
                return null;
            }
            try {
                BitmapFactory.Options options = new BitmapFactory.Options();
                options.inJustDecodeBounds = true;
                BitmapFactory.decodeFileDescriptor(parcelFileDescriptorOpenFileDescriptor.getFileDescriptor(), null, options);
                options.inSampleSize = Math.max(Math.max(options.outWidth, options.outHeight), 1) / i;
                options.inJustDecodeBounds = false;
                options.inPreferredConfig = Bitmap.Config.ARGB_8888;
                Bitmap bitmapDecodeFileDescriptor = BitmapFactory.decodeFileDescriptor(parcelFileDescriptorOpenFileDescriptor.getFileDescriptor(), null, options);
                if (bitmapDecodeFileDescriptor == null) {
                    if (parcelFileDescriptorOpenFileDescriptor != null) {
                        parcelFileDescriptorOpenFileDescriptor.close();
                    }
                    return null;
                }
                int width = bitmapDecodeFileDescriptor.getWidth();
                int height = bitmapDecodeFileDescriptor.getHeight();
                float fMax = i / Math.max(Math.max(width, height), 1);
                int orientationInDegree = ExifUtils.getOrientationInDegree(parcelFileDescriptorOpenFileDescriptor.getFileDescriptor());
                if (fMax < 1.0f || orientationInDegree != 0) {
                    bitmapDecodeFileDescriptor = createScaledRotatedBitmap(bitmapDecodeFileDescriptor, (int) (width * fMax), (int) (height * fMax), orientationInDegree, true);
                }
                if (parcelFileDescriptorOpenFileDescriptor != null) {
                    parcelFileDescriptorOpenFileDescriptor.close();
                }
                return bitmapDecodeFileDescriptor;
            } catch (Throwable th) {
                if (parcelFileDescriptorOpenFileDescriptor != null) {
                    try {
                        parcelFileDescriptorOpenFileDescriptor.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
            return null;
        } catch (Exception unused) {
            return null;
        }
    }

    public static Bitmap createScaledRotatedBitmap(Bitmap bitmap, int i, int i2, int i3, boolean z) {
        Matrix matrix = new Matrix();
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        if (width != i || height != i2) {
            matrix.preScale(i / width, i2 / height);
        }
        if (i3 != 0) {
            matrix.postRotate(i3);
        }
        return Bitmap.createBitmap(bitmap, 0, 0, width, height, matrix, z);
    }

    public static BitmapDrawable toBitmapDrawable(Context context, Drawable drawable, int i) {
        float intrinsicHeight = i / drawable.getIntrinsicHeight();
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap((int) (drawable.getIntrinsicWidth() * intrinsicHeight), (int) (drawable.getIntrinsicHeight() * intrinsicHeight), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        drawable.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
        drawable.draw(canvas);
        return new BitmapDrawable(context.getResources(), bitmapCreateBitmap);
    }

    private static boolean isPermissionGranted(Context context) {
        String[] strArr = {"android.permission.READ_MEDIA_IMAGES", "android.permission.READ_MEDIA_VIDEO"};
        for (int i = 0; i < 2; i++) {
            if (context.checkSelfPermission(strArr[i]) != 0) {
                return false;
            }
        }
        return true;
    }
}
