package com.sonyericsson.album.video.common;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import com.sonyericsson.album.video.metadata.common.VideoMetadata;

/* JADX INFO: loaded from: classes.dex */
public final class Utils {
    public static final String VIDEO_PACKAGE_NAME = "com.sonyericsson.album.video";

    private Utils() {
    }

    public static String formatDuration(int i, boolean z) {
        if (i <= 0) {
            i = 0;
        }
        int i2 = i < 360000 ? i : 0;
        int i3 = i2 / Constants.ONE_HOUR_IN_SEC;
        int i4 = (i2 / 60) % 60;
        int i5 = i2 % 60;
        if (z && i3 == 0) {
            return String.format("%02d:%02d", Integer.valueOf(i4), Integer.valueOf(i5));
        }
        return String.format("%02d:%02d:%02d", Integer.valueOf(i3), Integer.valueOf(i4), Integer.valueOf(i5));
    }

    public static boolean isLessThanOneHour(long j) {
        return ((int) ((j / 3600) / 1000)) <= 0;
    }

    public static String getDurationAsMinutes(long j) {
        return getLocalizedNumber((int) (j >= 0 ? j / 60000 : 0L));
    }

    public static String getDurationAsSeconds(long j) {
        return getLocalizedNumber((int) (j >= 0 ? j / 1000 : 0L));
    }

    public static String getLocalizedNumber(int i) {
        return String.format("%d", Integer.valueOf(i));
    }

    public static void enableSoundEnhancement(Context context, int i, boolean z) {
        Intent intent = new Intent();
        if (z) {
            intent.setAction("android.media.action.OPEN_AUDIO_EFFECT_CONTROL_SESSION");
        } else {
            intent.setAction("android.media.action.CLOSE_AUDIO_EFFECT_CONTROL_SESSION");
        }
        intent.putExtra("android.media.extra.PACKAGE_NAME", context.getPackageName());
        intent.putExtra("android.media.extra.CONTENT_TYPE", 1);
        intent.putExtra("android.media.extra.AUDIO_SESSION", i);
        context.sendBroadcast(intent);
    }

    public static boolean isScreenCaptureAllowed(Context context, Uri uri) {
        if (context == null || uri == null) {
            throw new IllegalArgumentException("Context, Uri should not be null.");
        }
        if (DrmChecker.isDrmContent(context, uri)) {
            return false;
        }
        uri.getPath();
        return true;
    }

    public static boolean isCinemaClip(VideoMetadata videoMetadata) {
        String title;
        return (videoMetadata == null || videoMetadata.getContentUri() == null || videoMetadata.getRelativePath() == null || !videoMetadata.getRelativePath().contains(com.sonymobile.cinemapro.common.util.Constants.CINEMA_PROJECT_DCIM_PATH) || (title = videoMetadata.getTitle()) == null || !title.startsWith(com.sonymobile.cinemapro.common.util.Constants.CLIP_FILE_PREFIX)) ? false : true;
    }
}
