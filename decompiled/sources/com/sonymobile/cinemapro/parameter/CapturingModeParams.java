package com.sonymobile.cinemapro.parameter;

import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.UserSettingSelectability;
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
import com.sonymobile.cinemapro.configuration.parameters.Look;
import com.sonymobile.cinemapro.configuration.parameters.MeteredManual;
import com.sonymobile.cinemapro.configuration.parameters.MfHdrMode;
import com.sonymobile.cinemapro.configuration.parameters.Peaking;
import com.sonymobile.cinemapro.configuration.parameters.PeakingColor;
import com.sonymobile.cinemapro.configuration.parameters.ShutterSpeed;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValueHolder;
import com.sonymobile.cinemapro.configuration.parameters.VideoCodec;
import com.sonymobile.cinemapro.configuration.parameters.VideoHdr;
import com.sonymobile.cinemapro.configuration.parameters.VideoSize;
import com.sonymobile.cinemapro.configuration.parameters.VideoStabilizer;
import com.sonymobile.cinemapro.configuration.parameters.WbExtensionData;
import com.sonymobile.cinemapro.configuration.parameters.WbMode;
import com.sonymobile.cinemapro.configuration.parameters.WbModeExtensionData;
import com.sonymobile.cinemapro.configuration.parameters.WhiteBalance;
import com.sonymobile.cinemapro.configuration.parameters.ZoomRatio;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class CapturingModeParams {
    public final UserSettingValueHolder<AwbLock> mAwbLock;
    final UserSettingValueHolder<CaptureFps> mCaptureFps;
    public final UserSettingValueHolder<CapturingMode> mCapturingMode;
    public final UserSettingValueHolder<FocusMode> mFocusMode;
    public final UserSettingValueHolder<FocusRange> mFocusRange;
    final UserSettingValueHolder<Fps> mFps;
    final UserSettingValueHolder<Histogram> mHistogram;
    final UserSettingValueHolder<Iris> mIris;
    public final UserSettingValueHolder<Iso> mIso;
    final UserSettingValueHolder<Look> mLook;
    final UserSettingValueHolder<MeteredManual> mMeteredManual;
    final UserSettingValueHolder<Peaking> mPeaking;
    final UserSettingValueHolder<PeakingColor> mPeakingColor;
    final UserSettingValueHolder<ShutterSpeed> mShutterSpeed;
    public final UserSettingValueHolder<VideoCodec> mVideoCodec;
    public final UserSettingValueHolder<VideoHdr> mVideoHdr;
    public final UserSettingValueHolder<MfHdrMode> mVideoMfHdr;
    public final UserSettingValueHolder<VideoSize> mVideoSize;
    public final UserSettingValueHolder<VideoStabilizer> mVideoStabilizer;
    public final UserSettingValueHolder<WbMode> mWbMode;
    public final UserSettingValueHolder<WhiteBalance> mWhiteBalance;
    final UserSettingValueHolder<ZoomRatio> mZoomRatio;

    public CapturingModeParams(CapturingMode capturingMode) {
        this.mCapturingMode = new UserSettingValueHolder<>(capturingMode);
        UserSettingValueHolder<WbMode> userSettingValueHolder = new UserSettingValueHolder<>(WbMode.getDefaultValue());
        this.mWbMode = userSettingValueHolder;
        this.mWhiteBalance = new UserSettingValueHolder<>(WhiteBalance.getDefaultValue(capturingMode, (WbMode) userSettingValueHolder.get()));
        this.mAwbLock = new UserSettingValueHolder<>(AwbLock.getDefaultValue());
        this.mFocusMode = new UserSettingValueHolder<>(FocusMode.getDefaultValue(capturingMode));
        this.mIso = new UserSettingValueHolder<>(Iso.getDefaultValue());
        this.mFocusRange = new UserSettingValueHolder<>(FocusRange.getDefaultValue());
        UserSettingValueHolder<VideoSize> userSettingValueHolder2 = new UserSettingValueHolder<>(VideoSize.getDefaultValue(CameraInfoUtil.getCameraId(capturingMode)));
        this.mVideoSize = userSettingValueHolder2;
        UserSettingValueHolder<VideoHdr> userSettingValueHolder3 = new UserSettingValueHolder<>(VideoHdr.getDefaultValue(capturingMode));
        this.mVideoHdr = userSettingValueHolder3;
        UserSettingValueHolder<MfHdrMode> userSettingValueHolder4 = new UserSettingValueHolder<>(MfHdrMode.getDefaultValue());
        this.mVideoMfHdr = userSettingValueHolder4;
        this.mVideoCodec = new UserSettingValueHolder<>(VideoCodec.getDefaultValue());
        UserSettingValueHolder<Fps> userSettingValueHolder5 = new UserSettingValueHolder<>(Fps.getDefaultValue());
        this.mFps = userSettingValueHolder5;
        this.mVideoStabilizer = new UserSettingValueHolder<>(VideoStabilizer.getDefaultValue(capturingMode, (VideoSize) userSettingValueHolder2.getDefaultValue(), (VideoHdr) userSettingValueHolder3.getDefaultValue(), ((Fps) userSettingValueHolder5.getDefaultValue()).getFpsIntValue(), (MfHdrMode) userSettingValueHolder4.getDefaultValue()));
        this.mCaptureFps = new UserSettingValueHolder<>(CaptureFps.getDefaultValue());
        this.mLook = new UserSettingValueHolder<>(Look.getDefaultValue(capturingMode));
        this.mShutterSpeed = new UserSettingValueHolder<>(ShutterSpeed.getDefaultValue());
        this.mMeteredManual = new UserSettingValueHolder<>(MeteredManual.getDefaultValue(capturingMode));
        this.mHistogram = new UserSettingValueHolder<>(Histogram.getDefaultValue(capturingMode));
        this.mIris = new UserSettingValueHolder<>(Iris.getDefaultValue(capturingMode));
        this.mZoomRatio = new UserSettingValueHolder<>(ZoomRatio.getDefaultValue());
        this.mPeaking = new UserSettingValueHolder<>(Peaking.getDefaultValue());
        this.mPeakingColor = new UserSettingValueHolder<>(PeakingColor.getDefaultValue());
    }

    CapturingModeParams(CapturingMode capturingMode, CapturingModeParams capturingModeParams) {
        this.mCapturingMode = new UserSettingValueHolder<>(capturingMode);
        this.mWhiteBalance = capturingModeParams.mWhiteBalance;
        this.mWbMode = capturingModeParams.mWbMode;
        this.mAwbLock = capturingModeParams.mAwbLock;
        this.mFocusMode = capturingModeParams.mFocusMode;
        this.mIso = capturingModeParams.mIso;
        this.mFocusRange = capturingModeParams.mFocusRange;
        this.mVideoSize = capturingModeParams.mVideoSize;
        this.mVideoHdr = capturingModeParams.mVideoHdr;
        this.mVideoMfHdr = capturingModeParams.mVideoMfHdr;
        this.mVideoStabilizer = capturingModeParams.mVideoStabilizer;
        this.mVideoCodec = capturingModeParams.mVideoCodec;
        this.mFps = capturingModeParams.mFps;
        this.mCaptureFps = capturingModeParams.mCaptureFps;
        this.mLook = capturingModeParams.mLook;
        this.mShutterSpeed = capturingModeParams.mShutterSpeed;
        this.mMeteredManual = capturingModeParams.mMeteredManual;
        this.mHistogram = capturingModeParams.mHistogram;
        this.mIris = new UserSettingValueHolder<>(Iris.getDefaultValue(capturingMode));
        this.mZoomRatio = capturingModeParams.mZoomRatio;
        this.mPeaking = capturingModeParams.mPeaking;
        this.mPeakingColor = capturingModeParams.mPeakingColor;
    }

    public void resolveSettings() {
        Iterator<UserSettingValueHolder<?>> it = values().iterator();
        while (it.hasNext()) {
            resolveSetting(it.next());
        }
    }

    public void resolveSetting(UserSettingValueHolder<?> userSettingValueHolder) {
        updateOption(userSettingValueHolder);
        adjustToSupportedValue(userSettingValueHolder);
        updateDefault(userSettingValueHolder);
        userSettingValueHolder.get().getKey().setSelectability(UserSettingSelectability.getSelectability(userSettingValueHolder.getOptions().length));
    }

    private void updateOption(UserSettingValueHolder<?> userSettingValueHolder) {
        UserSettingKey key = userSettingValueHolder.get().getKey();
        CapturingMode capturingMode = (CapturingMode) this.mCapturingMode.get();
        UserSettingValue[] options = userSettingValueHolder.getOptions();
        switch (C10841.$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[key.ordinal()]) {
            case 1:
                this.mCapturingMode.setOptions(new CapturingMode[]{capturingMode});
                break;
            case 2:
                this.mWbMode.setOptions(WbMode.getOptions());
                break;
            case 3:
                this.mWhiteBalance.setOptions(WhiteBalance.getOptions(capturingMode, (WbMode) this.mWbMode.get()));
                break;
            case 4:
                this.mAwbLock.setOptions(AwbLock.getOptions(capturingMode));
                break;
            case 5:
                this.mFocusMode.setOptions(FocusMode.getOptions(capturingMode));
                break;
            case 6:
                this.mFocusRange.setOptions(FocusRange.getOptions(CameraInfoUtil.getCameraId(capturingMode)));
                break;
            case 7:
                this.mVideoSize.setOptions(VideoSize.getOptions(capturingMode));
                break;
            case 8:
                this.mVideoHdr.setOptions(VideoHdr.getOptions(capturingMode));
                break;
            case 9:
                this.mVideoMfHdr.setOptions(MfHdrMode.getOptions(capturingMode));
                break;
            case 10:
                this.mVideoStabilizer.setOptions(VideoStabilizer.getOptions(capturingMode));
                break;
            case 11:
                this.mVideoCodec.setOptions(VideoCodec.getOptions());
                break;
            case 12:
                this.mIso.setOptions(Iso.getOptions(capturingMode));
                break;
            case 13:
                this.mFps.setOptions(Fps.getOptions((VideoSize) this.mVideoSize.get()));
                break;
            case 14:
                this.mCaptureFps.setOptions(CaptureFps.getOptions((VideoSize) this.mVideoSize.get(), (Fps) this.mFps.get()));
                break;
            case 15:
                this.mLook.setOptions(Look.getOptions(CameraInfoUtil.getCameraId(capturingMode)));
                break;
            case 16:
                this.mShutterSpeed.setOptions(ShutterSpeed.getOptions(capturingMode, ((CaptureFps) this.mCaptureFps.get()).getCaptureFpsIntValue(), (VideoHdr) this.mVideoHdr.get(), (MfHdrMode) this.mVideoMfHdr.get(), (VideoSize) this.mVideoSize.get()));
                break;
            case 17:
                this.mMeteredManual.setOptions(MeteredManual.getOptions(capturingMode));
                break;
            case 18:
                this.mHistogram.setOptions(Histogram.getOptions(capturingMode));
                break;
            case 19:
                this.mIris.setOptions(Iris.getOptions(capturingMode));
                break;
            case 20:
                this.mZoomRatio.setOptions(ZoomRatio.getOptions());
                break;
            case 21:
                this.mPeaking.setOptions(Peaking.getOptions(capturingMode));
                break;
            case 22:
                this.mPeakingColor.setOptions(PeakingColor.getOptions(capturingMode));
                break;
        }
        if (options == null || userSettingValueHolder.getOptions() == null) {
            return;
        }
        if (!(options.length == userSettingValueHolder.getOptions().length && Arrays.asList(options).containsAll(Arrays.asList(userSettingValueHolder.getOptions()))) && CamLog.DEBUG) {
            CamLog.m77d("Options of : " + key + " is adjusted, options is changed from : " + Arrays.toString(options) + " to : " + Arrays.toString(userSettingValueHolder.getOptions()));
        }
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.parameter.CapturingModeParams$1 */
    static /* synthetic */ class C10841 {
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey;

        static {
            int[] iArr = new int[UserSettingKey.values().length];
            $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey = iArr;
            try {
                iArr[UserSettingKey.CAPTURING_MODE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.WB_MODE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.WHITE_BALANCE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.AWB_LOCK.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.FOCUS_MODE.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.FOCUS_RANGE.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.VIDEO_SIZE.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.VIDEO_HDR.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.VIDEO_MFHDR.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.VIDEO_STABILIZER.ordinal()] = 10;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.VIDEO_CODEC.ordinal()] = 11;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.ISO.ordinal()] = 12;
            } catch (NoSuchFieldError unused12) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.FPS.ordinal()] = 13;
            } catch (NoSuchFieldError unused13) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.CAPTURE_FPS.ordinal()] = 14;
            } catch (NoSuchFieldError unused14) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.LOOK.ordinal()] = 15;
            } catch (NoSuchFieldError unused15) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.SHUTTER_SPEED.ordinal()] = 16;
            } catch (NoSuchFieldError unused16) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.METERED_MANUAL.ordinal()] = 17;
            } catch (NoSuchFieldError unused17) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.HISTOGRAM.ordinal()] = 18;
            } catch (NoSuchFieldError unused18) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.IRIS.ordinal()] = 19;
            } catch (NoSuchFieldError unused19) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.ZOOM_RATIO.ordinal()] = 20;
            } catch (NoSuchFieldError unused20) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.PEAKING.ordinal()] = 21;
            } catch (NoSuchFieldError unused21) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.PEAKING_COLOR.ordinal()] = 22;
            } catch (NoSuchFieldError unused22) {
            }
        }
    }

    private void updateDefault(UserSettingValueHolder<?> userSettingValueHolder) {
        UserSettingKey key = userSettingValueHolder.get().getKey();
        CapturingMode capturingMode = (CapturingMode) this.mCapturingMode.get();
        UserSettingValue defaultValue = userSettingValueHolder.getDefaultValue();
        if (C10841.$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[key.ordinal()] == 3) {
            this.mWhiteBalance.updateDefaultValue(WhiteBalance.getDefaultValue(capturingMode, (WbMode) this.mWbMode.get()));
        } else {
            ParameterUtil.updateDefaultValue(userSettingValueHolder);
        }
        if (defaultValue == userSettingValueHolder.getDefaultValue() || !CamLog.DEBUG) {
            return;
        }
        CamLog.m77d("Default setting value : " + key + " is adjusted, value is changed from : " + defaultValue + " to : " + userSettingValueHolder.getDefaultValue());
    }

    private void adjustToSupportedValue(UserSettingValueHolder<?> userSettingValueHolder) {
        UserSettingKey key = userSettingValueHolder.get().getKey();
        UserSettingValue userSettingValue = userSettingValueHolder.get();
        int i = C10841.$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[key.ordinal()];
        if (i == 12) {
            UserSettingValueHolder<Iso> userSettingValueHolder2 = this.mIso;
            userSettingValueHolder2.set(Iso.adjustToSupportedValue((Iso) userSettingValueHolder2.get(), (Iso[]) this.mIso.getOptions()));
        } else if (i == 16) {
            UserSettingValueHolder<ShutterSpeed> userSettingValueHolder3 = this.mShutterSpeed;
            userSettingValueHolder3.set(ShutterSpeed.adjustToSupportedValue((ShutterSpeed) userSettingValueHolder3.get(), (ShutterSpeed[]) this.mShutterSpeed.getOptions()));
        } else {
            ParameterUtil.adjustToSupportedValue(userSettingValueHolder);
        }
        if (userSettingValue == userSettingValueHolder.get() || !CamLog.DEBUG) {
            return;
        }
        CamLog.m77d("Current setting value : " + key + " is adjusted, value is changed from : " + userSettingValue + " to : " + userSettingValueHolder.get());
    }

    public List<UserSettingValueHolder<?>> values() {
        ArrayList arrayList = new ArrayList();
        arrayList.add(this.mCapturingMode);
        arrayList.add(this.mWhiteBalance);
        arrayList.add(this.mWbMode);
        arrayList.add(this.mAwbLock);
        arrayList.add(this.mFocusMode);
        arrayList.add(this.mIso);
        arrayList.add(this.mFocusRange);
        arrayList.add(this.mVideoSize);
        arrayList.add(this.mVideoHdr);
        arrayList.add(this.mVideoStabilizer);
        arrayList.add(this.mVideoCodec);
        arrayList.add(this.mFps);
        arrayList.add(this.mCaptureFps);
        arrayList.add(this.mLook);
        arrayList.add(this.mShutterSpeed);
        arrayList.add(this.mMeteredManual);
        arrayList.add(this.mHistogram);
        arrayList.add(this.mIris);
        arrayList.add(this.mZoomRatio);
        arrayList.add(this.mVideoMfHdr);
        arrayList.add(this.mPeaking);
        arrayList.add(this.mPeakingColor);
        return arrayList;
    }

    public void setInt(UserSettingKey userSettingKey, int i) {
        if (C10841.$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[userSettingKey.ordinal()] != 6) {
            return;
        }
        this.mFocusRange.setInt(i);
    }

    public int getInt(UserSettingKey userSettingKey) {
        if (C10841.$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[userSettingKey.ordinal()] != 6) {
            return 0;
        }
        return this.mFocusRange.getInt();
    }

    public void setFloat(UserSettingKey userSettingKey, float f) {
        if (C10841.$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[userSettingKey.ordinal()] != 20) {
            return;
        }
        this.mZoomRatio.setFloat(f);
    }

    public float getFloat(UserSettingKey userSettingKey) {
        if (C10841.$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[userSettingKey.ordinal()] != 20) {
            return 0.0f;
        }
        return this.mZoomRatio.getFloat();
    }

    public void setExtensionValue(UserSettingKey userSettingKey, ExtensionData extensionData) {
        int i = C10841.$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[userSettingKey.ordinal()];
        if (i == 2) {
            this.mWbMode.setString(extensionData.serialize());
        } else {
            if (i != 3) {
                return;
            }
            this.mWhiteBalance.setString(extensionData.serialize());
        }
    }

    public ExtensionData getExtensionValue(UserSettingKey userSettingKey) {
        int i = C10841.$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[userSettingKey.ordinal()];
        if (i == 2) {
            return ExtensionData.deserialize(this.mWbMode.getString(), WbModeExtensionData.class);
        }
        if (i != 3) {
            return null;
        }
        return ExtensionData.deserialize(this.mWhiteBalance.getString(), WbExtensionData.class);
    }
}
