package com.sonyericsson.album.video.common;

import com.sonyericsson.album.video.C0686R;

/* JADX INFO: loaded from: classes.dex */
public final class MediaCodes {

    public interface GeneralErrors {
        public static final int DEFAULT = 1;
        public static final int ERROR_UNKNOWN = Integer.MIN_VALUE;
        public static final int ILLEGAL_ARGUMENT = -1081;
        public static final int ILLEGAL_STATE = -1083;
        public static final int NONE_ERROR = 0;
        public static final int SECURITY = -1082;
    }

    public interface StageFrightErrors {
        public static final int ALREADY_CONNECTED = -1000;
        public static final int BASE = -1000;
        public static final int BUFFER_TOO_SMALL = -1009;
        public static final int CANNOT_CONNECT = -1003;
        public static final int CONNECTION_LOST = -1005;
        public static final int END_OF_STREAM = -1011;

        /* JADX INFO: renamed from: IO */
        public static final int f110IO = -1004;
        public static final int MALFORMED = -1007;
        public static final int NOT_CONNECTED = -1001;
        public static final int NO_LICENSE = -1013;
        public static final int OUT_OF_RANGE = -1008;
        public static final int UNKNOWN_HOST = -1002;
        public static final int UNSUPPORTED = -1010;
    }

    private MediaCodes() {
    }

    public static int getErrorMessage(int i) {
        return i != -1007 ? C0686R.string.video_playback_error_generic_failure_txt : C0686R.string.video_playback_error_media_invalid_url_txt;
    }
}
