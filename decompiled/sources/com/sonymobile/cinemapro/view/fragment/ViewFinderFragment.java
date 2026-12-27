package com.sonymobile.cinemapro.view.fragment;

import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.content.res.Resources;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.util.Size;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Animation;
import android.view.animation.ScaleAnimation;
import android.widget.FrameLayout;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.view.ViewCompat;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;
import com.sonymobile.cameracommon.evf.Evf;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.CameraAccessor;
import com.sonymobile.cinemapro.KeyEventNotifier;
import com.sonymobile.cinemapro.Messageable;
import com.sonymobile.cinemapro.PreviewRequestable;
import com.sonymobile.cinemapro.SystemEventNotifier;
import com.sonymobile.cinemapro.UpdateDisplayMonitor;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.PerfLog;
import com.sonymobile.cinemapro.common.util.project.ProjectInfo;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.CapturingMode;
import com.sonymobile.cinemapro.configuration.parameters.FocusRange;
import com.sonymobile.cinemapro.configuration.parameters.Histogram;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.configuration.parameters.MeteredManual;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.controller.ZoomController;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.setting.CinemaSettingKeys;
import com.sonymobile.cinemapro.setting.CinemaSettings;
import com.sonymobile.cinemapro.setting.UserSettings;
import com.sonymobile.cinemapro.setting.parameters.Disp;
import com.sonymobile.cinemapro.setting.parameters.FrameLine;
import com.sonymobile.cinemapro.setting.parameters.GridLine;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import com.sonymobile.cinemapro.view.toast.ToastView;
import com.sonymobile.cinemapro.view.widget.FrameLineView;
import com.sonymobile.cinemapro.view.widget.GridLineView;
import com.sonymobile.cinemapro.view.widget.HistogramView;
import com.sonymobile.cinemapro.view.widget.MeteredManualView;
import com.sonymobile.cinemapro.view.widget.TouchAutoFocusView;
import com.sonymobile.cinemapro.view.widget.ZoomView;

/* JADX INFO: loaded from: classes.dex */
public class ViewFinderFragment extends Fragment implements PreviewRequestable.PreviewRequestListener {
    private static final String TAG = "ViewFinder";
    public static final int TRANSITION_ANIMATION_DURATION_MILLIS = 500;
    private Animation mAnimation;
    private CameraAccessor mCameraAccessor;
    private KeyEventNotifier mKeyEventNotifier;
    private Messageable mMessage;
    private PreviewRequestable mPreviewRequestable;
    private SystemEventNotifier mSystemEventNotifier;
    private ToastView mToastView;
    private UpdateDisplayMonitor mUpdateDisplayMonitor;
    private UserSettings mUserSettings;
    private ZoomController mZoomController;
    private Evf mEvf = null;
    private final Evf.LifeCycleCallback mEvfLifeCycleCallback = new EvfLifeCycleCallback();
    private final SystemEventListenerImpl mSystemEventListener = new SystemEventListenerImpl();
    private final SettingValueChangedListenerImpl mSettingValueChangedListener = new SettingValueChangedListenerImpl();
    private final SwitchCameraListenerImpl mSwitchCameraListener = new SwitchCameraListenerImpl();
    private final ToastRequestListenerImpl mRequestToastListener = new ToastRequestListenerImpl();
    private final CinemaSettingChangedListenerImpl mCinemaSettingChangedListener = new CinemaSettingChangedListenerImpl();
    private final WbCustomPrepareStateChangedListenerImpl mWbCustomPrepareStateChangedListener = new WbCustomPrepareStateChangedListenerImpl();
    private final CaptureSessionListenerImpl mCaptureSessionListenerImpl = new CaptureSessionListenerImpl();
    private final Handler mMainHandler = new Handler(Looper.getMainLooper());
    private boolean mIsScaleUpCompleted = false;
    private final Handler mHandler = new Handler(Looper.getMainLooper());
    private volatile boolean mIsWbCustomPrepared = false;
    private volatile boolean mIsRecording = false;
    private final RecordingEventListenerImpl mRecordingEventListener = new RecordingEventListenerImpl();
    private final Runnable mCheckEvfPreparationTask = new Runnable() { // from class: com.sonymobile.cinemapro.view.fragment.ViewFinderFragment.6
        @Override // java.lang.Runnable
        public void run() {
            if (ViewFinderFragment.this.isEvfPrepared()) {
                ViewFinderFragment.this.notifyOnEvfPrepared();
            }
        }
    };

    public static ViewFinderFragment newInstance() {
        return new ViewFinderFragment();
    }

    private static void logPerformance(String str) {
        Log.e("TraceLog", "[PERFORMANCE] [TIME = " + System.currentTimeMillis() + "] [ViewFinder] [" + Thread.currentThread().getName() + " : " + str + "]");
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        FragmentActivity activity = getActivity();
        if (activity instanceof CameraAccessor) {
            this.mCameraAccessor = (CameraAccessor) activity;
            this.mRecordingEventListener.setFragment(this);
            this.mCameraAccessor.registerRecordingEventListener(this.mRecordingEventListener);
            this.mSettingValueChangedListener.setFragment(this);
            this.mSwitchCameraListener.setFragment(this);
            this.mCameraAccessor.registerSettingValueChangedListener(this.mSettingValueChangedListener);
            this.mCameraAccessor.registerSwitchCameraListener(this.mSwitchCameraListener);
            this.mCameraAccessor.registerWbCustomPrepareStateChangedListener(this.mWbCustomPrepareStateChangedListener);
            this.mCameraAccessor.registerCaptureSessionListener(this.mCaptureSessionListenerImpl);
        }
        if (activity instanceof SystemEventNotifier) {
            this.mSystemEventNotifier = (SystemEventNotifier) activity;
            this.mSystemEventListener.setFragment(this);
            this.mSystemEventNotifier.registerSystemEventListener(this.mSystemEventListener);
        }
        if (activity instanceof PreviewRequestable) {
            PreviewRequestable previewRequestable = (PreviewRequestable) activity;
            this.mPreviewRequestable = previewRequestable;
            previewRequestable.setPreviewRequestListener(this);
        }
        if (activity instanceof Messageable) {
            this.mMessage = (Messageable) activity;
            this.mRequestToastListener.setFragment(this);
            this.mMessage.setRequestToastListener(this.mRequestToastListener);
        }
        if (activity instanceof KeyEventNotifier) {
            this.mKeyEventNotifier = (KeyEventNotifier) activity;
        }
        View viewInflate = layoutInflater.inflate(C1007R.layout.fragment_view_finder, viewGroup, false);
        ViewGroup viewGroup2 = (ViewGroup) viewInflate.findViewById(C1007R.id.surface_container);
        CinemaSettings.getInstance().registerCinemaSettingChangedListener(this.mCinemaSettingChangedListener, this.mHandler);
        if (activity instanceof UpdateDisplayMonitor) {
            UpdateDisplayMonitor updateDisplayMonitor = (UpdateDisplayMonitor) activity;
            this.mUpdateDisplayMonitor = updateDisplayMonitor;
            updateDisplayMonitor.registerUpdateDisplayListener((UpdateDisplayMonitor.UpdateDisplayListener) viewInflate.findViewById(C1007R.id.metered_manual_view));
            this.mUpdateDisplayMonitor.registerUpdateDisplayListener((UpdateDisplayMonitor.UpdateDisplayListener) viewInflate.findViewById(C1007R.id.histogram_view));
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("new Evf : E");
        }
        this.mEvf = Evf.EvfFactory.generate();
        if (CamLog.DEBUG) {
            CamLog.m77d("new Evf : X");
        }
        this.mEvf.setLifeCycleCallback(this.mEvfLifeCycleCallback);
        this.mEvf.onCreate(activity);
        if (CamLog.DEBUG) {
            CamLog.m77d("addView(Evf) : E");
        }
        viewGroup2.addView(this.mEvf.asView());
        if (CamLog.DEBUG) {
            CamLog.m77d("addView(Evf) : X");
        }
        ((MeteredManualView) viewInflate.findViewById(C1007R.id.metered_manual_view)).setCameraAccessor(this.mCameraAccessor);
        ((HistogramView) viewInflate.findViewById(C1007R.id.histogram_view)).setCameraAccessor(this.mCameraAccessor);
        this.mZoomController = new ZoomController(this.mCameraAccessor);
        ((ZoomView) viewInflate.findViewById(C1007R.id.zoom_slider_view)).init(this.mZoomController, this.mCameraAccessor, this.mKeyEventNotifier);
        return viewInflate;
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        CameraAccessor cameraAccessor = this.mCameraAccessor;
        if (cameraAccessor != null) {
            this.mUserSettings = cameraAccessor.getUserSettings();
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        Evf evf = this.mEvf;
        if (evf != null) {
            evf.onResume();
        }
        switchTouchAutoFocusView();
        updateDispItem(this.mIsRecording);
    }

    @Override // androidx.fragment.app.Fragment
    public void onPause() {
        super.onPause();
        disableTouchAutoFocusView();
        Animation animation = this.mAnimation;
        if (animation != null) {
            if (!this.mIsScaleUpCompleted) {
                animation.cancel();
                this.mAnimation.setAnimationListener(null);
                this.mAnimation = null;
                transitionFrame(false);
            }
        } else if (this.mIsScaleUpCompleted) {
            startAnimation(false, new Runnable() { // from class: com.sonymobile.cinemapro.view.fragment.ViewFinderFragment.1
                @Override // java.lang.Runnable
                public void run() {
                    ViewFinderFragment.this.transitionFrame(false);
                }
            }, 0);
        }
        Evf evf = this.mEvf;
        if (evf != null) {
            evf.onPause();
        }
        ToastView toastView = this.mToastView;
        if (toastView != null) {
            toastView.hide();
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroyView() {
        super.onDestroyView();
        Evf evf = this.mEvf;
        if (evf != null) {
            evf.setLifeCycleCallback(null);
            removeSurface();
            this.mEvf.onDestroy();
            this.mEvf = null;
        }
        PreviewRequestable previewRequestable = this.mPreviewRequestable;
        if (previewRequestable != null) {
            previewRequestable.setPreviewRequestListener(null);
            this.mPreviewRequestable = null;
        }
        if (this.mSystemEventNotifier != null) {
            this.mSystemEventListener.setFragment(null);
            this.mSystemEventNotifier.unregisterSystemEventListener(this.mSystemEventListener);
            this.mSystemEventNotifier = null;
        }
        this.mSettingValueChangedListener.setFragment(null);
        CameraAccessor cameraAccessor = this.mCameraAccessor;
        if (cameraAccessor != null) {
            cameraAccessor.unregisterSettingValueChangedListener(this.mSettingValueChangedListener);
        }
        this.mSwitchCameraListener.setFragment(null);
        CameraAccessor cameraAccessor2 = this.mCameraAccessor;
        if (cameraAccessor2 != null) {
            cameraAccessor2.unregisterSwitchCameraListener(this.mSwitchCameraListener);
        }
        this.mRequestToastListener.setFragment(null);
        Messageable messageable = this.mMessage;
        if (messageable != null) {
            messageable.setRequestToastListener(null);
            this.mMessage = null;
        }
        CameraAccessor cameraAccessor3 = this.mCameraAccessor;
        if (cameraAccessor3 != null) {
            cameraAccessor3.unregisterWbCustomPrepareStateChangedListener(this.mWbCustomPrepareStateChangedListener);
        }
        CameraAccessor cameraAccessor4 = this.mCameraAccessor;
        if (cameraAccessor4 != null) {
            cameraAccessor4.unregisterCaptureSessionListener(this.mCaptureSessionListenerImpl);
        }
        if (this.mUpdateDisplayMonitor != null) {
            View view = getView();
            if (view != null) {
                this.mUpdateDisplayMonitor.unregisterUpdateDisplayListener((UpdateDisplayMonitor.UpdateDisplayListener) view.findViewById(C1007R.id.metered_manual_view));
                this.mUpdateDisplayMonitor.unregisterUpdateDisplayListener((UpdateDisplayMonitor.UpdateDisplayListener) view.findViewById(C1007R.id.histogram_view));
            }
            this.mUpdateDisplayMonitor = null;
        }
        CinemaSettings.getInstance().unregisterCinemaSettingChangedListener(this.mCinemaSettingChangedListener);
        this.mCameraAccessor = null;
        this.mZoomController = null;
        this.mKeyEventNotifier = null;
    }

    @Override // com.sonymobile.cinemapro.PreviewRequestable.PreviewRequestListener
    public void onResizeEvfScopeRequested(Rect rect) {
        if (!resizeEvfScope(rect)) {
            notifyOnEvfPrepared();
        }
        showSurface();
    }

    @Override // com.sonymobile.cinemapro.PreviewRequestable.PreviewRequestListener
    public void onShowSurfaceRequested() {
        showSurface();
    }

    @Override // com.sonymobile.cinemapro.PreviewRequestable.PreviewRequestListener
    public void onHideSurfaceRequested() {
        hideSurface();
    }

    @Override // com.sonymobile.cinemapro.PreviewRequestable.PreviewRequestListener
    public void onShowBlackScreenRequested() {
        View view = getView();
        if (view != null) {
            view.findViewById(C1007R.id.view_finder_overlay).setBackgroundColor(ViewCompat.MEASURED_STATE_MASK);
        }
        if (this.mCameraAccessor == null || ((HistogramView) getView().findViewById(C1007R.id.histogram_view)).getVisibility() != 0) {
            return;
        }
        this.mCameraAccessor.requestStopHistogramMonitoring();
    }

    @Override // com.sonymobile.cinemapro.PreviewRequestable.PreviewRequestListener
    public void onHideBlackScreenRequested() {
        View view = getView();
        if (view != null) {
            view.findViewById(C1007R.id.view_finder_overlay).setBackgroundColor(0);
        }
        if (this.mCameraAccessor == null || ((HistogramView) getView().findViewById(C1007R.id.histogram_view)).getVisibility() != 0) {
            return;
        }
        this.mCameraAccessor.requestStartHistogramMonitoring();
    }

    @Override // com.sonymobile.cinemapro.PreviewRequestable.PreviewRequestListener
    public void onCheckEvfPreparationRetryingRequested() {
        retryToCheckEvfPreparationDelayed();
    }

    @Override // com.sonymobile.cinemapro.PreviewRequestable.PreviewRequestListener
    public void onScaleUpAnimationRequested(final ProjectInfo projectInfo) {
        if (this.mCameraAccessor == null) {
            return;
        }
        startAnimation(true, new Runnable() { // from class: com.sonymobile.cinemapro.view.fragment.ViewFinderFragment.2
            @Override // java.lang.Runnable
            public void run() {
                ViewFinderFragment.this.mCameraAccessor.requestStartRecording(projectInfo);
            }
        });
    }

    @Override // com.sonymobile.cinemapro.PreviewRequestable.PreviewRequestListener
    public void onScaleDownAnimationRequested() {
        startAnimation(false, new Runnable() { // from class: com.sonymobile.cinemapro.view.fragment.ViewFinderFragment.3
            @Override // java.lang.Runnable
            public void run() {
                ViewFinderFragment.this.transitionFrame(false);
            }
        });
    }

    private boolean resizeEvfScope(Rect rect) {
        Size surfaceSize = this.mEvf.getSurfaceSize();
        if (surfaceSize != null && surfaceSize.equals(new Size(rect.width(), rect.height()))) {
            CamLog.m77d("invoke: surfaceSize: " + rect.toShortString() + "; Skipped because given size equals current size");
            return false;
        }
        this.mEvf.asView().setLayoutParams(new FrameLayout.LayoutParams(-1, -1, 8388659));
        this.mEvf.setFixedSurfaceSize(rect.width(), rect.height());
        return true;
    }

    private void showSurface() {
        Evf evf = this.mEvf;
        if (evf == null || evf.isShown()) {
            return;
        }
        this.mEvf.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hideSurface() {
        Evf evf = this.mEvf;
        if (evf == null || !evf.isShown()) {
            return;
        }
        this.mEvf.hide();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void notifyOnEvfPrepared() {
        if (!this.mEvf.asSurface().isValid()) {
            CamLog.m77d("notifyOnEvfPrepared : Evf does not hold a physical surface yet.");
            return;
        }
        PreviewRequestable previewRequestable = this.mPreviewRequestable;
        if (previewRequestable != null) {
            previewRequestable.notifyOnEvfPrepared(this.mEvf);
        }
        if (getView() != null) {
            ((TouchAutoFocusView) getView().findViewById(C1007R.id.touch_auto_focus_view)).setPreviewSize(this.mEvf.asView().getMeasuredWidth(), this.mEvf.asView().getMeasuredHeight());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void notifyOnEvfFinalized() {
        PreviewRequestable previewRequestable = this.mPreviewRequestable;
        if (previewRequestable != null) {
            previewRequestable.notifyOnEvfFinalized();
        }
    }

    private void removeSurface() {
        if (getView() == null || this.mEvf == null) {
            return;
        }
        ViewGroup viewGroup = (ViewGroup) getView().findViewById(C1007R.id.surface_container);
        View viewAsView = this.mEvf.asView();
        if (viewGroup == null || viewAsView == null) {
            return;
        }
        viewGroup.removeView(viewAsView);
    }

    private void retryToCheckEvfPreparationDelayed() {
        cancelCheckEvfPreparationTask();
        this.mMainHandler.postDelayed(this.mCheckEvfPreparationTask, 100L);
    }

    private void cancelCheckEvfPreparationTask() {
        this.mMainHandler.removeCallbacks(this.mCheckEvfPreparationTask);
    }

    private void startAnimation(boolean z, Runnable runnable) {
        startAnimation(z, runnable, 500);
    }

    private void startAnimation(final boolean z, final Runnable runnable, int i) {
        PropertyValuesHolder propertyValuesHolderOfFloat;
        PropertyValuesHolder propertyValuesHolderOfFloat2;
        Animation animation = this.mAnimation;
        if (animation != null && animation.hasStarted()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("already start animation");
                return;
            }
            return;
        }
        Animation.AnimationListener animationListener = new Animation.AnimationListener() { // from class: com.sonymobile.cinemapro.view.fragment.ViewFinderFragment.4
            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationRepeat(Animation animation2) {
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationStart(Animation animation2) {
                ViewFinderFragment.this.updateDispItem(z);
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationEnd(Animation animation2) {
                Runnable runnable2 = runnable;
                if (runnable2 != null) {
                    runnable2.run();
                }
                ViewFinderFragment.this.mIsScaleUpCompleted = z;
                ViewFinderFragment.this.mAnimation = null;
                ViewFinderFragment.this.updateDispItem(z);
            }
        };
        View viewFindViewById = getActivity().findViewById(C1007R.id.surface_container);
        View viewFindViewById2 = getActivity().findViewById(C1007R.id.surface_container_recording);
        if (viewFindViewById.getMeasuredWidth() <= 0 || viewFindViewById.getMeasuredHeight() <= 0) {
            runnable.run();
            return;
        }
        float measuredWidth = viewFindViewById2.getMeasuredWidth() / viewFindViewById.getMeasuredWidth();
        float measuredHeight = viewFindViewById2.getMeasuredHeight() / viewFindViewById.getMeasuredHeight();
        View viewFindViewById3 = getActivity().findViewById(C1007R.id.view_finder_overlay);
        if (z) {
            propertyValuesHolderOfFloat = PropertyValuesHolder.ofFloat("scaleX", 1.0f, measuredWidth);
            propertyValuesHolderOfFloat2 = PropertyValuesHolder.ofFloat("scaleY", 1.0f, measuredHeight);
            viewFindViewById3.setPivotX(1.0f);
            viewFindViewById3.setPivotY(1.0f);
            this.mAnimation = new ScaleAnimation(1.0f, measuredWidth, 1.0f, measuredHeight);
        } else {
            propertyValuesHolderOfFloat = PropertyValuesHolder.ofFloat("scaleX", measuredWidth, 1.0f);
            propertyValuesHolderOfFloat2 = PropertyValuesHolder.ofFloat("scaleY", measuredHeight, 1.0f);
            viewFindViewById3.setPivotX(measuredWidth);
            viewFindViewById3.setPivotY(measuredHeight);
            this.mAnimation = new ScaleAnimation(measuredWidth, 1.0f, measuredHeight, 1.0f);
        }
        long j = i;
        this.mAnimation.setDuration(j);
        this.mAnimation.setFillAfter(true);
        this.mAnimation.setRepeatCount(0);
        this.mAnimation.setAnimationListener(animationListener);
        getActivity().findViewById(C1007R.id.surface_container).startAnimation(this.mAnimation);
        ObjectAnimator objectAnimatorOfPropertyValuesHolder = ObjectAnimator.ofPropertyValuesHolder(viewFindViewById3, propertyValuesHolderOfFloat, propertyValuesHolderOfFloat2);
        objectAnimatorOfPropertyValuesHolder.setDuration(j);
        objectAnimatorOfPropertyValuesHolder.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void transitionFrame(boolean z) {
        this.mIsRecording = z;
        FragmentManager fragmentManager = getFragmentManager();
        FragmentTransaction fragmentTransactionBeginTransaction = fragmentManager.beginTransaction();
        Fragment fragmentFindFragmentByTag = fragmentManager.findFragmentByTag("ControlFrameFragment");
        if (!z) {
            fragmentManager.popBackStack();
            if (fragmentFindFragmentByTag != null) {
                fragmentTransactionBeginTransaction.show(fragmentFindFragmentByTag).commitAllowingStateLoss();
                return;
            }
            return;
        }
        if (fragmentFindFragmentByTag != null) {
            fragmentTransactionBeginTransaction.replace(C1007R.id.control_frame, new RecordingFrameFragment());
            fragmentTransactionBeginTransaction.addToBackStack(null);
            fragmentTransactionBeginTransaction.commit();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void switchTouchAutoFocusView() {
        FocusRange focusRange = (FocusRange) this.mUserSettings.get(UserSettingKey.FOCUS_RANGE);
        CapturingMode capturingMode = (CapturingMode) this.mUserSettings.get(UserSettingKey.CAPTURING_MODE);
        if (focusRange == FocusRange.AF && PlatformCapability.isFocusSupported(CameraInfoUtil.getCameraId(capturingMode))) {
            enableTouchAutoFocusView();
        } else {
            disableTouchAutoFocusView();
        }
    }

    private void enableTouchAutoFocusView() {
        View view = getView();
        if (view == null) {
            return;
        }
        TouchAutoFocusView touchAutoFocusView = (TouchAutoFocusView) view.findViewById(C1007R.id.touch_auto_focus_view);
        touchAutoFocusView.setVisibility(0);
        touchAutoFocusView.setCallback(null);
        touchAutoFocusView.setCallback(new TouchAutoFocusView.PreviewTouchListener() { // from class: com.sonymobile.cinemapro.view.fragment.ViewFinderFragment.5
            @Override // com.sonymobile.cinemapro.view.widget.TouchAutoFocusView.PreviewTouchListener
            public void onTouch(Rect rect) {
                if (rect == null) {
                    ViewFinderFragment.this.mCameraAccessor.requestClearFocus();
                } else {
                    ViewFinderFragment.this.mCameraAccessor.requestNotifyTouchedPosition(rect);
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void disableTouchAutoFocusView() {
        View view = getView();
        if (view == null) {
            return;
        }
        TouchAutoFocusView touchAutoFocusView = (TouchAutoFocusView) view.findViewById(C1007R.id.touch_auto_focus_view);
        touchAutoFocusView.setVisibility(8);
        touchAutoFocusView.setCallback(null);
        touchAutoFocusView.removeChild();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showToast(ToastView.MessageType messageType) {
        if (this.mToastView == null) {
            this.mToastView = ToastView.inflate(getActivity());
        }
        this.mToastView.show(messageType);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hideToast() {
        ToastView toastView = this.mToastView;
        if (toastView == null) {
            return;
        }
        toastView.hide();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateDispItem(boolean z) {
        if (getActivity().isFinishing()) {
            return;
        }
        adjustPositionViewFinderItems(z);
        updateGridLines(getView());
        updateFrameLines(getView());
        updateMeteredManual(getView());
        updateHistogram(getView());
        updateZoomSlider(getView());
    }

    private boolean isDispItemEnabled() {
        Disp disp = (Disp) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_DISP);
        Animation animation = this.mAnimation;
        return (disp == Disp.OFF || this.mIsWbCustomPrepared || (animation != null && animation.hasStarted())) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateFrameLines(View view) {
        if (view == null) {
            return;
        }
        FrameLineView frameLineView = (FrameLineView) view.findViewById(C1007R.id.frame_line_view);
        FrameLine frameLine = (FrameLine) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_FRAME_LINE);
        if (isDispItemEnabled() && frameLine != FrameLine.OFF) {
            frameLineView.setAspectRatio(frameLine.getAspectRatio());
            frameLineView.setVisibility(0);
        } else {
            frameLineView.setVisibility(4);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateGridLines(View view) {
        if (view == null) {
            return;
        }
        GridLineView gridLineView = (GridLineView) getView().findViewById(C1007R.id.grid_line_view);
        GridLine gridLine = (GridLine) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_GRID_LINE);
        if (isDispItemEnabled() && gridLine != GridLine.OFF) {
            gridLineView.setVisibility(0);
        } else {
            gridLineView.setVisibility(4);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateHistogram(View view) {
        if (view == null) {
            return;
        }
        HistogramView histogramView = (HistogramView) getView().findViewById(C1007R.id.histogram_view);
        Histogram histogram = (Histogram) this.mUserSettings.get(UserSettingKey.HISTOGRAM);
        if (histogramView != null) {
            if (isDispItemEnabled() && histogram != Histogram.OFF) {
                histogramView.setVisibility(0);
                CameraAccessor cameraAccessor = this.mCameraAccessor;
                if (cameraAccessor != null) {
                    cameraAccessor.requestStartHistogramMonitoring();
                    return;
                }
                return;
            }
            histogramView.setVisibility(8);
            CameraAccessor cameraAccessor2 = this.mCameraAccessor;
            if (cameraAccessor2 != null) {
                cameraAccessor2.requestStopHistogramMonitoring();
            }
        }
    }

    private void updateMeteredManual(View view) {
        if (view == null) {
            return;
        }
        MeteredManual meteredManual = (MeteredManual) this.mUserSettings.get(UserSettingKey.METERED_MANUAL);
        MeteredManualView meteredManualView = (MeteredManualView) view.findViewById(C1007R.id.metered_manual_view);
        if (isDispItemEnabled() && meteredManual != MeteredManual.OFF) {
            meteredManualView.setVisibility(0);
        } else {
            meteredManualView.setVisibility(8);
        }
    }

    private void updateZoomSlider(View view) {
        if (view == null) {
            return;
        }
        View viewFindViewById = view.findViewById(C1007R.id.zoom_slider_view);
        CameraInfo.CameraId cameraId = CameraInfoUtil.getCameraId((CapturingMode) this.mUserSettings.get(UserSettingKey.CAPTURING_MODE));
        if (isDispItemEnabled() && PlatformCapability.isOpticalZoomSupported(cameraId)) {
            viewFindViewById.setVisibility(0);
        } else {
            viewFindViewById.setVisibility(8);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setZoomEnabled(boolean z) {
        View view = getView();
        if (view == null) {
            return;
        }
        view.findViewById(C1007R.id.zoom_slider_view).setEnabled(z);
        if (z) {
            this.mCameraAccessor.requestStartZoomChangeMonitoring();
        } else {
            this.mCameraAccessor.requestStopZoomChangeMonitoring();
        }
    }

    private void adjustPositionViewFinderItems(boolean z) {
        int dimensionPixelSize;
        if (getView() == null) {
            return;
        }
        FrameLayout frameLayout = (FrameLayout) getView().findViewById(C1007R.id.view_finder_item);
        if (frameLayout != null) {
            ConstraintLayout.LayoutParams layoutParams = (ConstraintLayout.LayoutParams) frameLayout.getLayoutParams();
            int i = z ? C1007R.id.surface_container_recording : C1007R.id.surface_container;
            layoutParams.topToTop = i;
            layoutParams.startToStart = i;
            layoutParams.endToEnd = i;
            frameLayout.setLayoutParams(layoutParams);
        }
        CameraInfo.CameraId cameraId = CameraInfoUtil.getCameraId((CapturingMode) this.mUserSettings.get(UserSettingKey.CAPTURING_MODE));
        FrameLayout frameLayout2 = (FrameLayout) getActivity().findViewById(C1007R.id.histogram_view_container);
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) frameLayout2.getLayoutParams();
        Resources resources = getContext().getResources();
        if (!isDispItemEnabled() || !PlatformCapability.isOpticalZoomSupported(cameraId)) {
            dimensionPixelSize = resources.getDimensionPixelSize(C1007R.dimen.histogram_margin_end);
        } else if (z) {
            dimensionPixelSize = resources.getDimensionPixelSize(C1007R.dimen.histogram_margin_end_with_zoom_recording);
        } else {
            dimensionPixelSize = resources.getDimensionPixelSize(C1007R.dimen.histogram_margin_end_with_zoom);
        }
        layoutParams2.setMarginEnd(dimensionPixelSize);
        frameLayout2.setLayoutParams(layoutParams2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void applySettingsValueToViews() {
        updateMeteredManual(getView());
        updateZoomSlider(getView());
        adjustPositionViewFinderItems(this.mIsRecording);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateTouchAutoFocus() {
        if (getView() == null) {
            return;
        }
        TouchAutoFocusView touchAutoFocusView = (TouchAutoFocusView) getView().findViewById(C1007R.id.touch_auto_focus_view);
        if (touchAutoFocusView.getVisibility() != 8) {
            touchAutoFocusView.setVisibility(this.mIsWbCustomPrepared ? 4 : 0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isEvfPrepared() {
        return this.mEvf != null;
    }

    private class EvfLifeCycleCallback implements Evf.LifeCycleCallback {
        private EvfLifeCycleCallback() {
        }

        @Override // com.sonymobile.cameracommon.evf.Evf.LifeCycleCallback
        public void onEvfInitialized(Evf evf, int i, int i2) {
            PerfLog.SURFACE_CREATED.transit();
            if (CamLog.DEBUG) {
                CamLog.m77d("onEvfInitialized() : E");
            }
            if (CamLog.VERBOSE) {
                CamLog.m77d("onEvfInitialized():[IN] width=" + i + ", height=" + i2);
            }
            ViewFinderFragment.this.notifyOnEvfPrepared();
            if (CamLog.VERBOSE) {
                CamLog.m77d("onEvfInitialized():[OUT]");
            }
            if (CamLog.DEBUG) {
                CamLog.m77d("onEvfInitialized() : X");
            }
        }

        @Override // com.sonymobile.cameracommon.evf.Evf.LifeCycleCallback
        public void onEvfSizeChanged(Evf evf, int i, int i2) {
            PerfLog.SURFACE_CHANGED.transit();
            if (CamLog.DEBUG) {
                CamLog.m77d("onEvfSizeChanged() : E");
            }
            if (CamLog.VERBOSE) {
                CamLog.m77d("surfaceChanged():[IN] width=" + i + ", height=" + i2);
            }
            ViewFinderFragment.this.notifyOnEvfPrepared();
            if (CamLog.VERBOSE) {
                CamLog.m77d("surfaceChanged():[OUT]");
            }
            if (CamLog.DEBUG) {
                CamLog.m77d("onEvfSizeChanged() : X");
            }
        }

        @Override // com.sonymobile.cameracommon.evf.Evf.LifeCycleCallback
        public void onEvfFinalized(Evf evf) {
            PerfLog.SURFACE_DESTROYED.transit();
            if (CamLog.DEBUG) {
                CamLog.m77d("onEvfFinalized() : E");
            }
            ViewFinderFragment.this.notifyOnEvfFinalized();
            if (CamLog.DEBUG) {
                CamLog.m77d("onEvfFinalized() : X");
            }
        }
    }

    private static class SystemEventListenerImpl implements SystemEventNotifier.SystemEventListener {
        private ViewFinderFragment mFragment;

        private SystemEventListenerImpl() {
        }

        void setFragment(ViewFinderFragment viewFinderFragment) {
            this.mFragment = viewFinderFragment;
        }

        @Override // com.sonymobile.cinemapro.SystemEventNotifier.SystemEventListener
        public void onThermalStateChanged(SystemEventNotifier.ThermalState thermalState) {
            ViewFinderFragment viewFinderFragment;
            if (thermalState != SystemEventNotifier.ThermalState.CRITICAL || (viewFinderFragment = this.mFragment) == null) {
                return;
            }
            viewFinderFragment.hideSurface();
        }

        @Override // com.sonymobile.cinemapro.SystemEventNotifier.SystemEventListener
        public void onBatteryStateChanged(SystemEventNotifier.BatteryState batteryState, int i) {
            ViewFinderFragment viewFinderFragment;
            if (batteryState != SystemEventNotifier.BatteryState.CRITICAL || (viewFinderFragment = this.mFragment) == null) {
                return;
            }
            viewFinderFragment.hideSurface();
        }
    }

    private static class RecordingEventListenerImpl implements CameraAccessor.RecordingEventListener {
        private ViewFinderFragment mFragment;

        @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
        public void onMaxDurationReached() {
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
        public void onMaxFileSizeReached() {
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
        public void onRecordingProgressChanged(long j) {
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
        public void onStopRecording() {
        }

        private RecordingEventListenerImpl() {
        }

        void setFragment(ViewFinderFragment viewFinderFragment) {
            this.mFragment = viewFinderFragment;
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
        public void onStartRecording() {
            ViewFinderFragment viewFinderFragment = this.mFragment;
            if (viewFinderFragment != null) {
                viewFinderFragment.transitionFrame(true);
            }
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
        public void onRecordingFailed() {
            ViewFinderFragment viewFinderFragment = this.mFragment;
            if (viewFinderFragment != null) {
                viewFinderFragment.transitionFrame(false);
            }
        }
    }

    private static class SettingValueChangedListenerImpl implements CameraAccessor.SettingValueChangedListener {
        private ViewFinderFragment mFragment;

        private SettingValueChangedListenerImpl() {
        }

        void setFragment(ViewFinderFragment viewFinderFragment) {
            this.mFragment = viewFinderFragment;
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.SettingValueChangedListener
        public void onSettingChanged(UserSettingValue userSettingValue) {
            ViewFinderFragment viewFinderFragment = this.mFragment;
            if (viewFinderFragment != null) {
                if (userSettingValue instanceof FocusRange) {
                    viewFinderFragment.switchTouchAutoFocusView();
                } else if (userSettingValue instanceof Histogram) {
                    viewFinderFragment.updateHistogram(viewFinderFragment.getView());
                }
                this.mFragment.applySettingsValueToViews();
            }
        }
    }

    private static class SwitchCameraListenerImpl implements CameraAccessor.SwitchCameraListener {
        private ViewFinderFragment mFragment;

        private SwitchCameraListenerImpl() {
        }

        void setFragment(ViewFinderFragment viewFinderFragment) {
            this.mFragment = viewFinderFragment;
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.SwitchCameraListener
        public void onStarted() {
            ViewFinderFragment viewFinderFragment = this.mFragment;
            if (viewFinderFragment != null) {
                viewFinderFragment.disableTouchAutoFocusView();
            }
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.SwitchCameraListener
        public void onFinished() {
            ViewFinderFragment viewFinderFragment = this.mFragment;
            if (viewFinderFragment != null) {
                viewFinderFragment.switchTouchAutoFocusView();
            }
        }
    }

    public static class ToastRequestListenerImpl implements Messageable.ToastRequestListener {
        public ViewFinderFragment mFragment;

        void setFragment(ViewFinderFragment viewFinderFragment) {
            this.mFragment = viewFinderFragment;
        }

        @Override // com.sonymobile.cinemapro.Messageable.ToastRequestListener
        public void onShowToastRequested(ToastView.MessageType messageType) {
            ViewFinderFragment viewFinderFragment = this.mFragment;
            if (viewFinderFragment != null) {
                viewFinderFragment.showToast(messageType);
            }
        }

        @Override // com.sonymobile.cinemapro.Messageable.ToastRequestListener
        public void onHideToastRequested() {
            ViewFinderFragment viewFinderFragment = this.mFragment;
            if (viewFinderFragment != null) {
                viewFinderFragment.hideToast();
            }
        }
    }

    private class CinemaSettingChangedListenerImpl implements CinemaSettings.CinemaSettingChangedListener {
        private CinemaSettingChangedListenerImpl() {
        }

        @Override // com.sonymobile.cinemapro.setting.CinemaSettings.CinemaSettingChangedListener
        public <T> void onSettingChanged(CinemaSettingKeys.Key<T> key, T t) {
            if (key == CinemaSettingKeys.KEY_DISP) {
                ViewFinderFragment viewFinderFragment = ViewFinderFragment.this;
                viewFinderFragment.updateDispItem(viewFinderFragment.mIsRecording);
            } else if (key == CinemaSettingKeys.KEY_FRAME_LINE) {
                ViewFinderFragment viewFinderFragment2 = ViewFinderFragment.this;
                viewFinderFragment2.updateFrameLines(viewFinderFragment2.getView());
            } else if (key == CinemaSettingKeys.KEY_GRID_LINE) {
                ViewFinderFragment viewFinderFragment3 = ViewFinderFragment.this;
                viewFinderFragment3.updateGridLines(viewFinderFragment3.getView());
            }
        }
    }

    private class WbCustomPrepareStateChangedListenerImpl implements CameraAccessor.WbCustomPrepareStateChangedListener {
        private WbCustomPrepareStateChangedListenerImpl() {
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.WbCustomPrepareStateChangedListener
        public void onWbCustomPrepareStateChanged(boolean z) {
            ViewFinderFragment.this.mIsWbCustomPrepared = z;
            ViewFinderFragment viewFinderFragment = ViewFinderFragment.this;
            viewFinderFragment.updateDispItem(viewFinderFragment.mIsRecording);
            ViewFinderFragment.this.updateTouchAutoFocus();
        }
    }

    private class CaptureSessionListenerImpl implements CameraAccessor.CaptureSessionListener {
        private CaptureSessionListenerImpl() {
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.CaptureSessionListener
        public void onCaptureRequested() {
            if (ViewFinderFragment.this.mUserSettings != null) {
                ViewFinderFragment.this.setZoomEnabled(PlatformCapability.isOpticalZoomSupported(CameraInfoUtil.getCameraId(((Lens) ViewFinderFragment.this.mUserSettings.get(UserSettingKey.LENS)).getCapturingMode())));
            }
        }
    }
}
