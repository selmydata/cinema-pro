package com.sonymobile.cinemapro.view.fragment;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityManager;
import android.widget.FrameLayout;
import android.widget.ImageView;
import androidx.core.view.KeyEventDispatcher;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.CameraAccessor;
import com.sonymobile.cinemapro.KeyEventNotifier;
import com.sonymobile.cinemapro.keytranslator.KeyEventTranslator;
import com.sonymobile.cinemapro.research.ResearchUtil;
import com.sonymobile.cinemapro.research.parameters.Event;
import com.sonymobile.cinemapro.setting.CinemaSettingKeys;
import com.sonymobile.cinemapro.setting.CinemaSettings;
import com.sonymobile.cinemapro.setting.parameters.RecordButtonPosition;
import com.sonymobile.cinemapro.util.AccessibilityUtil;
import com.sonymobile.cinemapro.view.settingdialog.BaseDialog;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;

/* JADX INFO: loaded from: classes.dex */
public class RecordControlFrameFragment extends Fragment {
    private CameraAccessor mCameraAccessor;
    private KeyEventNotifier mKeyEventNotifier;
    private final Handler mHandler = new Handler(Looper.getMainLooper());
    private final RecordingEventListenerImpl mRecordingEventListener = new RecordingEventListenerImpl();
    private final KeyEventListenerImpl mKeyEventListener = new KeyEventListenerImpl();
    private final CinemaSettingChangedListenerImpl mCinemaSettingChangedListener = new CinemaSettingChangedListenerImpl();
    private int mFocusOnRecordButtonAccessibility = 128;
    private final AccessibilityManager.TouchExplorationStateChangeListener mTouchExplorationStateChangeListener = new AccessibilityManager.TouchExplorationStateChangeListener() { // from class: com.sonymobile.cinemapro.view.fragment.RecordControlFrameFragment.1
        @Override // android.view.accessibility.AccessibilityManager.TouchExplorationStateChangeListener
        public void onTouchExplorationStateChanged(boolean z) {
            if (!z || RecordControlFrameFragment.this.isDialogOpened()) {
                return;
            }
            RecordControlFrameFragment.this.focusOnRecordButton();
        }
    };
    private final View.OnTouchListener mRecordButtonTouchListener = new View.OnTouchListener() { // from class: com.sonymobile.cinemapro.view.fragment.RecordControlFrameFragment.2
        boolean mIsTouched = false;

        /* JADX WARN: Code duplicated, block: B:19:0x002f  */
        /* JADX WARN: Code duplicated, block: B:24:0x003f  */
        /* JADX WARN: Code duplicated, block: B:26:0x0047  */
        @Override // android.view.View.OnTouchListener
        public boolean onTouch(View view, MotionEvent motionEvent) {
            int action = motionEvent.getAction();
            if (action == 0) {
                RecordControlFrameFragment.this.handleRecordButtonPressed(view);
                this.mIsTouched = true;
            } else if (action == 1) {
                if (!RecordControlFrameFragment.this.isButtonContainPoint(motionEvent, view) && this.mIsTouched) {
                    view.performClick();
                } else {
                    RecordControlFrameFragment.this.handleRecordButtonCanceled(view);
                }
                this.mIsTouched = false;
            } else if (action != 2) {
                if (action == 3) {
                    RecordControlFrameFragment.this.handleRecordButtonCanceled(view);
                    this.mIsTouched = false;
                } else if (action == 5) {
                    RecordControlFrameFragment.this.handleRecordButtonPressed(view);
                    this.mIsTouched = true;
                } else if (action == 6) {
                    if (!RecordControlFrameFragment.this.isButtonContainPoint(motionEvent, view)) {
                        RecordControlFrameFragment.this.handleRecordButtonCanceled(view);
                    } else {
                        RecordControlFrameFragment.this.handleRecordButtonCanceled(view);
                    }
                    this.mIsTouched = false;
                }
            } else if (!RecordControlFrameFragment.this.isButtonContainPoint(motionEvent, view)) {
                RecordControlFrameFragment.this.handleRecordButtonCanceled(view);
                this.mIsTouched = false;
            }
            return true;
        }
    };
    private FragmentManager.FragmentLifecycleCallbacks mFragmentLifecycleCallbacks = new FragmentManager.FragmentLifecycleCallbacks() { // from class: com.sonymobile.cinemapro.view.fragment.RecordControlFrameFragment.4
        @Override // androidx.fragment.app.FragmentManager.FragmentLifecycleCallbacks
        public void onFragmentAttached(FragmentManager fragmentManager, Fragment fragment, Context context) {
            View recordButton;
            super.onFragmentAttached(fragmentManager, fragment, context);
            if (!(fragment instanceof BaseDialog) || (recordButton = RecordControlFrameFragment.this.getRecordButton()) == null) {
                return;
            }
            recordButton.setClickable(false);
        }

        @Override // androidx.fragment.app.FragmentManager.FragmentLifecycleCallbacks
        public void onFragmentDetached(FragmentManager fragmentManager, Fragment fragment) {
            View recordButton;
            super.onFragmentDetached(fragmentManager, fragment);
            if (!(fragment instanceof BaseDialog) || (recordButton = RecordControlFrameFragment.this.getRecordButton()) == null) {
                return;
            }
            recordButton.setClickable(true);
        }
    };

    public enum RecordButtonState {
        PRESSED,
        RELEASED,
        CANCELED
    }

    public static RecordControlFrameFragment newInstance() {
        return new RecordControlFrameFragment();
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate = layoutInflater.inflate(C1007R.layout.fragment_record_control, (ViewGroup) null);
        updateLayout(viewInflate);
        KeyEventDispatcher.Component activity = getActivity();
        if (activity instanceof CameraAccessor) {
            this.mCameraAccessor = (CameraAccessor) activity;
            this.mRecordingEventListener.setFragment(this);
            this.mCameraAccessor.registerRecordingEventListener(this.mRecordingEventListener);
        }
        if (activity instanceof KeyEventNotifier) {
            this.mKeyEventNotifier = (KeyEventNotifier) activity;
            this.mKeyEventListener.setFragment(this);
            this.mKeyEventNotifier.registerKeyEventListener(this.mKeyEventListener);
        }
        if (getFragmentManager() != null) {
            getFragmentManager().registerFragmentLifecycleCallbacks(this.mFragmentLifecycleCallbacks, false);
        }
        View viewFindViewById = viewInflate.findViewById(C1007R.id.button_video_rec);
        viewFindViewById.setOnTouchListener(this.mRecordButtonTouchListener);
        viewFindViewById.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.fragment.RecordControlFrameFragment.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                RecordControlFrameFragment.this.handleRecordButtonReleased(view);
                ResearchUtil.getInstance().setCaptureTrigger(Event.CaptureTrigger.SW_BUTTON.toString());
            }
        });
        CinemaSettings.getInstance().registerCinemaSettingChangedListener(this.mCinemaSettingChangedListener, this.mHandler);
        return viewInflate;
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        this.mFocusOnRecordButtonAccessibility = 128;
        if (AccessibilityUtil.INSTANCE.isTalkBackEnabled()) {
            focusOnRecordButton();
        }
        AccessibilityUtil.INSTANCE.register(this.mTouchExplorationStateChangeListener);
    }

    @Override // androidx.fragment.app.Fragment
    public void onPause() {
        super.onPause();
        changeRecordButton(false);
        AccessibilityUtil.INSTANCE.unregister(this.mTouchExplorationStateChangeListener);
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroyView() {
        super.onDestroyView();
        CinemaSettings.getInstance().unregisterCinemaSettingChangedListener(this.mCinemaSettingChangedListener);
        this.mRecordingEventListener.setFragment(null);
        this.mKeyEventListener.setFragment(null);
        CameraAccessor cameraAccessor = this.mCameraAccessor;
        if (cameraAccessor != null) {
            cameraAccessor.unregisterRecordingEventListener(this.mRecordingEventListener);
        }
        KeyEventNotifier keyEventNotifier = this.mKeyEventNotifier;
        if (keyEventNotifier != null) {
            keyEventNotifier.unregisterKeyEventListener(this.mKeyEventListener);
            this.mKeyEventNotifier = null;
        }
        if (getFragmentManager() != null) {
            getFragmentManager().unregisterFragmentLifecycleCallbacks(this.mFragmentLifecycleCallbacks);
        }
        this.mCameraAccessor = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateLayout(View view) {
        if (view == null) {
            return;
        }
        View viewFindViewById = view.findViewById(C1007R.id.button_video_rec);
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) viewFindViewById.getLayoutParams();
        RecordButtonPosition recordButtonPosition = (RecordButtonPosition) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_RECORD_BUTTON_POSITION);
        Resources resources = view.getResources();
        int i = C12385.f298xb81fbeb2[recordButtonPosition.ordinal()];
        if (i == 1) {
            layoutParams.gravity = 8388693;
            int dimension = (int) resources.getDimension(C1007R.dimen.cinema_pro_rec_frame_margin_vertical_for_rec_position_lower);
            layoutParams.topMargin = dimension;
            layoutParams.bottomMargin = dimension;
        } else if (i == 2) {
            layoutParams.gravity = 8388661;
            int dimension2 = (int) resources.getDimension(C1007R.dimen.cinema_pro_rec_frame_margin_vertical_for_rec_position_upper);
            layoutParams.topMargin = dimension2;
            layoutParams.bottomMargin = dimension2;
        }
        viewFindViewById.setLayoutParams(layoutParams);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void handleRecordButtonPressed(View view) {
        if (view != null) {
            view.setPressed(true);
        }
        CameraAccessor cameraAccessor = this.mCameraAccessor;
        if (cameraAccessor != null) {
            cameraAccessor.notifyRecordButtonState(RecordButtonState.PRESSED);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void handleRecordButtonReleased(View view) {
        if (view != null) {
            view.setPressed(false);
        }
        CameraAccessor cameraAccessor = this.mCameraAccessor;
        if (cameraAccessor != null) {
            cameraAccessor.notifyRecordButtonState(RecordButtonState.RELEASED);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void handleRecordButtonCanceled(View view) {
        if (view != null) {
            view.setPressed(false);
        }
        CameraAccessor cameraAccessor = this.mCameraAccessor;
        if (cameraAccessor != null) {
            cameraAccessor.notifyRecordButtonState(RecordButtonState.CANCELED);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isButtonContainPoint(MotionEvent motionEvent, View view) {
        Rect rect = new Rect();
        if (view.getGlobalVisibleRect(rect)) {
            return rect.contains((int) motionEvent.getRawX(), (int) motionEvent.getRawY());
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void changeRecordButton(boolean z) {
        ImageView imageView;
        String string;
        View view = getView();
        if (view == null || (imageView = (ImageView) view.findViewById(C1007R.id.button_video_rec)) == null) {
            return;
        }
        imageView.setImageResource(z ? C1007R.drawable.cine_rec_stop_rec_button : C1007R.drawable.cine_rec_start_rec_button);
        if (z) {
            string = getString(C1007R.string.cinema_rec_accessibility_record_video_stop_button_txt);
        } else {
            string = getString(C1007R.string.cinema_rec_accessibility_record_video_button_txt);
        }
        imageView.setContentDescription(string);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void focusOnRecordButton() {
        View view = getView();
        if (view == null) {
            return;
        }
        final ImageView imageView = (ImageView) view.findViewById(C1007R.id.button_video_rec);
        AccessibilityUtil.INSTANCE.watchFocused(view.getRootView(), new Function0() { // from class: com.sonymobile.cinemapro.view.fragment.RecordControlFrameFragment$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return this.f$0.lambda$focusOnRecordButton$0(imageView);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ Unit lambda$focusOnRecordButton$0(ImageView imageView) {
        imageView.sendAccessibilityEvent(this.mFocusOnRecordButtonAccessibility);
        if (this.mFocusOnRecordButtonAccessibility == 128) {
            this.mFocusOnRecordButtonAccessibility = 8;
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public View getRecordButton() {
        View view = getView();
        if (view != null) {
            return view.findViewById(C1007R.id.button_video_rec);
        }
        return null;
    }

    private boolean consumeKeyBack(KeyEvent keyEvent) {
        if (keyEvent.getAction() != 1) {
            return false;
        }
        View recordButton = getRecordButton();
        if (!this.mCameraAccessor.canStopRecording()) {
            return false;
        }
        handleRecordButtonPressed(recordButton);
        handleRecordButtonReleased(recordButton);
        return true;
    }

    private boolean consumeKeyRecording(KeyEvent keyEvent) {
        if (keyEvent.getAction() != 0 || keyEvent.getRepeatCount() != 0) {
            return true;
        }
        View recordButton = getRecordButton();
        handleRecordButtonPressed(recordButton);
        handleRecordButtonReleased(recordButton);
        return true;
    }

    private boolean consumeKeyEnter(KeyEvent keyEvent) {
        View recordButton = getRecordButton();
        if (keyEvent.getAction() != 0 || keyEvent.getRepeatCount() != 0) {
            return true;
        }
        handleRecordButtonPressed(recordButton);
        handleRecordButtonReleased(recordButton);
        return true;
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.view.fragment.RecordControlFrameFragment$5 */
    static /* synthetic */ class C12385 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$keytranslator$KeyEventTranslator$TranslatedKeyCode */
        static final /* synthetic */ int[] f297x8860e312;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$setting$parameters$RecordButtonPosition */
        static final /* synthetic */ int[] f298xb81fbeb2;

        static {
            int[] iArr = new int[KeyEventTranslator.TranslatedKeyCode.values().length];
            f297x8860e312 = iArr;
            try {
                iArr[KeyEventTranslator.TranslatedKeyCode.BACK.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f297x8860e312[KeyEventTranslator.TranslatedKeyCode.RECORDING.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f297x8860e312[KeyEventTranslator.TranslatedKeyCode.ENTER.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            int[] iArr2 = new int[RecordButtonPosition.values().length];
            f298xb81fbeb2 = iArr2;
            try {
                iArr2[RecordButtonPosition.LOWER.ordinal()] = 1;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f298xb81fbeb2[RecordButtonPosition.UPPER.ordinal()] = 2;
            } catch (NoSuchFieldError unused5) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean notifyKeyEvent(KeyEventTranslator.TranslatedKeyCode translatedKeyCode, KeyEvent keyEvent) {
        int i = C12385.f297x8860e312[translatedKeyCode.ordinal()];
        if (i == 1) {
            return consumeKeyBack(keyEvent);
        }
        if (i == 2) {
            return consumeKeyRecording(keyEvent);
        }
        if (i != 3) {
            return false;
        }
        return consumeKeyEnter(keyEvent);
    }

    private static class RecordingEventListenerImpl implements CameraAccessor.RecordingEventListener {
        private RecordControlFrameFragment mFragment;

        @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
        public void onRecordingProgressChanged(long j) {
        }

        private RecordingEventListenerImpl() {
        }

        void setFragment(RecordControlFrameFragment recordControlFrameFragment) {
            this.mFragment = recordControlFrameFragment;
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
        public void onStartRecording() {
            RecordControlFrameFragment recordControlFrameFragment = this.mFragment;
            if (recordControlFrameFragment != null) {
                recordControlFrameFragment.changeRecordButton(true);
            }
            ResearchUtil.getInstance().setIsRecording(true);
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
        public void onStopRecording() {
            RecordControlFrameFragment recordControlFrameFragment = this.mFragment;
            if (recordControlFrameFragment != null) {
                recordControlFrameFragment.changeRecordButton(false);
            }
            ResearchUtil.getInstance().setIsRecording(false);
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
        public void onRecordingFailed() {
            RecordControlFrameFragment recordControlFrameFragment = this.mFragment;
            if (recordControlFrameFragment != null) {
                recordControlFrameFragment.changeRecordButton(false);
            }
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
        public void onMaxDurationReached() {
            RecordControlFrameFragment recordControlFrameFragment = this.mFragment;
            if (recordControlFrameFragment != null) {
                recordControlFrameFragment.changeRecordButton(false);
            }
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
        public void onMaxFileSizeReached() {
            RecordControlFrameFragment recordControlFrameFragment = this.mFragment;
            if (recordControlFrameFragment != null) {
                recordControlFrameFragment.changeRecordButton(false);
            }
        }
    }

    private static class KeyEventListenerImpl implements KeyEventNotifier.KeyEventListener {
        private RecordControlFrameFragment mFragment;

        private KeyEventListenerImpl() {
        }

        void setFragment(RecordControlFrameFragment recordControlFrameFragment) {
            this.mFragment = recordControlFrameFragment;
        }

        @Override // com.sonymobile.cinemapro.KeyEventNotifier.KeyEventListener
        public boolean onKeyEvent(KeyEventTranslator.TranslatedKeyCode translatedKeyCode, KeyEvent keyEvent) {
            RecordControlFrameFragment recordControlFrameFragment = this.mFragment;
            if (recordControlFrameFragment != null) {
                return recordControlFrameFragment.notifyKeyEvent(translatedKeyCode, keyEvent);
            }
            return false;
        }
    }

    private class CinemaSettingChangedListenerImpl implements CinemaSettings.CinemaSettingChangedListener {
        private CinemaSettingChangedListenerImpl() {
        }

        @Override // com.sonymobile.cinemapro.setting.CinemaSettings.CinemaSettingChangedListener
        public <T> void onSettingChanged(CinemaSettingKeys.Key<T> key, T t) {
            if (key == CinemaSettingKeys.KEY_RECORD_BUTTON_POSITION) {
                RecordControlFrameFragment recordControlFrameFragment = RecordControlFrameFragment.this;
                recordControlFrameFragment.updateLayout(recordControlFrameFragment.getView());
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isDialogOpened() {
        return getActivity().getSupportFragmentManager().findFragmentByTag(BaseDialog.TAG_SETTING_DIALOG) != null;
    }
}
