package com.sonymobile.cinemapro.p005mr.fragment;

import android.content.Context;
import com.sonyericsson.album.video.common.Constants;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.CaptureFps;
import com.sonymobile.cinemapro.configuration.parameters.CapturingMode;
import com.sonymobile.cinemapro.configuration.parameters.ExtensionData;
import com.sonymobile.cinemapro.configuration.parameters.Fps;
import com.sonymobile.cinemapro.configuration.parameters.Histogram;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.configuration.parameters.MeteredManual;
import com.sonymobile.cinemapro.configuration.parameters.MfHdrMode;
import com.sonymobile.cinemapro.configuration.parameters.Peaking;
import com.sonymobile.cinemapro.configuration.parameters.PeakingColor;
import com.sonymobile.cinemapro.configuration.parameters.ShutterSpeed;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingResource;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValueHolder;
import com.sonymobile.cinemapro.configuration.parameters.VideoHdr;
import com.sonymobile.cinemapro.configuration.parameters.VideoSize;
import com.sonymobile.cinemapro.configuration.parameters.VideoStabilizer;
import com.sonymobile.cinemapro.configuration.parameters.WbExtensionData;
import com.sonymobile.cinemapro.configuration.parameters.WbMode;
import com.sonymobile.cinemapro.configuration.parameters.WhiteBalance;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.p005mr.setting.CinemaMrPreferences;
import com.sonymobile.cinemapro.p005mr.setting.MrManager;
import com.sonymobile.cinemapro.p005mr.setting.MrSettings;
import com.sonymobile.cinemapro.p005mr.setting.SlotItem;
import com.sonymobile.cinemapro.setting.parameters.AudioLevel;
import com.sonymobile.cinemapro.setting.parameters.CameraKey;
import com.sonymobile.cinemapro.setting.parameters.CinemaSettingResource;
import com.sonymobile.cinemapro.setting.parameters.FocusSpeed;
import com.sonymobile.cinemapro.setting.parameters.FrameLine;
import com.sonymobile.cinemapro.setting.parameters.GridLine;
import com.sonymobile.cinemapro.setting.parameters.Mic;
import com.sonymobile.cinemapro.setting.parameters.RecordButtonPosition;
import com.sonymobile.cinemapro.setting.parameters.RemainingMemoryFormat;
import com.sonymobile.cinemapro.setting.parameters.VolumeKey;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.time.LocalDateTime;
import java.time.ZoneOffset;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Regex;

/* JADX INFO: compiled from: MrSettingItemBuilder.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\u0018\u0000 \u00032\u00020\u0001:\u0001\u0003B\u0005¢\u0006\u0002\u0010\u0002¨\u0006\u0004"}, m89d2 = {"Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder;", "", "()V", "Companion", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class MrSettingItemBuilder {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static final String TIME_FORMAT = "yyyy-MM-dd-HH:mm:ss";

    @JvmStatic
    public static final List<MemoryRecallSettingItem> createMRLeftPreviewItems(Context context, MrSettings mrSettings) {
        return INSTANCE.createMRLeftPreviewItems(context, mrSettings);
    }

    @JvmStatic
    public static final List<MemoryRecallSettingItem> createMRMenuItems(Context context, MrSettings mrSettings) {
        return INSTANCE.createMRMenuItems(context, mrSettings);
    }

    @JvmStatic
    public static final List<MemoryRecallSettingItem> createMRRightPreviewItems(Context context, MrSettings mrSettings) {
        return INSTANCE.createMRRightPreviewItems(context, mrSettings);
    }

    @JvmStatic
    public static final MemoryRecallSettingItem createMRTemperatureItem(Context context, MrSettings mrSettings) {
        return INSTANCE.createMRTemperatureItem(context, mrSettings);
    }

    @JvmStatic
    public static final MemoryRecallSettingItem createMRWhiteBalanceItem(Context context, MrSettings mrSettings, boolean z) {
        return INSTANCE.createMRWhiteBalanceItem(context, mrSettings, z);
    }

    @JvmStatic
    public static final List<MemoryRecallSlotItem> createMrSlotItems(Context context, MrManager mrManager) {
        return INSTANCE.createMrSlotItems(context, mrManager);
    }

    /* JADX INFO: compiled from: MrSettingItemBuilder.kt */
    @Metadata(m88d1 = {"\u0000R\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u001e\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u00062\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0007J\u001e\u0010\f\u001a\b\u0012\u0004\u0012\u00020\u00070\u00062\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\r\u001a\u00020\u000bH\u0007J\u001e\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u00070\u00062\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0007J\u0018\u0010\u000f\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0007J \u0010\u0010\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0011\u001a\u00020\u0012H\u0007J\u001e\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\u00140\u00062\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\u0015\u001a\u00020\u0016H\u0007J\"\u0010\u0017\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\u0018\u001a\u00020\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u001bH\u0002J\u001a\u0010\u0017\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\b\u0010\u001a\u001a\u0004\u0018\u00010\u0001H\u0002J\u0012\u0010\u001c\u001a\u00020\u001d2\b\u0010\u001e\u001a\u0004\u0018\u00010\u0001H\u0002J\u001a\u0010\u001f\u001a\u00020\u00042\u0006\u0010\b\u001a\u00020\t2\b\u0010\u001a\u001a\u0004\u0018\u00010\u0001H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000¨\u0006 "}, m89d2 = {"Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;", "", "()V", "TIME_FORMAT", "", "createMRLeftPreviewItems", "", "Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSettingItem;", "context", "Landroid/content/Context;", "mrSettings", "Lcom/sonymobile/cinemapro/mr/setting/MrSettings;", "createMRMenuItems", "settings", "createMRRightPreviewItems", "createMRTemperatureItem", "createMRWhiteBalanceItem", "isAB", "", "createMrSlotItems", "Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;", "mrManager", "Lcom/sonymobile/cinemapro/mr/setting/MrManager;", "getSettingItem", ProjectDataStore.DatabaseMetadata.KEY, "Lcom/sonymobile/cinemapro/configuration/UserSettingKey;", "value", "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;", "getTitleResId", "", Constants.Intent.KEY_TITLE_OLD, "getValueString", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        private static final String createMrSlotItems$getSavedTimeString(long j) {
            Long l = CinemaMrPreferences.INVALID_SAVED_TIME;
            if (l != null && j == l.longValue()) {
                return UserSettingValueHolder.DELIMITER;
            }
            DateTimeFormatter dateTimeFormatterOfPattern = DateTimeFormatter.ofPattern(MrSettingItemBuilder.TIME_FORMAT);
            Intrinsics.checkNotNullExpressionValue(dateTimeFormatterOfPattern, "ofPattern(...)");
            String str = dateTimeFormatterOfPattern.format(LocalDateTime.ofEpochSecond(j, 0, ZoneOffset.UTC));
            Intrinsics.checkNotNull(str);
            return str;
        }

        @JvmStatic
        public final List<MemoryRecallSlotItem> createMrSlotItems(Context context, MrManager mrManager) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(mrManager, "mrManager");
            ArrayList arrayList = new ArrayList();
            for (SlotItem slotItem : SlotItem.values()) {
                arrayList.add(new MemoryRecallSlotItem(slotItem, slotItem.getDefaultSlotName(context), createMrSlotItems$getSavedTimeString(mrManager.getSavedTime(slotItem))));
            }
            return arrayList;
        }

        @JvmStatic
        public final List<MemoryRecallSettingItem> createMRMenuItems(Context context, MrSettings settings) {
            MemoryRecallSettingItem settingItem;
            MemoryRecallSettingItem settingItem2;
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(settings, "settings");
            Lens lens = settings.getCameraSettings().getLens();
            Intrinsics.checkNotNull(lens);
            CapturingMode capturingMode = lens.getCapturingMode();
            Intrinsics.checkNotNullExpressionValue(capturingMode, "getCapturingMode(...)");
            boolean zIsWbTemperatureSupported = PlatformCapability.isWbTemperatureSupported(CameraInfoUtil.getCameraId(capturingMode));
            Lens lens2 = settings.getCameraSettings().getLens();
            Intrinsics.checkNotNull(lens2);
            CapturingMode capturingMode2 = lens2.getCapturingMode();
            Intrinsics.checkNotNullExpressionValue(capturingMode2, "getCapturingMode(...)");
            boolean zIsMultiFrameHdrModeSupported = PlatformCapability.isMultiFrameHdrModeSupported(CameraInfoUtil.getCameraId(capturingMode2));
            Lens lens3 = settings.getCameraSettings().getLens();
            Intrinsics.checkNotNull(lens3);
            CapturingMode capturingMode3 = lens3.getCapturingMode();
            VideoSize videoSize = settings.getCameraSettings().getVideoSize();
            VideoHdr videoHdr = VideoHdr.HDR_ON;
            CaptureFps captureFps = settings.getCameraSettings().getCaptureFps();
            Intrinsics.checkNotNull(captureFps);
            boolean zIsStabilizerSupported = VideoStabilizer.isStabilizerSupported(capturingMode3, videoSize, videoHdr, captureFps.getCaptureFpsIntValue(), settings.getCameraSettings().getMfHdrMode());
            Lens lens4 = settings.getCameraSettings().getLens();
            Intrinsics.checkNotNull(lens4);
            CapturingMode capturingMode4 = lens4.getCapturingMode();
            Intrinsics.checkNotNullExpressionValue(capturingMode4, "getCapturingMode(...)");
            CameraInfo.CameraId cameraId = CameraInfoUtil.getCameraId(capturingMode4);
            VideoSize videoSize2 = settings.getCameraSettings().getVideoSize();
            CaptureFps captureFps2 = settings.getCameraSettings().getCaptureFps();
            Intrinsics.checkNotNull(captureFps2);
            int captureFpsIntValue = captureFps2.getCaptureFpsIntValue();
            Lens lens5 = settings.getCameraSettings().getLens();
            Intrinsics.checkNotNull(lens5);
            CapturingMode capturingMode5 = lens5.getCapturingMode();
            Intrinsics.checkNotNullExpressionValue(capturingMode5, "getCapturingMode(...)");
            boolean zIsMultiFrameHdrModeSupported2 = PlatformCapability.isMultiFrameHdrModeSupported(cameraId, videoSize2, captureFpsIntValue, Intrinsics.areEqual((Object) CameraInfoUtil.isHybridZoomSupported(capturingMode5), (Object) true));
            ArrayList arrayList = new ArrayList();
            VideoStabilizer videoStabilizer = settings.getCameraSettings().getVideoStabilizer();
            Intrinsics.checkNotNull(videoStabilizer);
            if (videoStabilizer.getBooleanValue() && !zIsStabilizerSupported) {
                Companion companion = MrSettingItemBuilder.INSTANCE;
                UserSettingKey key = videoStabilizer.getKey();
                Intrinsics.checkNotNullExpressionValue(key, "getKey(...)");
                settingItem = companion.getSettingItem(context, key, VideoStabilizer.OFF);
            } else {
                Companion companion2 = MrSettingItemBuilder.INSTANCE;
                UserSettingKey key2 = videoStabilizer.getKey();
                Intrinsics.checkNotNullExpressionValue(key2, "getKey(...)");
                settingItem = companion2.getSettingItem(context, key2, videoStabilizer);
            }
            arrayList.add(settingItem);
            if (zIsMultiFrameHdrModeSupported) {
                MfHdrMode mfHdrMode = settings.getCameraSettings().getMfHdrMode();
                Intrinsics.checkNotNull(mfHdrMode);
                if (mfHdrMode.getBooleanValue() && !zIsMultiFrameHdrModeSupported2) {
                    Companion companion3 = MrSettingItemBuilder.INSTANCE;
                    UserSettingKey key3 = mfHdrMode.getKey();
                    Intrinsics.checkNotNullExpressionValue(key3, "getKey(...)");
                    settingItem2 = companion3.getSettingItem(context, key3, MfHdrMode.OFF);
                } else {
                    Companion companion4 = MrSettingItemBuilder.INSTANCE;
                    UserSettingKey key4 = mfHdrMode.getKey();
                    Intrinsics.checkNotNullExpressionValue(key4, "getKey(...)");
                    settingItem2 = companion4.getSettingItem(context, key4, mfHdrMode);
                }
                arrayList.add(settingItem2);
            }
            if (zIsWbTemperatureSupported) {
                arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, UserSettingKey.WB_MODE, settings.getCameraSettings().getWbMode()));
            }
            Lens lens6 = settings.getCameraSettings().getLens();
            Intrinsics.checkNotNull(lens6);
            CapturingMode capturingMode6 = lens6.getCapturingMode();
            Intrinsics.checkNotNullExpressionValue(capturingMode6, "getCapturingMode(...)");
            if (PlatformCapability.isHistogramSupported(CameraInfoUtil.getCameraId(capturingMode6))) {
                Histogram histogram = settings.getCameraSettings().getHistogram();
                Companion companion5 = MrSettingItemBuilder.INSTANCE;
                Intrinsics.checkNotNull(histogram);
                UserSettingKey key5 = histogram.getKey();
                Intrinsics.checkNotNullExpressionValue(key5, "getKey(...)");
                arrayList.add(companion5.getSettingItem(context, key5, histogram));
            }
            MeteredManual meteredManual = settings.getCameraSettings().getMeteredManual();
            Companion companion6 = MrSettingItemBuilder.INSTANCE;
            Intrinsics.checkNotNull(meteredManual);
            UserSettingKey key6 = meteredManual.getKey();
            Intrinsics.checkNotNullExpressionValue(key6, "getKey(...)");
            arrayList.add(companion6.getSettingItem(context, key6, meteredManual));
            arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, settings.getCommonSettings().getFrameLine()));
            arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, settings.getCommonSettings().getGridLine()));
            Lens lens7 = settings.getCameraSettings().getLens();
            Intrinsics.checkNotNull(lens7);
            CapturingMode capturingMode7 = lens7.getCapturingMode();
            Intrinsics.checkNotNullExpressionValue(capturingMode7, "getCapturingMode(...)");
            if (PlatformCapability.isPeakingSupported(CameraInfoUtil.getCameraId(capturingMode7))) {
                Peaking peaking = settings.getCameraSettings().getPeaking();
                Companion companion7 = MrSettingItemBuilder.INSTANCE;
                Intrinsics.checkNotNull(peaking);
                UserSettingKey key7 = peaking.getKey();
                Intrinsics.checkNotNullExpressionValue(key7, "getKey(...)");
                arrayList.add(companion7.getSettingItem(context, key7, peaking));
                PeakingColor peakingColor = settings.getCameraSettings().getPeakingColor();
                Companion companion8 = MrSettingItemBuilder.INSTANCE;
                Intrinsics.checkNotNull(peakingColor);
                UserSettingKey key8 = peakingColor.getKey();
                Intrinsics.checkNotNullExpressionValue(key8, "getKey(...)");
                arrayList.add(companion8.getSettingItem(context, key8, peakingColor));
            }
            arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, settings.getCommonSettings().getRemainingMemoryFormat()));
            arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, settings.getCommonSettings().getMic()));
            arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, settings.getCommonSettings().getAudioLevel()));
            arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, settings.getCommonSettings().getCameraKey()));
            arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, settings.getCommonSettings().getVolumeKey()));
            arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, settings.getCommonSettings().getRecordButtonPosition()));
            String string = context.getString(C1007R.string.cinema_rec_3rd_title_focus_marker_txt);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            Boolean focusLabelEnabled = settings.getCommonSettings().getFocusLabelEnabled();
            Intrinsics.checkNotNull(focusLabelEnabled);
            String string2 = context.getString(focusLabelEnabled.booleanValue() ? C1007R.string.cinema_rec_common_value_on_txt : C1007R.string.cinema_rec_common_value_off_txt);
            Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
            arrayList.add(new MemoryRecallSettingItem(string, string2, null, 4, null));
            FocusSpeed focusSpeed = settings.getCommonSettings().getFocusSpeed();
            String string3 = context.getString(C1007R.string.cinema_rec_3rd_title_focus_speed_txt);
            Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
            arrayList.add(new MemoryRecallSettingItem(string3, createMRMenuItems$lambda$9$lambda$8$getValueText(context, focusSpeed), null, 4, null));
            return arrayList;
        }

        private static final String createMRMenuItems$lambda$9$lambda$8$getValueText(Context context, FocusSpeed focusSpeed) {
            String str = context.getString(CinemaSettingResource.getShortStringResId(focusSpeed)) + " " + context.getString(C1007R.string.cinema_rec_3rd_value_focus_speed_sec_txt);
            Intrinsics.checkNotNullExpressionValue(str, "toString(...)");
            return str;
        }

        @JvmStatic
        public final List<MemoryRecallSettingItem> createMRLeftPreviewItems(Context context, MrSettings mrSettings) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(mrSettings, "mrSettings");
            VideoSize videoSize = mrSettings.getCameraSettings().getVideoSize();
            Companion companion = MrSettingItemBuilder.INSTANCE;
            Intrinsics.checkNotNull(videoSize);
            UserSettingKey key = videoSize.getKey();
            Intrinsics.checkNotNullExpressionValue(key, "getKey(...)");
            MemoryRecallSettingItem settingItem = companion.getSettingItem(context, key, videoSize);
            Fps fps = mrSettings.getCameraSettings().getFps();
            Companion companion2 = MrSettingItemBuilder.INSTANCE;
            Intrinsics.checkNotNull(fps);
            UserSettingKey key2 = fps.getKey();
            Intrinsics.checkNotNullExpressionValue(key2, "getKey(...)");
            return CollectionsKt.listOf((Object[]) new MemoryRecallSettingItem[]{settingItem, companion2.getSettingItem(context, key2, fps)});
        }

        private static final boolean createMRRightPreviewItems$isIrisSupported() {
            List<Float> supportedApertures;
            for (CapturingMode capturingMode : CapturingMode.values()) {
                if (CameraInfoUtil.isCapturingModeSupported(capturingMode) && (supportedApertures = PlatformCapability.getSupportedApertures(CameraInfoUtil.getCameraId(capturingMode))) != null && supportedApertures.size() > 1) {
                    return true;
                }
            }
            return false;
        }

        @JvmStatic
        public final List<MemoryRecallSettingItem> createMRRightPreviewItems(Context context, MrSettings mrSettings) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(mrSettings, "mrSettings");
            ArrayList arrayList = new ArrayList();
            if (createMRRightPreviewItems$isIrisSupported()) {
                arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, UserSettingKey.LOOK, mrSettings.getCameraSettings().getLook()));
                arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, UserSettingKey.CAPTURE_FPS, mrSettings.getCameraSettings().getCaptureFps()));
                arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, UserSettingKey.LENS, mrSettings.getCameraSettings().getLens()));
                arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, UserSettingKey.IRIS, mrSettings.getCameraSettings().getIris()));
                arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, UserSettingKey.WHITE_BALANCE, mrSettings.getCameraSettings().getWhiteBalance()));
                arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, UserSettingKey.ISO, mrSettings.getCameraSettings().getIso()));
                arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, UserSettingKey.FOCUS_RANGE, mrSettings.getCameraSettings().getFocusRange()));
                arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, UserSettingKey.SHUTTER_SPEED, mrSettings.getCameraSettings().getShutterSpeed()));
            } else {
                arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, UserSettingKey.LOOK, mrSettings.getCameraSettings().getLook()));
                arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, UserSettingKey.CAPTURE_FPS, mrSettings.getCameraSettings().getCaptureFps()));
                arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, UserSettingKey.LENS, mrSettings.getCameraSettings().getLens()));
                arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, UserSettingKey.ISO, mrSettings.getCameraSettings().getIso()));
                arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, UserSettingKey.WHITE_BALANCE, mrSettings.getCameraSettings().getWhiteBalance()));
                arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, UserSettingKey.SHUTTER_SPEED, mrSettings.getCameraSettings().getShutterSpeed()));
                arrayList.add(MrSettingItemBuilder.INSTANCE.getSettingItem(context, UserSettingKey.FOCUS_RANGE, mrSettings.getCameraSettings().getFocusRange()));
            }
            return arrayList;
        }

        private final MemoryRecallSettingItem getSettingItem(Context context, UserSettingKey key, UserSettingValue value) {
            MemoryRecallSettingItem memoryRecallSettingItem;
            if (value instanceof ShutterSpeed) {
                String string = context.getString(UserSettingResource.getKeyTitleResId(key));
                Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
                return new MemoryRecallSettingItem(string, String.valueOf(((ShutterSpeed) value).getShutterSpeedValue()), null, 4, null);
            }
            if (value instanceof WhiteBalance) {
                String str = context.getString(C1007R.string.cinema_rec_accessibility_wb_txt) + " " + context.getString(UserSettingResource.getContentDescriptionResId(value));
                String string2 = context.getString(UserSettingResource.getKeyTitleResId(key));
                Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
                String string3 = context.getString(UserSettingResource.getShortStringResId(value));
                Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
                memoryRecallSettingItem = new MemoryRecallSettingItem(string2, string3, str);
            } else if (value instanceof WbMode) {
                String str2 = context.getString(C1007R.string.cinema_rec_accessibility_wb_mode_txt) + " " + context.getString(UserSettingResource.getContentDescriptionResId(value));
                String string4 = context.getString(UserSettingResource.getKeyTitleResId(key));
                Intrinsics.checkNotNullExpressionValue(string4, "getString(...)");
                String string5 = context.getString(UserSettingResource.getShortStringResId(value));
                Intrinsics.checkNotNullExpressionValue(string5, "getString(...)");
                memoryRecallSettingItem = new MemoryRecallSettingItem(string4, string5, str2);
            } else {
                String string6 = context.getString(UserSettingResource.getKeyTitleResId(key));
                Intrinsics.checkNotNullExpressionValue(string6, "getString(...)");
                String string7 = context.getString(UserSettingResource.getShortStringResId(value));
                Intrinsics.checkNotNullExpressionValue(string7, "getString(...)");
                return new MemoryRecallSettingItem(string6, string7, null, 4, null);
            }
            return memoryRecallSettingItem;
        }

        private final MemoryRecallSettingItem getSettingItem(Context context, Object value) {
            String string = context.getString(getTitleResId(value));
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            return new MemoryRecallSettingItem(string, getValueString(context, value), null, 4, null);
        }

        private final int getTitleResId(Object title) {
            if (title instanceof FrameLine) {
                return C1007R.string.cinema_rec_2nd_menu_frame_lines_txt;
            }
            if (title instanceof GridLine) {
                return C1007R.string.cinema_rec_2nd_menu_grid_lines_txt;
            }
            if (title instanceof RemainingMemoryFormat) {
                return C1007R.string.cinema_rec_2nd_menu_remaining_memory_txt;
            }
            if (title instanceof Mic) {
                return C1007R.string.cinema_rec_3rd_title_mic_txt;
            }
            if (title instanceof AudioLevel) {
                return C1007R.string.cinema_rec_3rd_title_audio_level_txt;
            }
            if (title instanceof CameraKey) {
                return C1007R.string.cinema_rec_2nd_menu_rec_hw_assign_camera_txt;
            }
            if (title instanceof VolumeKey) {
                return C1007R.string.cinema_rec_2nd_menu_rec_hw_assign_vol_txt;
            }
            if (title instanceof RecordButtonPosition) {
                return C1007R.string.cinema_rec_2nd_menu_rec_position_long_txt;
            }
            throw new IllegalArgumentException("Not support this type.");
        }

        private final String getValueString(Context context, Object value) {
            String string;
            if (value instanceof FrameLine) {
                string = context.getString(CinemaSettingResource.getShortStringResId((FrameLine) value));
            } else if (value instanceof GridLine) {
                string = context.getString(CinemaSettingResource.getShortStringResId((GridLine) value));
            } else if (value instanceof RemainingMemoryFormat) {
                string = context.getString(CinemaSettingResource.getShortStringResId((RemainingMemoryFormat) value));
            } else if (value instanceof Mic) {
                string = context.getString(CinemaSettingResource.getShortStringResId((Mic) value));
            } else if (value instanceof AudioLevel) {
                string = context.getString(CinemaSettingResource.getShortStringResId((AudioLevel) value));
            } else if (value instanceof CameraKey) {
                string = context.getString(CinemaSettingResource.getShortStringResId((CameraKey) value));
            } else if (value instanceof VolumeKey) {
                string = context.getString(CinemaSettingResource.getShortStringResId((VolumeKey) value));
            } else if (value instanceof RecordButtonPosition) {
                string = context.getString(CinemaSettingResource.getShortStringResId((RecordButtonPosition) value));
            } else {
                throw new IllegalArgumentException("Not support this type.");
            }
            Intrinsics.checkNotNull(string);
            return string;
        }

        private static final String createMRWhiteBalanceItem$getString(Context context, int i) {
            String string = context.getResources().getString(i);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            return string;
        }

        private static final String createMRWhiteBalanceItem$gmValueText(Context context, float f) {
            String strValueOf;
            if (f > 0.0f) {
                strValueOf = createMRWhiteBalanceItem$getString(context, C1007R.string.cinema_rec_white_balance_ab_gm_m_text) + Math.abs(f);
            } else if (f < 0.0f) {
                strValueOf = createMRWhiteBalanceItem$getString(context, C1007R.string.cinema_rec_white_balance_ab_gm_g_text) + Math.abs(f);
            } else {
                strValueOf = String.valueOf(f);
            }
            return new Regex("[.]$").replace(new Regex("0+?$").replace(strValueOf, ""), "");
        }

        private static final String createMRWhiteBalanceItem$abValueText(Context context, float f) {
            String strValueOf;
            if (f > 0.0f) {
                strValueOf = createMRWhiteBalanceItem$getString(context, C1007R.string.cinema_rec_white_balance_ab_gm_a_text) + Math.abs(f);
            } else if (f < 0.0f) {
                strValueOf = createMRWhiteBalanceItem$getString(context, C1007R.string.cinema_rec_white_balance_ab_gm_b_text) + Math.abs(f);
            } else {
                strValueOf = String.valueOf(f);
            }
            return new Regex("[.]$").replace(new Regex("0+?$").replace(strValueOf, ""), "");
        }

        @JvmStatic
        public final MemoryRecallSettingItem createMRWhiteBalanceItem(Context context, MrSettings mrSettings, boolean isAB) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(mrSettings, "mrSettings");
            ExtensionData extensionDataDeserialize = ExtensionData.deserialize(mrSettings.getCameraSettings().getWbExtensionData(), WbExtensionData.class);
            Intrinsics.checkNotNull(extensionDataDeserialize, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.WbExtensionData");
            WbExtensionData wbExtensionData = (WbExtensionData) extensionDataDeserialize;
            WhiteBalance whiteBalance = mrSettings.getCameraSettings().getWhiteBalance();
            float[] abGmValue = wbExtensionData.getAbGmValue(whiteBalance != null ? whiteBalance.getValue() : null);
            if (isAB) {
                String string = context.getString(C1007R.string.cinema_rec_memory_recall_ab_value_txt, createMRWhiteBalanceItem$abValueText(context, abGmValue[0]));
                Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
                return new MemoryRecallSettingItem("", string, null, 4, null);
            }
            String string2 = context.getString(C1007R.string.cinema_rec_memory_recall_gm_value_txt, createMRWhiteBalanceItem$gmValueText(context, abGmValue[1]));
            Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
            return new MemoryRecallSettingItem("", string2, null, 4, null);
        }

        @JvmStatic
        public final MemoryRecallSettingItem createMRTemperatureItem(Context context, MrSettings mrSettings) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(mrSettings, "mrSettings");
            ExtensionData extensionDataDeserialize = ExtensionData.deserialize(mrSettings.getCameraSettings().getWbExtensionData(), WbExtensionData.class);
            Intrinsics.checkNotNull(extensionDataDeserialize, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.WbExtensionData");
            WhiteBalance whiteBalance = mrSettings.getCameraSettings().getWhiteBalance();
            Intrinsics.checkNotNull(whiteBalance);
            float temperature = ((WbExtensionData) extensionDataDeserialize).getTemperature(whiteBalance.getValue());
            StringBuilder sbAppend = new StringBuilder().append(context.getString(C1007R.string.cinema_rec_mr_temp_txt)).append(": ");
            Lens lens = mrSettings.getCameraSettings().getLens();
            Intrinsics.checkNotNull(lens);
            CapturingMode capturingMode = lens.getCapturingMode();
            Intrinsics.checkNotNullExpressionValue(capturingMode, "getCapturingMode(...)");
            String string = sbAppend.append(WhiteBalance.getTemperatureDisplayText(context, CameraInfoUtil.getCameraId(capturingMode), temperature, C1007R.string.cinema_rec_temperature_kelvin_txt)).toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            String string2 = context.getString(C1007R.string.cinema_rec_accessibility_temperature_txt);
            Lens lens2 = mrSettings.getCameraSettings().getLens();
            Intrinsics.checkNotNull(lens2);
            CapturingMode capturingMode2 = lens2.getCapturingMode();
            Intrinsics.checkNotNullExpressionValue(capturingMode2, "getCapturingMode(...)");
            return new MemoryRecallSettingItem("", string, string2 + WhiteBalance.getTemperatureContentDescriptionText(context, CameraInfoUtil.getCameraId(capturingMode2), temperature, C1007R.string.cinema_rec_accessibility_temperature_kelvin_txt));
        }
    }
}
