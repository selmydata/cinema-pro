package com.sonymobile.cinemapro.controller;

import androidx.core.app.NotificationCompat;
import com.sonymobile.cinemapro.CameraAccessor;
import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.CaptureFps;
import com.sonymobile.cinemapro.configuration.parameters.CapturingMode;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.configuration.parameters.ZoomRatio;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.research.ResearchUtil;
import com.sonymobile.cinemapro.setting.UserSettings;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.ZoomRatioUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.ArrayList;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ZoomController.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000J\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0011\n\u0002\u0010\u0007\n\u0002\b\n\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0010\t\n\u0002\b\u000f\u0018\u0000 22\u00020\u00012\u00020\u0002:\u00012B\r\u0012\u0006\u0010\u0003\u001a\u00020\u0004¢\u0006\u0002\u0010\u0005J\u0010\u0010\u0017\u001a\u00020\u00142\u0006\u0010\u0018\u001a\u00020\u0014H\u0002J\u0010\u0010\u0019\u001a\u00020\n2\u0006\u0010\u001a\u001a\u00020\nH\u0002J\u0018\u0010\u001b\u001a\u00020\u00142\u0006\u0010\u001c\u001a\u00020\n2\u0006\u0010\t\u001a\u00020\nH\u0002J\u0010\u0010\u001d\u001a\u00020\n2\u0006\u0010\u0018\u001a\u00020\u0014H\u0002J\u0006\u0010\b\u001a\u00020\u0007J\b\u0010\u001e\u001a\u00020\u001fH\u0016J\b\u0010 \u001a\u00020\u001fH\u0016J\b\u0010!\u001a\u00020\u001fH\u0016J\u0010\u0010\"\u001a\u00020\u001f2\u0006\u0010#\u001a\u00020$H\u0016J\b\u0010%\u001a\u00020\u001fH\u0016J\b\u0010&\u001a\u00020\u001fH\u0016J\u0010\u0010'\u001a\u00020\u001f2\u0006\u0010\u0018\u001a\u00020\u0014H\u0016J\b\u0010(\u001a\u00020\u001fH\u0002J\b\u0010)\u001a\u00020\u0007H\u0002J\u000e\u0010*\u001a\u00020\u001f2\u0006\u0010+\u001a\u00020\nJ\u0018\u0010,\u001a\u00020\u001f2\u0006\u0010-\u001a\u00020\u00142\u0006\u0010.\u001a\u00020\u0007H\u0002J\u0016\u0010/\u001a\u00020\u001f2\u0006\u00100\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0007J\u0006\u00101\u001a\u00020\u001fR\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u001b\u0010\f\u001a\u00020\r8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0010\u0010\u0011\u001a\u0004\b\u000e\u0010\u000fR\u0016\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00140\u0013X\u0082.¢\u0006\u0004\n\u0002\u0010\u0015R\u000e\u0010\u0016\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000¨\u00063"}, m89d2 = {"Lcom/sonymobile/cinemapro/controller/ZoomController;", "Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;", "Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;", "cameraAccessor", "Lcom/sonymobile/cinemapro/CameraAccessor;", "(Lcom/sonymobile/cinemapro/CameraAccessor;)V", "isRecording", "", "isZooming", "stepOfOneTick", "", "stopWhenReachEnd", "userSettings", "Lcom/sonymobile/cinemapro/setting/UserSettings;", "getUserSettings", "()Lcom/sonymobile/cinemapro/setting/UserSettings;", "userSettings$delegate", "Lkotlin/Lazy;", "zoomRatioList", "", "", "[Ljava/lang/Float;", "zoomRequestCounter", "checkZoomRatioValid", "zoomRatio", "getConvertedFpsForZoom", ProjectDataStore.ContentMetadata.FPS, "getNextZoomRatio", "currentZoomStep", "getZoomStep", "onMaxDurationReached", "", "onMaxFileSizeReached", "onRecordingFailed", "onRecordingProgressChanged", NotificationCompat.CATEGORY_PROGRESS, "", "onStartRecording", "onStopRecording", "onZoomChanged", "performZoom", "prepareZoom", "setStepOfOneTick", "step", "setZoomRatio", "value", "isApply", "startZoom", "zoomStep", "stopZoom", "Companion", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class ZoomController implements CameraAccessor.ZoomChangedListener, CameraAccessor.RecordingEventListener {
    public static final int MAX_STEP_OF_ONE_TICK = 4;
    public static final int MIN_STEP_OF_ONE_TICK = 1;
    private final CameraAccessor cameraAccessor;
    private boolean isRecording;
    private boolean isZooming;
    private int stepOfOneTick;
    private boolean stopWhenReachEnd;

    /* JADX INFO: renamed from: userSettings$delegate, reason: from kotlin metadata */
    private final Lazy userSettings;
    private Float[] zoomRatioList;
    private int zoomRequestCounter;

    @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
    public void onMaxDurationReached() {
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
    public void onMaxFileSizeReached() {
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
    public void onRecordingFailed() {
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
    public void onRecordingProgressChanged(long progress) {
    }

    public ZoomController(CameraAccessor cameraAccessor) {
        Intrinsics.checkNotNullParameter(cameraAccessor, "cameraAccessor");
        this.cameraAccessor = cameraAccessor;
        this.userSettings = LazyKt.lazy(new Function0<UserSettings>() { // from class: com.sonymobile.cinemapro.controller.ZoomController$userSettings$2
            {
                super(0);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // kotlin.jvm.functions.Function0
            public final UserSettings invoke() {
                return this.this$0.cameraAccessor.getUserSettings();
            }
        });
        cameraAccessor.registerRecordingEventListener(this);
    }

    private final UserSettings getUserSettings() {
        Object value = this.userSettings.getValue();
        Intrinsics.checkNotNullExpressionValue(value, "getValue(...)");
        return (UserSettings) value;
    }

    /* JADX INFO: renamed from: isZooming, reason: from getter */
    public final boolean getIsZooming() {
        return this.isZooming;
    }

    public final void startZoom(int zoomStep, boolean stopWhenReachEnd) {
        if (getUserSettings() == null) {
            return;
        }
        if (this.isZooming) {
            stopZoom();
        }
        if (prepareZoom()) {
            setStepOfOneTick(zoomStep);
            this.stopWhenReachEnd = stopWhenReachEnd;
            performZoom();
            this.isZooming = true;
            if (this.isRecording) {
                ResearchUtil.getInstance().recordZoomTimes();
            }
        }
    }

    public final void stopZoom() {
        this.cameraAccessor.unregisterZoomChangedListener(this);
        this.stopWhenReachEnd = false;
        this.stepOfOneTick = 0;
        this.zoomRatioList = new Float[0];
        this.isZooming = false;
        this.zoomRequestCounter = 0;
    }

    public final void setStepOfOneTick(int step) {
        if (getUserSettings() == null) {
            return;
        }
        UserSettingValue userSettingValue = getUserSettings().get(UserSettingKey.CAPTURE_FPS);
        Intrinsics.checkNotNull(userSettingValue, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.CaptureFps");
        this.stepOfOneTick = step * setStepOfOneTick$zoomStepFactor(getConvertedFpsForZoom(((CaptureFps) userSettingValue).getCaptureFpsIntValue()));
    }

    private static final int setStepOfOneTick$zoomStepFactor(int i) {
        return 120 / i;
    }

    private final boolean prepareZoom() {
        UserSettingValue userSettingValue = getUserSettings().get(UserSettingKey.CAPTURING_MODE);
        Intrinsics.checkNotNull(userSettingValue, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.CapturingMode");
        CapturingMode capturingMode = (CapturingMode) userSettingValue;
        CameraInfo.CameraId cameraId = CameraInfoUtil.getCameraId(capturingMode);
        Intrinsics.checkNotNull(cameraId);
        Float[] fArrCreateZoomRatioList = ZoomRatioUtil.createZoomRatioList(cameraId);
        this.zoomRatioList = fArrCreateZoomRatioList;
        if (fArrCreateZoomRatioList == null) {
            Intrinsics.throwUninitializedPropertyAccessException("zoomRatioList");
            fArrCreateZoomRatioList = null;
        }
        return !(fArrCreateZoomRatioList.length == 0) && PlatformCapability.isOpticalZoomSupported(CameraInfoUtil.getCameraId(capturingMode));
    }

    private final void performZoom() {
        int zoomStep = getZoomStep(checkZoomRatioValid(getUserSettings().getFloat(UserSettingKey.ZOOM_RATIO)));
        UserSettingValue userSettingValue = getUserSettings().get(UserSettingKey.CAPTURE_FPS);
        Intrinsics.checkNotNull(userSettingValue, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.CaptureFps");
        int convertedFpsForZoom = getConvertedFpsForZoom(((CaptureFps) userSettingValue).getCaptureFpsIntValue());
        if (convertedFpsForZoom == 120) {
            setZoomRatio(getNextZoomRatio(zoomStep, this.stepOfOneTick), true);
        } else {
            int i = convertedFpsForZoom == 60 ? 4 : 2;
            ArrayList arrayList = new ArrayList();
            if (1 <= i) {
                int i2 = 1;
                while (true) {
                    arrayList.add(Float.valueOf(getNextZoomRatio(zoomStep, this.stepOfOneTick * i2)));
                    if (i2 == i) {
                        break;
                    } else {
                        i2++;
                    }
                }
            }
            float[] floatArray = CollectionsKt.toFloatArray(arrayList);
            this.cameraAccessor.changeZoomRatio(floatArray, false);
            setZoomRatio(ArraysKt.last(floatArray), true);
        }
        this.cameraAccessor.registerZoomChangedListener(this);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor.ZoomChangedListener
    public void onZoomChanged(float zoomRatio) {
        float f = getUserSettings().getFloat(UserSettingKey.ZOOM_RATIO);
        int zoomStep = getZoomStep(checkZoomRatioValid(f));
        UserSettingValue userSettingValue = getUserSettings().get(UserSettingKey.CAPTURE_FPS);
        Intrinsics.checkNotNull(userSettingValue, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.CaptureFps");
        int convertedFpsForZoom = getConvertedFpsForZoom(((CaptureFps) userSettingValue).getCaptureFpsIntValue());
        float nextZoomRatio = getNextZoomRatio(zoomStep, this.stepOfOneTick);
        if (nextZoomRatio == f && this.stopWhenReachEnd) {
            stopZoom();
            return;
        }
        if (convertedFpsForZoom == 120) {
            if (this.zoomRequestCounter == 0) {
                setZoomRatio(nextZoomRatio, true);
            } else {
                setZoomRatio(nextZoomRatio, false);
            }
            this.zoomRequestCounter = (this.zoomRequestCounter + 1) % 4;
            return;
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add(Float.valueOf(nextZoomRatio));
        float[] floatArray = CollectionsKt.toFloatArray(arrayList);
        if (convertedFpsForZoom == 60) {
            if (this.zoomRequestCounter == 0) {
                this.cameraAccessor.changeZoomRatio(floatArray, false);
            } else {
                this.cameraAccessor.changeZoomRatio(floatArray, true);
            }
            this.zoomRequestCounter = (this.zoomRequestCounter + 1) % 2;
        } else {
            this.cameraAccessor.changeZoomRatio(floatArray, false);
        }
        setZoomRatio(ArraysKt.last(floatArray), true);
    }

    private final float getNextZoomRatio(int currentZoomStep, int stepOfOneTick) {
        int lastIndex = currentZoomStep + stepOfOneTick;
        Float[] fArr = this.zoomRatioList;
        Float[] fArr2 = null;
        if (fArr == null) {
            Intrinsics.throwUninitializedPropertyAccessException("zoomRatioList");
            fArr = null;
        }
        if (lastIndex > ArraysKt.getLastIndex(fArr)) {
            Float[] fArr3 = this.zoomRatioList;
            if (fArr3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("zoomRatioList");
                fArr3 = null;
            }
            lastIndex = ArraysKt.getLastIndex(fArr3);
        } else if (lastIndex < 0) {
            lastIndex = 0;
        }
        Float[] fArr4 = this.zoomRatioList;
        if (fArr4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("zoomRatioList");
        } else {
            fArr2 = fArr4;
        }
        return fArr2[lastIndex].floatValue();
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
    public void onStartRecording() {
        this.isRecording = true;
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
    public void onStopRecording() {
        this.isRecording = false;
        if (getIsZooming()) {
            stopZoom();
        }
    }

    private final float checkZoomRatioValid(float zoomRatio) {
        Float[] fArr = this.zoomRatioList;
        Float[] fArr2 = null;
        if (fArr == null) {
            Intrinsics.throwUninitializedPropertyAccessException("zoomRatioList");
            fArr = null;
        }
        float fFloatValue = ((Number) ArraysKt.first(fArr)).floatValue();
        Float[] fArr3 = this.zoomRatioList;
        if (fArr3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("zoomRatioList");
        } else {
            fArr2 = fArr3;
        }
        float fFloatValue2 = ((Number) ArraysKt.last(fArr2)).floatValue();
        if (zoomRatio > fFloatValue2 || zoomRatio < fFloatValue) {
            throw new IllegalArgumentException("zoom ratio out bound " + zoomRatio + ". with bound [" + fFloatValue + ", " + fFloatValue2 + "]");
        }
        return zoomRatio;
    }

    private final int getZoomStep(float zoomRatio) {
        Float[] fArr = this.zoomRatioList;
        if (fArr == null) {
            Intrinsics.throwUninitializedPropertyAccessException("zoomRatioList");
            fArr = null;
        }
        int iIndexOf = ArraysKt.indexOf(fArr, Float.valueOf(zoomRatio));
        return iIndexOf == -1 ? (int) ZoomRatioUtil.INSTANCE.calcZoomStep(zoomRatio) : iIndexOf;
    }

    private final void setZoomRatio(float value, boolean isApply) {
        getUserSettings().setFloat(UserSettingKey.ZOOM_RATIO, value);
        if (isApply) {
            getUserSettings().set(ZoomRatio.DUMMY_VALUE);
        }
    }

    private final int getConvertedFpsForZoom(int fps) {
        if (this.isRecording || fps <= 30) {
            return fps;
        }
        return 30;
    }
}
