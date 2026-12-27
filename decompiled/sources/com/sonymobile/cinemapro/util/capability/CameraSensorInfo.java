package com.sonymobile.cinemapro.util.capability;

import android.text.TextUtils;
import com.sonyericsson.album.video.player.controller.MediaPlayerHandler;
import com.sonymobile.cinemapro.C1007R;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: CameraSensorInfo.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0002\bÆ\u0002\u0018\u00002\u00020\u0001:\u0001\fB\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0018\u0010\b\u001a\n\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u00062\u0006\u0010\t\u001a\u00020\u0005H\u0007J\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\t\u001a\u00020\u0005H\u0007R \u0010\u0003\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00070\u00060\u0004X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\r"}, m89d2 = {"Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo;", "", "()V", "INFO_MAP", "", "", "", "Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;", "getInfo", "sensorName", "isSensorNameSupported", "", "Info", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class CameraSensorInfo {
    private static final Map<String, List<Info>> INFO_MAP;
    public static final CameraSensorInfo INSTANCE = new CameraSensorInfo();

    private CameraSensorInfo() {
    }

    static {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        INFO_MAP = linkedHashMap;
        Float fValueOf = Float.valueOf(1.7f);
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_CRESTO_PHYSICAL1, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_24mm_txt, C1007R.string.cinema_rec_2nd_value_lens_24mm_f1_7txt, CollectionsKt.listOf(fValueOf), 24, 24, 2)));
        Float fValueOf2 = Float.valueOf(2.4f);
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_CRESTO_PHYSICAL2, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_60mm_txt, C1007R.string.cinema_rec_2nd_value_lens_60mm_txt, CollectionsKt.listOf(fValueOf2), 60, 60, 3)));
        Float fValueOf3 = Float.valueOf(2.2f);
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_CRESTO_PHYSICAL3, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_16mm_txt, C1007R.string.cinema_rec_2nd_value_lens_16mm_f2_2txt, CollectionsKt.listOf(fValueOf3), 16, 16, 1)));
        Float fValueOf4 = Float.valueOf(1.9f);
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_MAUNAKEA_PHYSICAL1, CollectionsKt.listOf((Object[]) new Info[]{new Info(C1007R.string.cinema_rec_1st_value_lens_24mm_txt, C1007R.string.cinema_rec_2nd_value_lens_24mm_f1_9txt, CollectionsKt.listOf(fValueOf4), 24, 24, 2), new Info(C1007R.string.cinema_rec_1st_value_lens_48mm_txt, C1007R.string.cinema_rec_2nd_value_lens_48mm_f1_9txt, CollectionsKt.listOf(fValueOf4), 48, 48, 2)}));
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_MAUNAKEA_PHYSICAL2, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_16mm_txt, C1007R.string.cinema_rec_2nd_value_lens_16mm_f2_2txt, CollectionsKt.listOf(fValueOf3), 16, 16, 1)));
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_CASTORE_PHYSICAL2, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_16mm_txt, C1007R.string.cinema_rec_2nd_value_lens_16mm_f2_2txt, CollectionsKt.listOf(fValueOf3), 16, 16, 1)));
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_CASTORE_PHYSICAL1, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_24mm_txt, C1007R.string.cinema_rec_2nd_value_lens_24mm_f1_7txt, CollectionsKt.listOf(fValueOf), 24, 24, 2)));
        Float fValueOf5 = Float.valueOf(2.3f);
        Float fValueOf6 = Float.valueOf(2.8f);
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_CAMINO_PHYSICAL, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_85_125mm_txt, C1007R.string.cinema_rec_2nd_value_lens_85_125mm_txt, CollectionsKt.listOf((Object[]) new Float[]{fValueOf5, fValueOf6}), 85, MediaPlayerHandler.MSG_ON_MEDIA_PLAYBACK_CONTROL_ACTION, 3)));
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_VOYAGER_PHYSICAL, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_24mm_txt, C1007R.string.cinema_rec_2nd_value_lens_24mm_f2_0txt, CollectionsKt.listOf((Object[]) new Float[]{Float.valueOf(2.0f), Float.valueOf(4.0f)}), 24, 24, 2)));
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_BERNER_PHYSICAL, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_50mm_txt, C1007R.string.cinema_rec_2nd_value_lens_50mm_txt, CollectionsKt.listOf(fValueOf2), 50, 50, 3)));
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_NIEDER_PHYSICAL, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_16mm_txt, C1007R.string.cinema_rec_2nd_value_lens_16mm_f2_2txt, CollectionsKt.listOf(fValueOf3), 16, 16, 1)));
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_HOHGANT_PHYSICAL1, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_24mm_txt, C1007R.string.cinema_rec_2nd_value_lens_24mm_f1_7txt, CollectionsKt.listOf(fValueOf), 24, 24, 2)));
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_HOHGANT_PHYSICAL2, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_16mm_txt, C1007R.string.cinema_rec_2nd_value_lens_16mm_f2_2txt, CollectionsKt.listOf(fValueOf3), 16, 16, 1)));
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_LOHNER_PHYSICAL, CollectionsKt.listOf((Object[]) new Info[]{new Info(C1007R.string.cinema_rec_1st_value_lens_70mm_txt, C1007R.string.cinema_rec_2nd_value_lens_70mm_f2_3txt, CollectionsKt.listOf(fValueOf5), 70, 70, 3), new Info(C1007R.string.cinema_rec_1st_value_lens_105mm_txt, C1007R.string.cinema_rec_2nd_value_lens_105mm_txt, CollectionsKt.listOf(fValueOf6), 105, 105, 3)}));
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_EIGER_PHYSICAL1, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_24mm_txt, C1007R.string.cinema_rec_2nd_value_lens_24mm_f1_7txt, CollectionsKt.listOf(fValueOf), 24, 24, 2)));
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_EIGER_PHYSICAL2, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_70mm_txt, C1007R.string.cinema_rec_2nd_value_lens_70mm_f2_4txt, CollectionsKt.listOf(fValueOf2), 70, 70, 3)));
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_EIGER_PHYSICAL3, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_16mm_txt, C1007R.string.cinema_rec_2nd_value_lens_16mm_f2_2txt, CollectionsKt.listOf(fValueOf3), 16, 16, 1)));
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_CERVIN_PHYSICAL1, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_24mm_txt, C1007R.string.cinema_rec_2nd_value_lens_24mm_f1_7txt, CollectionsKt.listOf(fValueOf), 24, 24, 2)));
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_CERVIN_PHYSICAL2, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_70mm_txt, C1007R.string.cinema_rec_2nd_value_lens_70mm_f2_4txt, CollectionsKt.listOf(fValueOf2), 70, 70, 3)));
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_CERVIN_PHYSICAL3, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_16mm_txt, C1007R.string.cinema_rec_2nd_value_lens_16mm_f2_2txt, CollectionsKt.listOf(fValueOf3), 16, 16, 1)));
        Float fValueOf7 = Float.valueOf(1.6f);
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_VULTURE, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_26mm_txt, C1007R.string.cinema_rec_2nd_value_lens_26mm_txt, CollectionsKt.listOf(fValueOf7), 26, 26, 2)));
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_VULTURE_PHYSICAL1, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_26mm_txt, C1007R.string.cinema_rec_2nd_value_lens_26mm_txt, CollectionsKt.listOf(fValueOf7), 26, 26, 2)));
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_VULTURE_PHYSICAL2, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_52mm_txt, C1007R.string.cinema_rec_2nd_value_lens_52mm_txt, CollectionsKt.listOf(fValueOf2), 52, 52, 3)));
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_MILVUS_PHYSICAL1, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_26mm_txt, C1007R.string.cinema_rec_2nd_value_lens_26mm_txt, CollectionsKt.listOf(fValueOf7), 26, 26, 2)));
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_MILVUS_PHYSICAL2, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_52mm_txt, C1007R.string.cinema_rec_2nd_value_lens_52mm_txt, CollectionsKt.listOf(fValueOf2), 52, 52, 3)));
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_GOBY, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_16mm_txt, C1007R.string.cinema_rec_2nd_value_lens_16mm_f2_4txt, CollectionsKt.listOf(fValueOf2), 16, 16, 1)));
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME_MILVUS, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_26mm_txt, C1007R.string.cinema_rec_2nd_value_lens_26mm_txt, CollectionsKt.listOf(fValueOf7), 26, 26, 2)));
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME1_BLAKISTON, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_16mm_txt, C1007R.string.cinema_rec_2nd_value_lens_16mm_f2_4txt, CollectionsKt.listOf(fValueOf2), 16, 16, 1)));
        linkedHashMap.put(CameraStaticParameters.SENSOR_NAME2_BLAKISTON, CollectionsKt.listOf(new Info(C1007R.string.cinema_rec_1st_value_lens_16mm_txt, C1007R.string.cinema_rec_2nd_value_lens_16mm_f2_4txt, CollectionsKt.listOf(fValueOf2), 16, 16, 1)));
    }

    @JvmStatic
    public static final List<Info> getInfo(String sensorName) {
        Intrinsics.checkNotNullParameter(sensorName, "sensorName");
        return INFO_MAP.get(sensorName);
    }

    @JvmStatic
    public static final boolean isSensorNameSupported(String sensorName) {
        Intrinsics.checkNotNullParameter(sensorName, "sensorName");
        if (TextUtils.isEmpty(sensorName)) {
            return false;
        }
        return INFO_MAP.containsKey(sensorName);
    }

    /* JADX INFO: compiled from: CameraSensorInfo.kt */
    @Metadata(m88d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0010\u0007\n\u0002\b\r\u0018\u00002\u00020\u0001B;\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006\u0012\u0006\u0010\b\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\u0003\u0012\u0006\u0010\n\u001a\u00020\u0003¢\u0006\u0002\u0010\u000bR\u0017\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000fR\u0011\u0010\t\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u000fR\u0011\u0010\b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u000fR\u0011\u0010\n\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u000f¨\u0006\u0014"}, m89d2 = {"Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;", "", "focalLengthResId", "", "lensResId", "apertures", "", "", "minFocalLength", "maxFocalLength", "priorityNum", "(IILjava/util/List;III)V", "getApertures", "()Ljava/util/List;", "getFocalLengthResId", "()I", "getLensResId", "getMaxFocalLength", "getMinFocalLength", "getPriorityNum", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public static final class Info {
        private final List<Float> apertures;
        private final int focalLengthResId;
        private final int lensResId;
        private final int maxFocalLength;
        private final int minFocalLength;
        private final int priorityNum;

        public Info(int i, int i2, List<Float> apertures, int i3, int i4, int i5) {
            Intrinsics.checkNotNullParameter(apertures, "apertures");
            this.focalLengthResId = i;
            this.lensResId = i2;
            this.apertures = apertures;
            this.minFocalLength = i3;
            this.maxFocalLength = i4;
            this.priorityNum = i5;
        }

        public final int getFocalLengthResId() {
            return this.focalLengthResId;
        }

        public final int getLensResId() {
            return this.lensResId;
        }

        public final List<Float> getApertures() {
            return this.apertures;
        }

        public final int getMinFocalLength() {
            return this.minFocalLength;
        }

        public final int getMaxFocalLength() {
            return this.maxFocalLength;
        }

        public final int getPriorityNum() {
            return this.priorityNum;
        }
    }
}
