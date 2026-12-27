package com.sonymobile.cinemapro.setting;

import com.sonyericsson.album.video.common.Constants;
import com.sonyericsson.mediaextra.provider.MediaExtraStore;
import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.configuration.parameters.CapturingMode;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.setting.parameters.AudioLevel;
import com.sonymobile.cinemapro.setting.parameters.CameraKey;
import com.sonymobile.cinemapro.setting.parameters.Disp;
import com.sonymobile.cinemapro.setting.parameters.FocusSpeed;
import com.sonymobile.cinemapro.setting.parameters.FrameLine;
import com.sonymobile.cinemapro.setting.parameters.GridLine;
import com.sonymobile.cinemapro.setting.parameters.Mic;
import com.sonymobile.cinemapro.setting.parameters.RecordButtonPosition;
import com.sonymobile.cinemapro.setting.parameters.RemainingMemoryFormat;
import com.sonymobile.cinemapro.setting.parameters.VolumeKey;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class CinemaSettingKeys {
    static final List<Key> ALL_KEYS;
    static final int CURRENT_VERSION = 1;
    private static final AudioLevel DEFAULT_AUDIO_LEVEL;
    private static final CameraKey DEFAULT_CAMERA_KEY;
    private static final Disp DEFAULT_DISP;
    private static final FrameLine DEFAULT_FLAME_LINE;
    private static final boolean DEFAULT_FOCUS_LABEL_ENABLED = true;
    private static final int DEFAULT_FOCUS_LABEL_POSITION_1ST = 250;
    private static final int DEFAULT_FOCUS_LABEL_POSITION_2ND = 750;
    private static final GridLine DEFAULT_GRID_LINE;
    private static final Mic DEFAULT_MIC;
    private static final FocusSpeed DEFAULT_PULL_FOCUS_SPEED;
    private static final RecordButtonPosition DEFAULT_RECORD_BUTTON_POSITION;
    private static final RemainingMemoryFormat DEFAULT_REMAINING_MEMORY_FORMAT;
    private static final float DEFAULT_SPIRIT_LEVEL_CALIBRATION = 0.0f;
    private static final StorageType DEFAULT_STORAGE_TYPE;
    private static final VolumeKey DEFAULT_VOLUME_KEY;
    public static final Key<Boolean> KEY_ACCEPT_CTA_PRIVACY_POLICY;
    public static final Key<AudioLevel> KEY_AUDIO_LEVEL;
    public static final Key<CameraKey> KEY_CAMERA_KEY;
    public static final Key<Disp> KEY_DISP;
    public static final Key<Boolean> KEY_DO_NOT_SHOW_AGAIN_HDR_HIGH_QUALITY;
    public static final Key<Boolean> KEY_DO_NOT_SHOW_AGAIN_HIGH_TEMP_WARNING;
    public static final Key<Boolean> KEY_DO_NOT_SHOW_AGAIN_SLOW_VIDEO_RESTRICTION;
    public static final Key<Boolean> KEY_FOCUS_LABEL_ENABLED;
    public static final Key<Integer> KEY_FOCUS_LABEL_POSITION_1ST;
    public static final Key<Integer> KEY_FOCUS_LABEL_POSITION_2ND;
    public static final Key<FrameLine> KEY_FRAME_LINE;
    public static final Key<GridLine> KEY_GRID_LINE;
    public static final Key<CapturingMode> KEY_LAST_CAPTURING_MODE;
    public static final Key<String> KEY_LAST_PROJECT_NAME;
    public static final Key<Boolean> KEY_LAST_PROJECT_STARTED;
    public static final Key<StorageType> KEY_LAST_STORAGE_TYPE;
    public static final Key<Mic> KEY_MIC;
    public static final Key<FocusSpeed> KEY_PULL_FOCUS_SPEED;
    public static final Key<RecordButtonPosition> KEY_RECORD_BUTTON_POSITION;
    public static final Key<RemainingMemoryFormat> KEY_REMAINING_MEMORY_FORMAT;
    public static final Key<Boolean> KEY_REQUEST_CTA_PERMISSION;
    public static final Key<Boolean> KEY_REQUEST_TUTORIAL;
    public static final Key<Float> KEY_SPIRIT_LEVEL_USER_CALIBRATION_OFFSET;
    static final Key<Integer> KEY_VERSION;
    public static final Key<VolumeKey> KEY_VOLUME_KEY;
    private static final HashMap<Key, Object> sDefaultValuesMap;

    static {
        Key<Boolean> key = new Key<>("focus_label_enabled");
        KEY_FOCUS_LABEL_ENABLED = key;
        Key<Integer> key2 = new Key<>("focus_label_position");
        KEY_FOCUS_LABEL_POSITION_1ST = key2;
        Key<Integer> key3 = new Key<>("focus_label_position_2nd");
        KEY_FOCUS_LABEL_POSITION_2ND = key3;
        Key<String> key4 = new Key<>("last_project_name");
        KEY_LAST_PROJECT_NAME = key4;
        Key<StorageType> key5 = new Key<>("last_storage_type");
        KEY_LAST_STORAGE_TYPE = key5;
        Key<Boolean> key6 = new Key<>("last_project_started");
        KEY_LAST_PROJECT_STARTED = key6;
        Key<CapturingMode> key7 = new Key<>("last_capturing_mode");
        KEY_LAST_CAPTURING_MODE = key7;
        Key<Boolean> key8 = new Key<>("request_tutorial");
        KEY_REQUEST_TUTORIAL = key8;
        Key<Boolean> key9 = new Key<>("request_cta_permission");
        KEY_REQUEST_CTA_PERMISSION = key9;
        Key<Boolean> key10 = new Key<>(Constants.Intent.KEY_EXTRA_ACCEPT_CTA_PRIVACY_POLICY);
        KEY_ACCEPT_CTA_PRIVACY_POLICY = key10;
        Key<FrameLine> key11 = new Key<>("frame_line");
        KEY_FRAME_LINE = key11;
        Key<GridLine> key12 = new Key<>("grid_line");
        KEY_GRID_LINE = key12;
        Key<Float> key13 = new Key<>("spirit_level_calibration");
        KEY_SPIRIT_LEVEL_USER_CALIBRATION_OFFSET = key13;
        Key<RecordButtonPosition> key14 = new Key<>("record_button_position");
        KEY_RECORD_BUTTON_POSITION = key14;
        Key<AudioLevel> key15 = new Key<>(ProjectDataStore.ContentMetadata.AUDIO_LEVEL);
        KEY_AUDIO_LEVEL = key15;
        Key<Disp> key16 = new Key<>("disp");
        KEY_DISP = key16;
        Key<FocusSpeed> key17 = new Key<>("pull_focus_speed");
        KEY_PULL_FOCUS_SPEED = key17;
        Key<Boolean> key18 = new Key<>("do_not_show_audio_restrict_slow_video");
        KEY_DO_NOT_SHOW_AGAIN_SLOW_VIDEO_RESTRICTION = key18;
        Key<Mic> key19 = new Key<>("mic");
        KEY_MIC = key19;
        Key<Boolean> key20 = new Key<>("do_not_show_high_temp_warning");
        KEY_DO_NOT_SHOW_AGAIN_HIGH_TEMP_WARNING = key20;
        Key<CameraKey> key21 = new Key<>("camera_key");
        KEY_CAMERA_KEY = key21;
        Key<VolumeKey> key22 = new Key<>("volume_key");
        KEY_VOLUME_KEY = key22;
        Key<RemainingMemoryFormat> key23 = new Key<>("remaining_memory_format");
        KEY_REMAINING_MEMORY_FORMAT = key23;
        Key<Boolean> key24 = new Key<>("do_not_show_hdr_high_quality");
        KEY_DO_NOT_SHOW_AGAIN_HDR_HIGH_QUALITY = key24;
        Key<Integer> key25 = new Key<>(MediaExtraStore.SmfmfInfoColumns.VERSION);
        KEY_VERSION = key25;
        ArrayList arrayList = new ArrayList();
        ALL_KEYS = arrayList;
        arrayList.add(key25);
        arrayList.add(key);
        arrayList.add(key2);
        arrayList.add(key3);
        arrayList.add(key4);
        arrayList.add(key6);
        arrayList.add(key7);
        arrayList.add(key8);
        arrayList.add(key11);
        arrayList.add(key12);
        arrayList.add(key13);
        arrayList.add(key14);
        arrayList.add(key15);
        arrayList.add(key16);
        arrayList.add(key17);
        arrayList.add(key18);
        arrayList.add(key19);
        arrayList.add(key20);
        arrayList.add(key21);
        arrayList.add(key22);
        arrayList.add(key9);
        arrayList.add(key23);
        arrayList.add(key10);
        arrayList.add(key24);
        StorageType storageType = StorageType.INTERNAL;
        DEFAULT_STORAGE_TYPE = storageType;
        FrameLine frameLine = FrameLine._16_9;
        DEFAULT_FLAME_LINE = frameLine;
        GridLine gridLine = GridLine.OFF;
        DEFAULT_GRID_LINE = gridLine;
        RecordButtonPosition recordButtonPosition = RecordButtonPosition.LOWER;
        DEFAULT_RECORD_BUTTON_POSITION = recordButtonPosition;
        AudioLevel audioLevel = AudioLevel.LEVEL_5;
        DEFAULT_AUDIO_LEVEL = audioLevel;
        Disp disp = Disp.ON;
        DEFAULT_DISP = disp;
        FocusSpeed focusSpeed = FocusSpeed._1000;
        DEFAULT_PULL_FOCUS_SPEED = focusSpeed;
        Mic mic = Mic.LR;
        DEFAULT_MIC = mic;
        CameraKey cameraKey = CameraKey.RECORDING;
        DEFAULT_CAMERA_KEY = cameraKey;
        VolumeKey volumeKey = VolumeKey.OFF;
        DEFAULT_VOLUME_KEY = volumeKey;
        RemainingMemoryFormat remainingMemoryFormat = RemainingMemoryFormat.TIME;
        DEFAULT_REMAINING_MEMORY_FORMAT = remainingMemoryFormat;
        HashMap<Key, Object> map = new HashMap<>();
        sDefaultValuesMap = map;
        map.put(key5, storageType);
        map.put(key, true);
        map.put(key2, 250);
        map.put(key3, Integer.valueOf(DEFAULT_FOCUS_LABEL_POSITION_2ND));
        map.put(key7, Lens.getDefaultValue().getCapturingMode());
        map.put(key11, frameLine);
        map.put(key12, gridLine);
        map.put(key13, Float.valueOf(0.0f));
        map.put(key14, recordButtonPosition);
        map.put(key15, audioLevel);
        map.put(key16, disp);
        map.put(key17, focusSpeed);
        map.put(key19, mic);
        map.put(key21, cameraKey);
        map.put(key22, volumeKey);
        map.put(key23, remainingMemoryFormat);
    }

    public static final class Key<T> {
        private final String mName;

        private Key(String str) {
            this.mName = str;
        }

        public T getDefault() {
            return (T) CinemaSettingKeys.sDefaultValuesMap.get(this);
        }

        String getName() {
            return this.mName;
        }
    }
}
