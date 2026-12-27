package com.sonyericsson.album.video.player;

import android.content.Context;
import android.text.TextUtils;
import com.sonyericsson.album.video.C0686R;
import com.sonyericsson.album.video.common.DateFormatter;
import com.sonyericsson.album.video.common.Utils;
import com.sonyericsson.album.video.metadata.common.VideoMetadata;
import com.sonymobile.cinemapro.common.util.Constants;
import java.util.Date;

/* JADX INFO: loaded from: classes.dex */
class PlayerControllerTitleInfo {
    private final Context mContext;

    public PlayerControllerTitleInfo(Context context) {
        if (context == null) {
            throw new IllegalArgumentException("context must not be null");
        }
        this.mContext = context;
    }

    public String getTitle(VideoMetadata videoMetadata, IntentExtraMetadata intentExtraMetadata) {
        String title = intentExtraMetadata != null ? intentExtraMetadata.getTitle() : null;
        if (videoMetadata == null) {
            return title;
        }
        if (TextUtils.isEmpty(title)) {
            title = videoMetadata.getTitle();
        }
        if (!videoMetadata.isCameraContent()) {
            return title;
        }
        String cinemaClipNum = getCinemaClipNum(videoMetadata);
        if (cinemaClipNum != null) {
            return this.mContext.getString(C0686R.string.mv_clip_no_txt, cinemaClipNum);
        }
        long dateTaken = videoMetadata.getDateTaken();
        return dateTaken > 0 ? DateFormatter.formatDateAndTime(this.mContext, new Date(dateTaken)) : title;
    }

    private String getCinemaClipNum(VideoMetadata videoMetadata) {
        if (!Utils.isCinemaClip(videoMetadata)) {
            return null;
        }
        String[] strArrSplit = videoMetadata.getTitle().split(Constants.CINEMA_FILENAME_SEPARATOR);
        if (strArrSplit.length > 3) {
            return strArrSplit[3];
        }
        return null;
    }
}
