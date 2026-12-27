package com.sonyericsson.album.video.player;

import android.content.Context;
import android.content.res.Resources;
import android.net.Uri;
import android.text.format.DateFormat;
import android.text.format.Formatter;
import com.sonyericsson.album.common.util.DateFormatter;
import com.sonyericsson.album.video.C0686R;
import com.sonyericsson.album.video.metadata.common.VideoMetadata;
import com.sonymobile.cinemapro.common.util.media.ContentRecordSettingsItem;
import com.sonymobile.cinemapro.common.util.media.ContentRecordSettingsItemUtils;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.media.parameter.AudioLevel;
import com.sonymobile.cinemapro.common.util.media.parameter.Focus;
import com.sonymobile.cinemapro.common.util.media.parameter.Fps;
import com.sonymobile.cinemapro.common.util.media.parameter.Look;
import com.sonymobile.cinemapro.common.util.media.parameter.ProjectFps;
import com.sonymobile.cinemapro.common.util.media.parameter.Resolution;
import com.sonymobile.cinemapro.common.util.media.parameter.Stabilizer;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.TreeMap;

/* JADX INFO: loaded from: classes.dex */
public class PlayerDetailsManager {
    private static final int NOT_SET = -1;
    private Context mContext;
    private final DateFormatter mDateFormatter;
    private final Map<Integer, PlayerDetailsItem> mDetails = new TreeMap();

    private interface Key {
        public static final int AUDIO_LEVEL = 16;
        public static final int DATETIME = 1;
        public static final int DURATION = 5;
        public static final int FOCUS = 15;
        public static final int FPS = 8;
        public static final int ISO = 13;
        public static final int LENS = 10;
        public static final int LOOK = 9;
        public static final int PATH = 4;
        public static final int PROJECT_FPS = 7;
        public static final int RESOLUTION = 6;
        public static final int SAVED_TO = 3;
        public static final int SHUTTER_ANGLE = 14;
        public static final int SIZE = 2;
        public static final int STABILIZER = 11;
        public static final int TITLE = 0;
        public static final int WHITE_BALANCE = 12;
    }

    public PlayerDetailsManager(Context context) {
        this.mDateFormatter = new DateFormatter(context);
        this.mContext = context;
    }

    public void destroy() {
        this.mContext = null;
        this.mDetails.clear();
    }

    public List<PlayerDetailsItem> getDetails() {
        ArrayList arrayList = new ArrayList();
        arrayList.addAll(this.mDetails.values());
        return arrayList;
    }

    public void setMetadata(VideoMetadata videoMetadata) {
        Resources resources;
        this.mDetails.clear();
        if (videoMetadata == null || (resources = this.mContext.getResources()) == null) {
            return;
        }
        Uri contentUri = videoMetadata.getContentUri();
        if (contentUri != null) {
            this.mDetails.put(4, new PlayerDetailsItem(resources.getString(C0686R.string.cine_common_dialog_detail_file_path_txt), ContentRecordSettingsItemUtils.generateFilePathDetailDialogValue(this.mContext, contentUri)));
            this.mDetails.put(3, new PlayerDetailsItem(resources.getString(C0686R.string.cine_common_dialog_detail_saved_to_txt), ContentRecordSettingsItemUtils.generateSavedToDetailDialogValue(this.mContext, videoMetadata.getVolumeName())));
            long sizeMediaItem = MediaUtils.getSizeMediaItem(this.mContext, contentUri);
            if (sizeMediaItem > 0) {
                this.mDetails.put(2, new PlayerDetailsItem(resources.getString(C0686R.string.cine_common_dialog_detail_size_txt), Formatter.formatFileSize(this.mContext, sizeMediaItem)));
            }
        }
        long duration = videoMetadata.getDuration();
        if (duration != 0) {
            this.mDetails.put(5, new PlayerDetailsItem(resources.getString(C0686R.string.cine_common_dialog_detail_duration_txt), getDuration(duration)));
        }
        long dateTaken = videoMetadata.getDateTaken();
        this.mDetails.put(1, new PlayerDetailsItem(resources.getString(C0686R.string.cine_common_dialog_detail_date_txt), DateFormat.getLongDateFormat(this.mContext).format(Long.valueOf(dateTaken)) + " " + DateFormat.getTimeFormat(this.mContext).format(Long.valueOf(dateTaken))));
        ContentRecordSettingsItem contentRecordSettingsItem = videoMetadata.getContentRecordSettingsItem();
        if (contentRecordSettingsItem == null) {
            return;
        }
        String resolution = contentRecordSettingsItem.getResolution();
        if (resolution != null) {
            this.mDetails.put(6, new PlayerDetailsItem(resources.getString(C0686R.string.cine_common_dialog_detail_resolution_txt), resources.getString(Resolution.getStringResId(resolution))));
        }
        String projectFps = contentRecordSettingsItem.getProjectFps();
        if (projectFps != null) {
            this.mDetails.put(7, new PlayerDetailsItem(resources.getString(C0686R.string.cine_common_dialog_detail_project_fps_txt), resources.getString(ProjectFps.getStringResId(projectFps))));
        }
        String fps = contentRecordSettingsItem.getFps();
        if (fps != null) {
            this.mDetails.put(8, new PlayerDetailsItem(resources.getString(C0686R.string.cine_common_dialog_detail_fps_txt), ContentRecordSettingsItemUtils.generateFpsDetailDialogValue(this.mContext, fps, projectFps)));
        }
        String look = contentRecordSettingsItem.getLook();
        if (look != null) {
            this.mDetails.put(9, new PlayerDetailsItem(resources.getString(C0686R.string.cine_common_dialog_detail_look_txt), resources.getString(Look.getStringResId(look))));
        }
        String lens = contentRecordSettingsItem.getLens();
        if (lens != null) {
            this.mDetails.put(10, new PlayerDetailsItem(resources.getString(C0686R.string.cine_common_dialog_detail_lens_txt), lens));
        }
        String stabilizer = contentRecordSettingsItem.getStabilizer();
        if (stabilizer != null) {
            this.mDetails.put(11, new PlayerDetailsItem(resources.getString(C0686R.string.cine_common_dialog_detail_stabilizer_txt), resources.getString(Stabilizer.getStringResId(stabilizer))));
        }
        String whiteBalance = contentRecordSettingsItem.getWhiteBalance();
        if (whiteBalance != null) {
            this.mDetails.put(12, new PlayerDetailsItem(resources.getString(C0686R.string.cine_common_dialog_detail_white_balance_txt), ContentRecordSettingsItemUtils.generateWhiteBalanceDetailDialogValue(this.mContext, whiteBalance, contentRecordSettingsItem.getTemperature(), contentRecordSettingsItem.getAb(), contentRecordSettingsItem.getGm()), resources.getString(C0686R.string.cine_common_dialog_detail_white_balance_description_txt), ContentRecordSettingsItemUtils.generateWhiteBalanceDetailDialogDescription(this.mContext, whiteBalance, contentRecordSettingsItem.getTemperature(), contentRecordSettingsItem.getAb(), contentRecordSettingsItem.getGm())));
        }
        int iso = contentRecordSettingsItem.getIso();
        if (iso != 0) {
            this.mDetails.put(13, new PlayerDetailsItem(resources.getString(C0686R.string.cine_common_dialog_detail_iso_txt), String.valueOf(iso)));
        }
        float shutterAngle = contentRecordSettingsItem.getShutterAngle();
        if (shutterAngle != 0.0f) {
            this.mDetails.put(14, new PlayerDetailsItem(resources.getString(C0686R.string.cine_common_dialog_detail_shutter_angle_txt), ContentRecordSettingsItemUtils.generateShutterAngleDetailDialogValue(shutterAngle, Fps.isDropFrame(fps), Fps.getIntValue(fps))));
        }
        String focus = contentRecordSettingsItem.getFocus();
        if (focus != null) {
            this.mDetails.put(15, new PlayerDetailsItem(resources.getString(C0686R.string.cine_common_dialog_detail_focus_txt), resources.getString(Focus.getStringResId(focus))));
        }
        String audioLevel = contentRecordSettingsItem.getAudioLevel();
        if (audioLevel != null) {
            this.mDetails.put(16, new PlayerDetailsItem(resources.getString(C0686R.string.cine_common_dialog_detail_audio_level_txt), resources.getString(AudioLevel.getStringResId(audioLevel))));
        }
    }

    private static String getDuration(long j) {
        StringBuilder sb = new StringBuilder();
        long j2 = (j / 1000) % 60;
        long j3 = (j / 60000) % 60;
        long j4 = (j / 3600000) % 24;
        if (j4 > 0) {
            sb.append(j4);
            sb.append(StorageUtil.COLON_CHAR);
        }
        sb.append(String.format(Locale.US, "%02d", Long.valueOf(j3)));
        sb.append(StorageUtil.COLON_CHAR);
        sb.append(String.format(Locale.US, "%02d", Long.valueOf(j2)));
        return sb.toString();
    }
}
