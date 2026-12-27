package com.sonymobile.cinemapro.view.settingdialog;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityManager;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.core.view.KeyEventDispatcher;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.CameraAccessor;
import com.sonymobile.cinemapro.KeyEventNotifier;
import com.sonymobile.cinemapro.Messageable;
import com.sonymobile.cinemapro.keytranslator.KeyEventTranslator;
import com.sonymobile.cinemapro.util.AccessibilityUtil;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;

/* JADX INFO: loaded from: classes.dex */
public class BaseDialog extends Fragment {
    protected static final int REQUEST_ID = 101;
    public static final String TAG_SETTING_DIALOG = "setting_dialog";
    protected CameraAccessor mCameraAccessor;
    private KeyEventNotifier mKeyEventNotifier;
    protected Messageable mMessageable;
    private int mOpeningDialogNum = 0;
    private final KeyEventListenerImpl mKeyEventListener = new KeyEventListenerImpl();
    private final AccessibilityManager.TouchExplorationStateChangeListener mTouchExplorationStateChangeListener = new AccessibilityManagerTouchExplorationStateChangeListenerC12661();
    private FragmentManager.FragmentLifecycleCallbacks mFragmentLifecycleCallbacks = new FragmentManager.FragmentLifecycleCallbacks() { // from class: com.sonymobile.cinemapro.view.settingdialog.BaseDialog.5
        @Override // androidx.fragment.app.FragmentManager.FragmentLifecycleCallbacks
        public void onFragmentAttached(FragmentManager fragmentManager, Fragment fragment, Context context) {
            super.onFragmentAttached(fragmentManager, fragment, context);
            if (fragment instanceof BaseDialog) {
                BaseDialog.this.mOpeningDialogNum++;
                AccessibilityUtil.INSTANCE.unregister(BaseDialog.this.mTouchExplorationStateChangeListener);
            }
        }

        @Override // androidx.fragment.app.FragmentManager.FragmentLifecycleCallbacks
        public void onFragmentDetached(FragmentManager fragmentManager, Fragment fragment) {
            super.onFragmentDetached(fragmentManager, fragment);
            if (fragment instanceof BaseDialog) {
                BaseDialog.this.mOpeningDialogNum--;
                if (BaseDialog.this.mOpeningDialogNum == 0) {
                    AccessibilityUtil.INSTANCE.register(BaseDialog.this.mTouchExplorationStateChangeListener);
                }
            }
        }
    };

    protected View getCustomView(LayoutInflater layoutInflater, ViewGroup viewGroup) {
        return null;
    }

    protected int getPositiveButtonId() {
        return C1007R.string.cinema_rec_2nd_button_set_txt;
    }

    protected int getTitleId() {
        return -1;
    }

    protected void onCloseDialog() {
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.view.settingdialog.BaseDialog$1 */
    class AccessibilityManagerTouchExplorationStateChangeListenerC12661 implements AccessibilityManager.TouchExplorationStateChangeListener {
        AccessibilityManagerTouchExplorationStateChangeListenerC12661() {
        }

        @Override // android.view.accessibility.AccessibilityManager.TouchExplorationStateChangeListener
        public void onTouchExplorationStateChanged(boolean z) {
            if (z) {
                View rootView = BaseDialog.this.getView().getRootView();
                final View initialFocusView = BaseDialog.this.getInitialFocusView();
                if (rootView == null || initialFocusView == null) {
                    return;
                }
                AccessibilityUtil.INSTANCE.watchFocused(rootView.getRootView(), new Function0() { // from class: com.sonymobile.cinemapro.view.settingdialog.BaseDialog$1$$ExternalSyntheticLambda0
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return BaseDialog.AccessibilityManagerTouchExplorationStateChangeListenerC12661.lambda$onTouchExplorationStateChanged$0(initialFocusView);
                    }
                });
            }
        }

        static /* synthetic */ Unit lambda$onTouchExplorationStateChanged$0(View view) {
            view.sendAccessibilityEvent(8);
            return Unit.INSTANCE;
        }
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        super.onCreateView(layoutInflater, viewGroup, bundle);
        KeyEventDispatcher.Component activity = getActivity();
        if (activity instanceof CameraAccessor) {
            this.mCameraAccessor = (CameraAccessor) activity;
        }
        if (activity instanceof Messageable) {
            this.mMessageable = (Messageable) activity;
        }
        if (activity instanceof KeyEventNotifier) {
            this.mKeyEventNotifier = (KeyEventNotifier) activity;
            this.mKeyEventListener.setFragment(this);
            this.mKeyEventNotifier.registerKeyEventListener(this.mKeyEventListener);
        }
        if (getFragmentManager() != null) {
            getFragmentManager().registerFragmentLifecycleCallbacks(this.mFragmentLifecycleCallbacks, false);
        }
        View viewInflate = layoutInflater.inflate(C1007R.layout.dialog_setting_base, viewGroup, false);
        ((FrameLayout) viewInflate.findViewById(C1007R.id.custom_content)).addView(getCustomView(layoutInflater, viewGroup));
        int titleId = getTitleId();
        if (titleId != -1) {
            ((TextView) viewInflate.findViewById(C1007R.id.top_title)).setText(titleId);
        }
        TextView textView = (TextView) viewInflate.findViewById(C1007R.id.ok_button);
        int positiveButtonId = getPositiveButtonId();
        if (positiveButtonId != -1) {
            textView.setText(positiveButtonId);
        }
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.BaseDialog.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                BaseDialog.this.onClickOk();
            }
        });
        viewInflate.findViewById(C1007R.id.entire_setting_dialog).setOnTouchListener(new View.OnTouchListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.BaseDialog.3
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                if (motionEvent.getAction() == 1) {
                    BaseDialog.this.closeDialog();
                }
                return true;
            }
        });
        viewInflate.setFocusable(true);
        viewInflate.setOnKeyListener(new View.OnKeyListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.BaseDialog.4
            @Override // android.view.View.OnKeyListener
            public boolean onKey(View view, int i, KeyEvent keyEvent) {
                if (i == 61 && keyEvent.getAction() == 1) {
                    return BaseDialog.this.onClickBack();
                }
                return false;
            }
        });
        return viewInflate;
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        requestFocus();
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        requestFocus();
        AccessibilityUtil.INSTANCE.register(this.mTouchExplorationStateChangeListener);
    }

    @Override // androidx.fragment.app.Fragment
    public void onPause() {
        super.onPause();
        closeDialog();
        AccessibilityUtil.INSTANCE.unregister(this.mTouchExplorationStateChangeListener);
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroyView() {
        super.onDestroyView();
        this.mKeyEventListener.setFragment(null);
        KeyEventNotifier keyEventNotifier = this.mKeyEventNotifier;
        if (keyEventNotifier != null) {
            keyEventNotifier.unregisterKeyEventListener(this.mKeyEventListener);
        }
        if (getFragmentManager() != null) {
            getFragmentManager().unregisterFragmentLifecycleCallbacks(this.mFragmentLifecycleCallbacks);
        }
    }

    public boolean isRecordingEnabled() {
        return isEnabled();
    }

    protected void requestFocus() {
        View view = getView();
        if (view == null) {
            return;
        }
        View viewFindViewById = view.findViewById(C1007R.id.top_title);
        viewFindViewById.setFocusableInTouchMode(true);
        viewFindViewById.requestFocus();
    }

    protected boolean onKeyEvent(KeyEventTranslator.TranslatedKeyCode translatedKeyCode, KeyEvent keyEvent) {
        if (translatedKeyCode == KeyEventTranslator.TranslatedKeyCode.BACK && keyEvent.getAction() == 1) {
            return onClickBack();
        }
        return false;
    }

    protected void onClickOk() {
        closeDialog();
    }

    protected boolean onClickBack() {
        closeDialog();
        return true;
    }

    protected void showDialog(Fragment fragment, String str, int i) {
        FragmentManager fragmentManager = getFragmentManager();
        if (fragmentManager == null) {
            return;
        }
        fragment.setTargetFragment(this, i);
        FragmentTransaction fragmentTransactionBeginTransaction = fragmentManager.beginTransaction();
        fragmentTransactionBeginTransaction.add(C1007R.id.entire_setting_dialog, fragment, str);
        fragmentTransactionBeginTransaction.commit();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void closeDialog() {
        onCloseDialog();
        FragmentManager fragmentManager = getFragmentManager();
        if (fragmentManager != null) {
            fragmentManager.beginTransaction().remove(this).commit();
        }
    }

    private static class KeyEventListenerImpl implements KeyEventNotifier.KeyEventListener {
        private BaseDialog mFragment;

        private KeyEventListenerImpl() {
        }

        void setFragment(BaseDialog baseDialog) {
            this.mFragment = baseDialog;
        }

        @Override // com.sonymobile.cinemapro.KeyEventNotifier.KeyEventListener
        public boolean onKeyEvent(KeyEventTranslator.TranslatedKeyCode translatedKeyCode, KeyEvent keyEvent) {
            return this.mFragment.onKeyEvent(translatedKeyCode, keyEvent);
        }
    }

    protected View getInitialFocusView() {
        View view = getView();
        if (view != null) {
            return (TextView) view.findViewById(C1007R.id.top_title);
        }
        return null;
    }

    protected void changeEnabled(boolean z) {
        View view = getView();
        if (view != null) {
            view.findViewById(C1007R.id.entire_setting_dialog).setEnabled(z);
        }
    }

    public boolean isEnabled() {
        View view = getView();
        if (view == null) {
            return true;
        }
        return view.findViewById(C1007R.id.entire_setting_dialog).isEnabled();
    }
}
