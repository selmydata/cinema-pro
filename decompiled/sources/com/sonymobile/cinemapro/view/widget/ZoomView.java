package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.view.KeyEvent;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import androidx.core.app.NotificationCompat;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.CameraAccessor;
import com.sonymobile.cinemapro.KeyEventNotifier;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.CapturingMode;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.controller.ZoomController;
import com.sonymobile.cinemapro.keytranslator.KeyEventTranslator;
import com.sonymobile.cinemapro.research.ResearchUtil;
import com.sonymobile.cinemapro.research.parameters.Event;
import com.sonymobile.cinemapro.setting.UserSettings;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.ZoomRatioUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.List;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ZoomView.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000r\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\b\u0010\u0018\u00002\u00020\u00012\u00020\u00022\u00020\u0003:\u00016B\u000f\b\u0016\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006B\u0019\b\u0016\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\b¢\u0006\u0002\u0010\tB!\b\u0016\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\b\u0012\u0006\u0010\n\u001a\u00020\u000b¢\u0006\u0002\u0010\fJ\b\u0010\u001d\u001a\u00020\u001eH\u0002J\u0018\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020$H\u0002J\b\u0010%\u001a\u00020\u001cH\u0002J\u000e\u0010&\u001a\b\u0012\u0004\u0012\u00020\u001c0'H\u0002J\u001e\u0010(\u001a\u00020\u001e2\u0006\u0010)\u001a\u00020\u001a2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010J\u0018\u0010*\u001a\u00020 2\u0006\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020$H\u0002J\b\u0010+\u001a\u00020\u001eH\u0014J\u0018\u0010,\u001a\u00020 2\u0006\u0010-\u001a\u00020\"2\u0006\u0010#\u001a\u00020$H\u0016J\u0010\u0010.\u001a\u00020\u001e2\u0006\u0010/\u001a\u00020\u001cH\u0016J\u0010\u00100\u001a\u00020\u000b2\u0006\u00101\u001a\u00020\u000bH\u0002J\u0010\u00102\u001a\u00020\u001e2\u0006\u00103\u001a\u00020 H\u0016J\u0010\u00104\u001a\u00020\u000b2\u0006\u00105\u001a\u00020\u000bH\u0002R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u0012\u0010\u0011\u001a\u00060\u0012R\u00020\u0000X\u0082\u000e¢\u0006\u0002\n\u0000R\u001d\u0010\u0013\u001a\u0004\u0018\u00010\u00148BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0017\u0010\u0018\u001a\u0004\b\u0015\u0010\u0016R\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001cX\u0082\u000e¢\u0006\u0002\n\u0000¨\u00067"}, m89d2 = {"Lcom/sonymobile/cinemapro/view/widget/ZoomView;", "Landroid/widget/FrameLayout;", "Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;", "Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;", "context", "Landroid/content/Context;", "(Landroid/content/Context;)V", "attrs", "Landroid/util/AttributeSet;", "(Landroid/content/Context;Landroid/util/AttributeSet;)V", "defStyleAttr", "", "(Landroid/content/Context;Landroid/util/AttributeSet;I)V", "cameraAccessor", "Lcom/sonymobile/cinemapro/CameraAccessor;", "keyEventNotifier", "Lcom/sonymobile/cinemapro/KeyEventNotifier;", "updateFocalLengthTask", "Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;", "userSettings", "Lcom/sonymobile/cinemapro/setting/UserSettings;", "getUserSettings", "()Lcom/sonymobile/cinemapro/setting/UserSettings;", "userSettings$delegate", "Lkotlin/Lazy;", "zoomController", "Lcom/sonymobile/cinemapro/controller/ZoomController;", "zoomRatioWhenStartZoom", "", "bindListeners", "", "consumeZoomEvent", "", "keyCode", "Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;", NotificationCompat.CATEGORY_EVENT, "Landroid/view/KeyEvent;", "getCurrentZoomRatio", "getZoomRatioRange", "", "init", "controller", "notifyKeyEvent", "onFinishInflate", "onKeyEvent", "translatedKeyCode", "onZoomChanged", "currentZoomRatio", "progressToZoomStep", NotificationCompat.CATEGORY_PROGRESS, "setEnabled", "enabled", "zoomStepToProgress", "step", "UpdateFocalLengthTask", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class ZoomView extends FrameLayout implements CameraAccessor.ZoomChangedListener, KeyEventNotifier.KeyEventListener {
    private CameraAccessor cameraAccessor;
    private KeyEventNotifier keyEventNotifier;
    private UpdateFocalLengthTask updateFocalLengthTask;

    /* JADX INFO: renamed from: userSettings$delegate, reason: from kotlin metadata */
    private final Lazy userSettings;
    private ZoomController zoomController;
    private float zoomRatioWhenStartZoom;

    /* JADX INFO: compiled from: ZoomView.kt */
    @Metadata(m90k = 3, m91mv = {1, 9, 0}, m93xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[KeyEventTranslator.TranslatedKeyCode.values().length];
            try {
                iArr[KeyEventTranslator.TranslatedKeyCode.ZOOM_DOWN.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[KeyEventTranslator.TranslatedKeyCode.ZOOM_UP.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int progressToZoomStep(int progress) {
        if (81 <= progress && progress < 91) {
            return 4;
        }
        if (71 <= progress && progress < 81) {
            return 3;
        }
        if (61 <= progress && progress < 71) {
            return 2;
        }
        if (51 <= progress && progress < 61) {
            return 1;
        }
        if (41 <= progress && progress < 51) {
            return 0;
        }
        if (31 <= progress && progress < 41) {
            return -1;
        }
        if (21 > progress || progress >= 31) {
            return (11 > progress || progress >= 21) ? -4 : -3;
        }
        return -2;
    }

    private final int zoomStepToProgress(int step) {
        if (step >= 4) {
            return 90;
        }
        if (step == 3) {
            return 78;
        }
        if (step == 2) {
            return 67;
        }
        if (step == 1) {
            return 56;
        }
        if (step == 0) {
            return 45;
        }
        if (step == -1) {
            return 34;
        }
        if (step == -2) {
            return 23;
        }
        return step == -3 ? 12 : 0;
    }

    private final UserSettings getUserSettings() {
        return (UserSettings) this.userSettings.getValue();
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public ZoomView(Context context) {
        this(context, null);
        Intrinsics.checkNotNullParameter(context, "context");
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public ZoomView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
        Intrinsics.checkNotNullParameter(context, "context");
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ZoomView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        Intrinsics.checkNotNullParameter(context, "context");
        this.userSettings = LazyKt.lazy(new Function0<UserSettings>() { // from class: com.sonymobile.cinemapro.view.widget.ZoomView$userSettings$2
            {
                super(0);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // kotlin.jvm.functions.Function0
            public final UserSettings invoke() {
                CameraAccessor cameraAccessor = this.this$0.cameraAccessor;
                if (cameraAccessor != null) {
                    return cameraAccessor.getUserSettings();
                }
                return null;
            }
        });
        this.updateFocalLengthTask = new UpdateFocalLengthTask();
        FrameLayout.inflate(context, C1007R.layout.view_zoom_slider, this);
    }

    public final void init(ZoomController controller, CameraAccessor cameraAccessor, KeyEventNotifier keyEventNotifier) {
        Intrinsics.checkNotNullParameter(controller, "controller");
        Intrinsics.checkNotNullParameter(cameraAccessor, "cameraAccessor");
        Intrinsics.checkNotNullParameter(keyEventNotifier, "keyEventNotifier");
        this.zoomController = controller;
        this.cameraAccessor = cameraAccessor;
        this.keyEventNotifier = keyEventNotifier;
    }

    @Override // android.view.View
    public void setEnabled(boolean enabled) {
        super.setEnabled(enabled);
        if (enabled) {
            CameraAccessor cameraAccessor = this.cameraAccessor;
            if (cameraAccessor != null) {
                cameraAccessor.registerZoomChangedListener(this);
            }
            KeyEventNotifier keyEventNotifier = this.keyEventNotifier;
            if (keyEventNotifier != null) {
                keyEventNotifier.registerKeyEventListener(this);
                return;
            }
            return;
        }
        CameraAccessor cameraAccessor2 = this.cameraAccessor;
        if (cameraAccessor2 != null) {
            cameraAccessor2.unregisterZoomChangedListener(this);
        }
        KeyEventNotifier keyEventNotifier2 = this.keyEventNotifier;
        if (keyEventNotifier2 != null) {
            keyEventNotifier2.unregisterKeyEventListener(this);
        }
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        if (getResources().getDisplayMetrics().densityDpi <= DisplayMetrics.DENSITY_DEVICE_STABLE) {
            setTranslationY((-1) * getResources().getDimension(C1007R.dimen.cinema_pro_zoom_translation_y_default_size));
        }
        findViewById(C1007R.id.zm_slider_tele).bringToFront();
        findViewById(C1007R.id.zm_slider_wide).bringToFront();
        findViewById(C1007R.id.zoom_slider_container).setContentDescription(getContext().getString(C1007R.string.cinema_rec_accessibility_zoom_slider_txt) + ", " + getContext().getString(C1007R.string.cinema_rec_accessibility_zoom_slider_description_txt));
        findViewById(C1007R.id.zm_slider_tele).setContentDescription(getContext().getString(C1007R.string.cinema_rec_accessibility_zoom_slider_t_txt) + ", " + getContext().getString(C1007R.string.cinema_rec_accessibility_zoom_slider_t_description_txt));
        findViewById(C1007R.id.zm_slider_wide).setContentDescription(getContext().getString(C1007R.string.cinema_rec_accessibility_zoom_slider_w_txt) + ", " + getContext().getString(C1007R.string.cinema_rec_accessibility_zoom_slider_w_description_txt));
        bindListeners();
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor.ZoomChangedListener
    public void onZoomChanged(float currentZoomRatio) {
        if (getUserSettings() == null) {
            return;
        }
        UserSettings userSettings = getUserSettings();
        UserSettingValue userSettingValue = userSettings != null ? userSettings.get(UserSettingKey.CAPTURING_MODE) : null;
        Intrinsics.checkNotNull(userSettingValue, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.CapturingMode");
        int iCalcFocalLength = ZoomRatioUtil.calcFocalLength((CapturingMode) userSettingValue, currentZoomRatio);
        if (iCalcFocalLength == Integer.MAX_VALUE || iCalcFocalLength == this.updateFocalLengthTask.getFocalLength()) {
            return;
        }
        removeCallbacks(this.updateFocalLengthTask);
        this.updateFocalLengthTask.setFocalLength(iCalcFocalLength);
        post(this.updateFocalLengthTask);
    }

    private final void bindListeners() {
        ((SeekBar) findViewById(C1007R.id.zoom_slider)).setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.sonymobile.cinemapro.view.widget.ZoomView.bindListeners.1
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
                Intrinsics.checkNotNullParameter(seekBar, "seekBar");
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                ZoomController zoomController;
                Intrinsics.checkNotNullParameter(seekBar, "seekBar");
                if (!fromUser || (zoomController = ZoomView.this.zoomController) == null) {
                    return;
                }
                ZoomView zoomView = ZoomView.this;
                if (zoomController.getIsZooming() || 41 > progress || progress >= 51) {
                    int iProgressToZoomStep = zoomView.progressToZoomStep(progress);
                    if (!zoomController.getIsZooming()) {
                        zoomView.zoomRatioWhenStartZoom = zoomView.getCurrentZoomRatio();
                        zoomController.startZoom(iProgressToZoomStep, false);
                    } else {
                        zoomController.setStepOfOneTick(iProgressToZoomStep);
                    }
                }
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                Intrinsics.checkNotNullParameter(seekBar, "seekBar");
                ZoomController zoomController = ZoomView.this.zoomController;
                if (zoomController != null) {
                    zoomController.stopZoom();
                }
                seekBar.setProgress(seekBar.getMax() / 2, true);
                ResearchUtil.getInstance().sendZoomChangeEvent(Event.Zoom.ZOOM.toString(), ZoomView.this.zoomRatioWhenStartZoom, ZoomView.this.getCurrentZoomRatio(), Event.ChangeLocation.ZOOM_SLIDER);
            }
        });
        findViewById(C1007R.id.zm_slider_tele).setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.widget.ZoomView$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ZoomView.bindListeners$lambda$0(this.f$0, view);
            }
        });
        findViewById(C1007R.id.zm_slider_wide).setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.widget.ZoomView$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ZoomView.bindListeners$lambda$1(this.f$0, view);
            }
        });
        ((SeekBar) findViewById(C1007R.id.zoom_slider)).setOnKeyListener(new View.OnKeyListener() { // from class: com.sonymobile.cinemapro.view.widget.ZoomView$$ExternalSyntheticLambda2
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return ZoomView.bindListeners$lambda$2(this.f$0, view, i, keyEvent);
            }
        });
        ((SeekBar) findViewById(C1007R.id.zoom_slider)).setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.sonymobile.cinemapro.view.widget.ZoomView$$ExternalSyntheticLambda3
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                ZoomView.bindListeners$lambda$3(this.f$0, view, z);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void bindListeners$lambda$0(ZoomView this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        ZoomController zoomController = this$0.zoomController;
        if (zoomController != null) {
            zoomController.startZoom(4, true);
        }
        ResearchUtil.getInstance().sendZoomChangeEvent(Event.Zoom.ZOOM.toString(), this$0.getCurrentZoomRatio(), CollectionsKt.maxOrThrow((Iterable<Double>) this$0.getZoomRatioRange()), Event.ChangeLocation.T_W_BUTTON);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void bindListeners$lambda$1(ZoomView this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        ZoomController zoomController = this$0.zoomController;
        if (zoomController != null) {
            zoomController.startZoom(-4, true);
        }
        ResearchUtil.getInstance().sendZoomChangeEvent(Event.Zoom.ZOOM.toString(), this$0.getCurrentZoomRatio(), CollectionsKt.minOrThrow((Iterable<Double>) this$0.getZoomRatioRange()), Event.ChangeLocation.T_W_BUTTON);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean bindListeners$lambda$2(ZoomView this$0, View view, int i, KeyEvent keyEvent) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        if ((view instanceof DragOnlySeekBar) && keyEvent.getAction() == 0) {
            switch (i) {
                case 19:
                    DragOnlySeekBar dragOnlySeekBar = (DragOnlySeekBar) view;
                    int iZoomStepToProgress = this$0.zoomStepToProgress(this$0.progressToZoomStep(dragOnlySeekBar.getProgress()) + 1);
                    if (dragOnlySeekBar.getProgress() != iZoomStepToProgress) {
                        dragOnlySeekBar.setProgress(iZoomStepToProgress, true);
                        dragOnlySeekBar.setPressed(true);
                        ZoomController zoomController = this$0.zoomController;
                        if (zoomController != null) {
                            zoomController.setStepOfOneTick(this$0.progressToZoomStep(iZoomStepToProgress));
                        }
                    }
                    return true;
                case 20:
                    DragOnlySeekBar dragOnlySeekBar2 = (DragOnlySeekBar) view;
                    int iZoomStepToProgress2 = this$0.zoomStepToProgress(this$0.progressToZoomStep(dragOnlySeekBar2.getProgress()) - 1);
                    if (dragOnlySeekBar2.getProgress() != iZoomStepToProgress2) {
                        dragOnlySeekBar2.setProgress(iZoomStepToProgress2, true);
                        dragOnlySeekBar2.setPressed(true);
                        ZoomController zoomController2 = this$0.zoomController;
                        if (zoomController2 != null) {
                            zoomController2.setStepOfOneTick(this$0.progressToZoomStep(iZoomStepToProgress2));
                        }
                    }
                    return true;
                case 21:
                    this$0.findViewById(C1007R.id.zm_slider_tele).requestFocus();
                    ((DragOnlySeekBar) view).setPressed(false);
                    return true;
                case 22:
                    this$0.findViewById(C1007R.id.zm_slider_wide).requestFocus();
                    ((DragOnlySeekBar) view).setPressed(false);
                    return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void bindListeners$lambda$3(ZoomView this$0, View view, boolean z) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        if (z) {
            ZoomController zoomController = this$0.zoomController;
            if (zoomController != null) {
                zoomController.startZoom(0, false);
                return;
            }
            return;
        }
        ZoomController zoomController2 = this$0.zoomController;
        if (zoomController2 != null) {
            zoomController2.stopZoom();
        }
        if (view instanceof SeekBar) {
            SeekBar seekBar = (SeekBar) view;
            seekBar.setProgress(seekBar.getMax() / 2, true);
            seekBar.setPressed(false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final float getCurrentZoomRatio() {
        UserSettings userSettings = getUserSettings();
        if (userSettings != null) {
            return userSettings.getFloat(UserSettingKey.ZOOM_RATIO);
        }
        return 0.0f;
    }

    private final List<Float> getZoomRatioRange() {
        UserSettings userSettings = getUserSettings();
        UserSettingValue userSettingValue = userSettings != null ? userSettings.get(UserSettingKey.LENS) : null;
        Intrinsics.checkNotNull(userSettingValue, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.Lens");
        CapturingMode capturingMode = ((Lens) userSettingValue).getCapturingMode();
        Intrinsics.checkNotNullExpressionValue(capturingMode, "getCapturingMode(...)");
        List<Float> opticalZoomRatioRange = PlatformCapability.getOpticalZoomRatioRange(CameraInfoUtil.getCameraId(capturingMode));
        Intrinsics.checkNotNullExpressionValue(opticalZoomRatioRange, "getOpticalZoomRatioRange(...)");
        return opticalZoomRatioRange;
    }

    @Override // com.sonymobile.cinemapro.KeyEventNotifier.KeyEventListener
    public boolean onKeyEvent(KeyEventTranslator.TranslatedKeyCode translatedKeyCode, KeyEvent event) {
        Intrinsics.checkNotNullParameter(translatedKeyCode, "translatedKeyCode");
        Intrinsics.checkNotNullParameter(event, "event");
        CameraAccessor cameraAccessor = this.cameraAccessor;
        if (cameraAccessor == null || !cameraAccessor.isPreviewStateReady()) {
            return false;
        }
        return notifyKeyEvent(translatedKeyCode, event);
    }

    private final boolean notifyKeyEvent(KeyEventTranslator.TranslatedKeyCode keyCode, KeyEvent event) {
        int i = WhenMappings.$EnumSwitchMapping$0[keyCode.ordinal()];
        if (i == 1 || i == 2) {
            return consumeZoomEvent(keyCode, event);
        }
        return false;
    }

    private final boolean consumeZoomEvent(KeyEventTranslator.TranslatedKeyCode keyCode, KeyEvent event) {
        ZoomController zoomController = this.zoomController;
        if (zoomController == null) {
            return false;
        }
        if (event.getAction() == 0) {
            if (event.getRepeatCount() == 0) {
                int i = WhenMappings.$EnumSwitchMapping$0[keyCode.ordinal()];
                if (i == 1) {
                    this.zoomRatioWhenStartZoom = getCurrentZoomRatio();
                    zoomController.startZoom(-1, false);
                } else if (i == 2) {
                    this.zoomRatioWhenStartZoom = getCurrentZoomRatio();
                    zoomController.startZoom(1, false);
                }
            }
        } else {
            zoomController.stopZoom();
            ResearchUtil.getInstance().sendZoomChangeEvent(Event.Zoom.ZOOM.toString(), this.zoomRatioWhenStartZoom, getCurrentZoomRatio(), Event.ChangeLocation.VOLUME_KEY);
        }
        return true;
    }

    /* JADX INFO: compiled from: ZoomView.kt */
    @Metadata(m88d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\b\u0086\u0004\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\t\u001a\u00020\nH\u0016R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\b¨\u0006\u000b"}, m89d2 = {"Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;", "Ljava/lang/Runnable;", "(Lcom/sonymobile/cinemapro/view/widget/ZoomView;)V", "focalLength", "", "getFocalLength", "()I", "setFocalLength", "(I)V", "run", "", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public final class UpdateFocalLengthTask implements Runnable {
        private int focalLength;

        public UpdateFocalLengthTask() {
        }

        public final int getFocalLength() {
            return this.focalLength;
        }

        public final void setFocalLength(int i) {
            this.focalLength = i;
        }

        @Override // java.lang.Runnable
        public void run() {
            ((TextView) ZoomView.this.findViewById(C1007R.id.focal_length_text_value)).setText(String.valueOf(this.focalLength));
            ZoomView.this.findViewById(C1007R.id.focal_length_indicator).setContentDescription(ZoomView.this.getContext().getString(C1007R.string.cinema_rec_accessibility_focal_length_txt, Integer.valueOf(this.focalLength)));
        }
    }
}
