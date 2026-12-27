package com.sonymobile.cinemapro.parameter;

import android.content.Context;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.configuration.ParameterCategory;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.AwbLock;
import com.sonymobile.cinemapro.configuration.parameters.CaptureFps;
import com.sonymobile.cinemapro.configuration.parameters.CapturingMode;
import com.sonymobile.cinemapro.configuration.parameters.ExtensionData;
import com.sonymobile.cinemapro.configuration.parameters.FocusMode;
import com.sonymobile.cinemapro.configuration.parameters.FocusRange;
import com.sonymobile.cinemapro.configuration.parameters.Fps;
import com.sonymobile.cinemapro.configuration.parameters.Histogram;
import com.sonymobile.cinemapro.configuration.parameters.Iris;
import com.sonymobile.cinemapro.configuration.parameters.Iso;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.configuration.parameters.Look;
import com.sonymobile.cinemapro.configuration.parameters.MeteredManual;
import com.sonymobile.cinemapro.configuration.parameters.MfHdrMode;
import com.sonymobile.cinemapro.configuration.parameters.Peaking;
import com.sonymobile.cinemapro.configuration.parameters.PeakingColor;
import com.sonymobile.cinemapro.configuration.parameters.ShutterSpeed;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValueHolder;
import com.sonymobile.cinemapro.configuration.parameters.VideoCodec;
import com.sonymobile.cinemapro.configuration.parameters.VideoHdr;
import com.sonymobile.cinemapro.configuration.parameters.VideoSize;
import com.sonymobile.cinemapro.configuration.parameters.VideoStabilizer;
import com.sonymobile.cinemapro.configuration.parameters.WbMode;
import com.sonymobile.cinemapro.configuration.parameters.WhiteBalance;
import com.sonymobile.cinemapro.configuration.parameters.ZoomRatio;
import com.sonymobile.cinemapro.setting.SharedPreferencesAccessor;
import java.util.ArrayList;
import java.util.Collections;
import java.util.EnumMap;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public abstract class Parameters implements UserSettingApplicable {
    public static final String TAG = "Parameters";
    public final CapturingMode capturingMode;
    protected CapturingModeParams mCapturingModeParams;
    protected final Context mContext;
    protected final Map<UserSettingKey, UserSettingValueHolder<?>> mHolders = new EnumMap(UserSettingKey.class);
    protected final ModeIndependentParams mIndependentParams;

    public abstract EnumMap<UserSettingKey, UserSettingValue> getTargetParameters();

    protected abstract void prepare();

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(CapturingMode capturingMode) {
    }

    protected abstract void updateFocusParameters();

    protected abstract void updateSelectability();

    public static Parameters create(Context context, CapturingMode capturingMode, ModeIndependentParams modeIndependentParams) {
        return new VideoParameters(context, capturingMode, modeIndependentParams);
    }

    public Parameters(CapturingMode capturingMode, Context context, ModeIndependentParams modeIndependentParams) {
        this.capturingMode = capturingMode;
        this.mContext = context;
        this.mIndependentParams = modeIndependentParams;
    }

    public Parameters copy(Context context, CapturingMode capturingMode, ModeIndependentParams modeIndependentParams, boolean z) {
        Parameters parametersCreate = create(context, capturingMode, modeIndependentParams);
        parametersCreate.prepareHolder(null);
        ParameterUtil.copy(this.mHolders, parametersCreate.mHolders);
        if (z) {
            parametersCreate.mIndependentParams.setValues(this.mIndependentParams);
        }
        return parametersCreate;
    }

    Parameters copy(Context context, CapturingMode capturingMode) {
        Parameters parametersCreate = create(context, capturingMode, this.mIndependentParams);
        CapturingModeParams capturingModeParams = new CapturingModeParams(capturingMode, this.mCapturingModeParams);
        parametersCreate.mCapturingModeParams = capturingModeParams;
        capturingModeParams.resolveSettings();
        this.mIndependentParams.init();
        List<UserSettingValueHolder<?>> listValues = parametersCreate.mCapturingModeParams.values();
        listValues.addAll(this.mIndependentParams.values());
        parametersCreate.putHolders(listValues);
        ParameterUtil.copy(this.mHolders, parametersCreate.mHolders);
        return parametersCreate;
    }

    public void prepareHolder(SharedPreferencesAccessor sharedPreferencesAccessor) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("init: mode: " + this.capturingMode);
        }
        try {
            CapturingModeParams capturingModeParams = new CapturingModeParams(this.capturingMode);
            this.mCapturingModeParams = capturingModeParams;
            capturingModeParams.resolveSettings();
            this.mIndependentParams.init();
        } catch (Throwable unused) {
            CamLog.m79e("could not prepare");
        }
        List<UserSettingValueHolder<?>> listValues = this.mCapturingModeParams.values();
        listValues.addAll(this.mIndependentParams.values());
        putHolders(listValues);
        prepare();
        if (sharedPreferencesAccessor != null) {
            sharedPreferencesAccessor.registerKey(SharedPreferencesAccessor.createPrefix(ParameterCategory.CAPTURING_MODE, this.capturingMode, ""));
        }
    }

    protected void putHolders(List<UserSettingValueHolder<?>> list) {
        for (UserSettingValueHolder<?> userSettingValueHolder : list) {
            UserSettingKey key = userSettingValueHolder.get().getKey();
            this.mHolders.put(key, userSettingValueHolder);
            if (CamLog.VERBOSE) {
                CamLog.m77d("put: Param has been put: " + key);
            }
        }
    }

    public void clearHolder() {
        this.mHolders.clear();
    }

    public Map<UserSettingKey, UserSettingValueHolder<?>> getHolder() {
        return Collections.unmodifiableMap(this.mHolders);
    }

    public void readSharedPrefs(SharedPreferencesAccessor sharedPreferencesAccessor) {
        Map<String, String> stringMap = sharedPreferencesAccessor.getStringMap(SharedPreferencesAccessor.createPrefix(ParameterCategory.CAPTURING_MODE, this.capturingMode, ""));
        List<UserSettingValueHolder<?>> listValues = this.mCapturingModeParams.values();
        listValues.addAll(this.mIndependentParams.values());
        parseStringMap(listValues, stringMap);
    }

    protected void writeSharedPrefs(SharedPreferencesAccessor sharedPreferencesAccessor) {
        String strCreatePrefix = SharedPreferencesAccessor.createPrefix(ParameterCategory.CAPTURING_MODE, this.capturingMode, "");
        List<UserSettingValueHolder<?>> listValues = this.mCapturingModeParams.values();
        listValues.addAll(this.mIndependentParams.values());
        sharedPreferencesAccessor.setStringMap(strCreatePrefix, createStringMap(listValues));
    }

    private static Map<String, String> createStringMap(List<UserSettingValueHolder<?>> list) {
        HashMap map = new HashMap();
        for (UserSettingValueHolder<?> userSettingValueHolder : list) {
            UserSettingKey key = userSettingValueHolder.get().getKey();
            String strCreateValueString = userSettingValueHolder.createValueString();
            map.put(key.toString(), strCreateValueString);
            if (CamLog.VERBOSE) {
                CamLog.m77d("writeSharedPrefs: key: " + key + ", value: " + strCreateValueString);
            }
        }
        return map;
    }

    private static void parseStringMap(List<UserSettingValueHolder<?>> list, Map<String, String> map) {
        for (UserSettingValueHolder<?> userSettingValueHolder : list) {
            UserSettingKey key = userSettingValueHolder.get().getKey();
            String str = map.get(key.toString());
            if (str != null) {
                userSettingValueHolder.parseValueString(str);
                if (CamLog.VERBOSE) {
                    CamLog.m77d("readSharedPrefs: key: " + key + ", value: " + userSettingValueHolder.get());
                }
            }
        }
    }

    protected void writeSharedPrefs(SharedPreferencesAccessor sharedPreferencesAccessor, UserSettingKey userSettingKey) {
        if (userSettingKey.isSaved()) {
            sharedPreferencesAccessor.writeString(SharedPreferencesAccessor.createPrefix(userSettingKey.getCategory(), this.capturingMode, "") + userSettingKey, this.mHolders.get(userSettingKey).createValueString(), true);
        }
    }

    public List<UserSettingValue> getChangedValues() {
        ArrayList arrayList = new ArrayList();
        for (UserSettingKey userSettingKey : this.mHolders.keySet()) {
            if (this.mHolders.get(userSettingKey).hasChanged()) {
                arrayList.add(this.mHolders.get(userSettingKey).get());
            }
        }
        return arrayList;
    }

    public UserSettingValue[] getOptions(UserSettingKey userSettingKey) {
        if (this.mHolders.containsKey(userSettingKey)) {
            return this.mHolders.get(userSettingKey).getOptions();
        }
        return new UserSettingValue[0];
    }

    public void resetTempParameters() {
        Iterator<UserSettingValueHolder<?>> it = this.mCapturingModeParams.values().iterator();
        while (it.hasNext()) {
            UserSettingKey key = it.next().get().getKey();
            if (!key.isSaved() && this.mHolders.keySet().contains(key)) {
                this.mHolders.get(key).reset();
                this.mHolders.get(key).setDefaultValue().apply(this);
            }
        }
        Iterator<UserSettingValueHolder<?>> it2 = this.mIndependentParams.values().iterator();
        while (it2.hasNext()) {
            UserSettingKey key2 = it2.next().get().getKey();
            if (!key2.isSaved() && this.mHolders.keySet().contains(key2)) {
                this.mHolders.get(key2).reset();
                this.mHolders.get(key2).setDefaultValue().apply(this);
            }
        }
        commit();
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(WhiteBalance whiteBalance) {
        this.mCapturingModeParams.mWhiteBalance.set(whiteBalance);
        this.mCapturingModeParams.mWhiteBalance.canChanged();
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(WbMode wbMode) {
        this.mCapturingModeParams.mWbMode.set(wbMode);
        CapturingModeParams capturingModeParams = this.mCapturingModeParams;
        capturingModeParams.resolveSetting(capturingModeParams.mWhiteBalance);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(AwbLock awbLock) {
        this.mCapturingModeParams.mAwbLock.set(awbLock);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(FocusMode focusMode) {
        this.mCapturingModeParams.mFocusMode.set(focusMode);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(Iso iso) {
        this.mCapturingModeParams.mIso.set(iso);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(VideoSize videoSize) {
        this.mCapturingModeParams.mVideoSize.set(videoSize);
        if (this.mCapturingModeParams.mVideoSize.hasChanged()) {
            this.mCapturingModeParams.mAwbLock.set(AwbLock.getDefaultValue());
            CapturingModeParams capturingModeParams = this.mCapturingModeParams;
            capturingModeParams.resolveSetting(capturingModeParams.mFps);
            CapturingModeParams capturingModeParams2 = this.mCapturingModeParams;
            capturingModeParams2.resolveSetting(capturingModeParams2.mCaptureFps);
            CapturingModeParams capturingModeParams3 = this.mCapturingModeParams;
            capturingModeParams3.resolveSetting(capturingModeParams3.mShutterSpeed);
        }
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(VideoHdr videoHdr) {
        this.mCapturingModeParams.mVideoHdr.set(videoHdr);
        CapturingModeParams capturingModeParams = this.mCapturingModeParams;
        capturingModeParams.resolveSetting(capturingModeParams.mShutterSpeed);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(MfHdrMode mfHdrMode) {
        this.mCapturingModeParams.mVideoMfHdr.set(mfHdrMode);
        CapturingModeParams capturingModeParams = this.mCapturingModeParams;
        capturingModeParams.resolveSetting(capturingModeParams.mShutterSpeed);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(VideoStabilizer videoStabilizer) {
        this.mCapturingModeParams.mVideoStabilizer.set(videoStabilizer);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(VideoCodec videoCodec) {
        this.mCapturingModeParams.mVideoCodec.set(videoCodec);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(FocusRange focusRange) {
        this.mCapturingModeParams.mFocusRange.set(focusRange);
        if (FocusRange.MF == focusRange) {
            this.mCapturingModeParams.mFocusRange.canChanged();
        }
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(ShutterSpeed shutterSpeed) {
        this.mCapturingModeParams.mShutterSpeed.set(shutterSpeed);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(Fps fps) {
        this.mCapturingModeParams.mFps.set(fps);
        CapturingModeParams capturingModeParams = this.mCapturingModeParams;
        capturingModeParams.resolveSetting(capturingModeParams.mCaptureFps);
        CapturingModeParams capturingModeParams2 = this.mCapturingModeParams;
        capturingModeParams2.resolveSetting(capturingModeParams2.mShutterSpeed);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(CaptureFps captureFps) {
        this.mCapturingModeParams.mCaptureFps.set(captureFps);
        CapturingModeParams capturingModeParams = this.mCapturingModeParams;
        capturingModeParams.resolveSetting(capturingModeParams.mShutterSpeed);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(Lens lens) {
        this.mIndependentParams.mLens.set(lens);
        if (this.mIndependentParams.mLens.hasChanged()) {
            this.mCapturingModeParams.mAwbLock.set(AwbLock.getDefaultValue());
        }
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(Look look) {
        this.mCapturingModeParams.mLook.set(look);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(MeteredManual meteredManual) {
        this.mCapturingModeParams.mMeteredManual.set(meteredManual);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(Histogram histogram) {
        this.mCapturingModeParams.mHistogram.set(histogram);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(Iris iris) {
        this.mCapturingModeParams.mIris.set(iris);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(ZoomRatio zoomRatio) {
        this.mCapturingModeParams.mZoomRatio.set(zoomRatio);
        this.mCapturingModeParams.mZoomRatio.canChanged();
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(Peaking peaking) {
        this.mCapturingModeParams.mPeaking.set(peaking);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(PeakingColor peakingColor) {
        this.mCapturingModeParams.mPeakingColor.set(peakingColor);
    }

    public void setInt(UserSettingKey userSettingKey, int i) {
        this.mCapturingModeParams.setInt(userSettingKey, i);
    }

    public void setFloat(UserSettingKey userSettingKey, float f) {
        this.mCapturingModeParams.setFloat(userSettingKey, f);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void commit() {
        for (UserSettingKey userSettingKey : this.mHolders.keySet()) {
            if (this.mHolders.get(userSettingKey).hasChanged()) {
                this.mHolders.get(userSettingKey).onApplied();
            }
        }
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.parameter.Parameters$1 */
    static /* synthetic */ class C10851 {
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey;

        static {
            int[] iArr = new int[UserSettingKey.values().length];
            $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey = iArr;
            try {
                iArr[UserSettingKey.CAPTURING_MODE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.FOCUS_MODE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.ISO.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.VIDEO_STABILIZER.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.VIDEO_SIZE.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.VIDEO_HDR.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.VIDEO_MFHDR.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.WHITE_BALANCE.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.WB_MODE.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.AWB_LOCK.ordinal()] = 10;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.VIDEO_CODEC.ordinal()] = 11;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.SHUTTER_SPEED.ordinal()] = 12;
            } catch (NoSuchFieldError unused12) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.FOCUS_RANGE.ordinal()] = 13;
            } catch (NoSuchFieldError unused13) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.FPS.ordinal()] = 14;
            } catch (NoSuchFieldError unused14) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.CAPTURE_FPS.ordinal()] = 15;
            } catch (NoSuchFieldError unused15) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.LENS.ordinal()] = 16;
            } catch (NoSuchFieldError unused16) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.LOOK.ordinal()] = 17;
            } catch (NoSuchFieldError unused17) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.METERED_MANUAL.ordinal()] = 18;
            } catch (NoSuchFieldError unused18) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.HISTOGRAM.ordinal()] = 19;
            } catch (NoSuchFieldError unused19) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.IRIS.ordinal()] = 20;
            } catch (NoSuchFieldError unused20) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.ZOOM_RATIO.ordinal()] = 21;
            } catch (NoSuchFieldError unused21) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.PEAKING.ordinal()] = 22;
            } catch (NoSuchFieldError unused22) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.PEAKING_COLOR.ordinal()] = 23;
            } catch (NoSuchFieldError unused23) {
            }
        }
    }

    UserSettingValue get(UserSettingKey userSettingKey) {
        switch (C10851.$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[userSettingKey.ordinal()]) {
            case 1:
                return this.capturingMode;
            case 2:
                return getFocusMode();
            case 3:
                return getIso();
            case 4:
                return getVideoStabilizer();
            case 5:
                return getVideoSize();
            case 6:
                return getVideoHdr();
            case 7:
                return getVideoMfHdr();
            case 8:
                return getWhiteBalance();
            case 9:
                return getWbMode();
            case 10:
                return this.mCapturingModeParams.mAwbLock.get();
            case 11:
                return getVideoCodec();
            case 12:
                return getShutterSpeed();
            case 13:
                return getFocusRange();
            case 14:
                return this.mCapturingModeParams.mFps.get();
            case 15:
                return this.mCapturingModeParams.mCaptureFps.get();
            case 16:
                return this.mIndependentParams.mLens.get();
            case 17:
                return this.mCapturingModeParams.mLook.get();
            case 18:
                return this.mCapturingModeParams.mMeteredManual.get();
            case 19:
                return this.mCapturingModeParams.mHistogram.get();
            case 20:
                return this.mCapturingModeParams.mIris.get();
            case 21:
                return this.mCapturingModeParams.mZoomRatio.get();
            case 22:
                return this.mCapturingModeParams.mPeaking.get();
            case 23:
                return this.mCapturingModeParams.mPeakingColor.get();
            default:
                return null;
        }
    }

    public FocusMode getFocusMode() {
        return (FocusMode) this.mCapturingModeParams.mFocusMode.get();
    }

    public Iso getIso() {
        return (Iso) this.mCapturingModeParams.mIso.get();
    }

    public VideoStabilizer getVideoStabilizer() {
        return (VideoStabilizer) this.mCapturingModeParams.mVideoStabilizer.get();
    }

    public VideoSize getVideoSize() {
        return (VideoSize) this.mCapturingModeParams.mVideoSize.get();
    }

    public VideoHdr getVideoHdr() {
        return (VideoHdr) this.mCapturingModeParams.mVideoHdr.get();
    }

    public MfHdrMode getVideoMfHdr() {
        return (MfHdrMode) this.mCapturingModeParams.mVideoMfHdr.get();
    }

    public WhiteBalance getWhiteBalance() {
        return (WhiteBalance) this.mCapturingModeParams.mWhiteBalance.get();
    }

    public WbMode getWbMode() {
        return (WbMode) this.mCapturingModeParams.mWbMode.get();
    }

    public VideoCodec getVideoCodec() {
        return (VideoCodec) this.mCapturingModeParams.mVideoCodec.get();
    }

    public ShutterSpeed getShutterSpeed() {
        return (ShutterSpeed) this.mCapturingModeParams.mShutterSpeed.get();
    }

    public FocusRange getFocusRange() {
        return (FocusRange) this.mCapturingModeParams.mFocusRange.get();
    }

    public int getInt(UserSettingKey userSettingKey) {
        return this.mCapturingModeParams.getInt(userSettingKey);
    }

    public float getFloat(UserSettingKey userSettingKey) {
        return this.mCapturingModeParams.getFloat(userSettingKey);
    }

    public void setExtensionValue(UserSettingKey userSettingKey, ExtensionData extensionData) {
        this.mCapturingModeParams.setExtensionValue(userSettingKey, extensionData);
    }

    public ExtensionData getExtensionValue(UserSettingKey userSettingKey) {
        return this.mCapturingModeParams.getExtensionValue(userSettingKey);
    }
}
