package com.sonymobile.cinemapro;

import android.content.Intent;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import androidx.appcompat.app.AppCompatActivity;
import com.sonyericsson.cameracommon.utility.CommonUtility;
import com.sonyericsson.cameracommon.utility.PermissionsUtil;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.setting.CinemaSettingKeys;
import com.sonymobile.cinemapro.setting.CinemaSettings;
import com.sonymobile.cinemapro.view.LayoutDependencyResolver;
import com.sonymobile.cinemapro.view.tutorial.TutorialController;
import com.sonymobile.cinemapro.view.tutorial.TutorialType;
import com.sonymobile.cinemapro.view.widget.SplashScreen;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class CinemaProFirstBootActivity extends AppCompatActivity {
    public static final String EXTRA_FIRST_BOOT = "extra_first_boot";
    private static final String[] NOTIFICATION_PERMISSION = {"android.permission.POST_NOTIFICATIONS"};
    private static final int REQUEST_CODE_FOR_PERMISSION = 256;
    private ViewGroup mRootView = null;
    private TutorialController mTutorial = null;
    private SplashScreen mSplashScreen = null;
    private boolean mIsFinishedPlaybackSplash = false;
    private final TutorialController.OnClickButtonListener mOnClickTutorialButtonListener = new TutorialController.OnClickButtonListener() { // from class: com.sonymobile.cinemapro.CinemaProFirstBootActivity.3
        @Override // com.sonymobile.cinemapro.view.tutorial.TutorialController.OnClickButtonListener
        public void onClose(List<TutorialType> list) {
            CinemaProFirstBootActivity.this.mTutorial.close();
            if (!PermissionsUtil.arePermissionsGranted(CinemaProFirstBootActivity.this, CinemaProFirstBootActivity.NOTIFICATION_PERMISSION) && !((Boolean) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_REQUEST_TUTORIAL)).booleanValue()) {
                CinemaProFirstBootActivity.this.requestPermissions(CinemaProFirstBootActivity.NOTIFICATION_PERMISSION, 256);
            } else {
                CinemaProFirstBootActivity.this.setupCompleted();
            }
        }
    };

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        if (CamLog.DEBUG) {
            CamLog.m77d("onCreate() E");
        }
        super.onCreate(bundle);
        if (!((Boolean) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_REQUEST_TUTORIAL)).booleanValue() && !((Boolean) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_REQUEST_CTA_PERMISSION)).booleanValue() && CommonUtility.isCtaPackageInstalled(this)) {
            startActivity(new Intent(this, (Class<?>) CtaDataConsentActivity.class));
            finish();
            return;
        }
        getWindow().addFlags(256);
        getWindow().addFlags(512);
        setContentView(C1007R.layout.activity_cinema_pro_first_boot);
        ViewGroup viewGroup = (ViewGroup) findViewById(C1007R.id.setup_wizard_root_view);
        this.mRootView = viewGroup;
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) viewGroup.getLayoutParams();
        marginLayoutParams.setMargins(marginLayoutParams.leftMargin, marginLayoutParams.topMargin, LayoutDependencyResolver.getNavigationBarMargin(this), marginLayoutParams.bottomMargin);
        this.mRootView.setLayoutParams(marginLayoutParams);
        TutorialController tutorialController = new TutorialController(this.mRootView);
        this.mTutorial = tutorialController;
        tutorialController.setOnClickTutorialButtonListener(this.mOnClickTutorialButtonListener);
        if (!((Boolean) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_REQUEST_TUTORIAL)).booleanValue()) {
            SplashScreen splashScreen = (SplashScreen) findViewById(C1007R.id.splash_screen);
            this.mSplashScreen = splashScreen;
            splashScreen.setOnFinishListener(new SplashScreen.OnFinishListener() { // from class: com.sonymobile.cinemapro.CinemaProFirstBootActivity.1
                @Override // com.sonymobile.cinemapro.view.widget.SplashScreen.OnFinishListener
                public void onFinish() {
                    if (CinemaProFirstBootActivity.this.mRootView != null && CinemaProFirstBootActivity.this.mRootView.isAttachedToWindow()) {
                        CinemaProFirstBootActivity.this.openTutorial();
                    } else {
                        CinemaProFirstBootActivity.this.mIsFinishedPlaybackSplash = true;
                    }
                }
            });
            this.mSplashScreen.show(true);
            this.mRootView.getViewTreeObserver().addOnWindowAttachListener(new ViewTreeObserver.OnWindowAttachListener() { // from class: com.sonymobile.cinemapro.CinemaProFirstBootActivity.2
                @Override // android.view.ViewTreeObserver.OnWindowAttachListener
                public void onWindowAttached() {
                    if (CamLog.DEBUG) {
                        CamLog.m77d("onWindowAttached() E");
                    }
                    if (CinemaProFirstBootActivity.this.mIsFinishedPlaybackSplash) {
                        CinemaProFirstBootActivity.this.openTutorial();
                    }
                    if (CamLog.DEBUG) {
                        CamLog.m77d("onWindowAttached() X");
                    }
                }

                @Override // android.view.ViewTreeObserver.OnWindowAttachListener
                public void onWindowDetached() {
                    if (CamLog.DEBUG) {
                        CamLog.m77d("onWindowDetached() E");
                    }
                    if (CamLog.DEBUG) {
                        CamLog.m77d("onWindowDetached() X");
                    }
                }
            });
        } else {
            openTutorial();
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("onCreate() X");
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        if (CamLog.DEBUG) {
            CamLog.m77d("onResume() E");
        }
        WindowInsetsController windowInsetsController = getWindow().getDecorView().getWindowInsetsController();
        if (windowInsetsController != null) {
            windowInsetsController.hide(WindowInsets.Type.statusBars());
            windowInsetsController.setSystemBarsBehavior(2);
        }
        SplashScreen splashScreen = this.mSplashScreen;
        if (splashScreen != null && splashScreen.isShowing()) {
            this.mSplashScreen.resume();
        }
        super.onResume();
        if (CamLog.DEBUG) {
            CamLog.m77d("onResume() X");
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        if (CamLog.DEBUG) {
            CamLog.m77d("onPause() E");
        }
        SplashScreen splashScreen = this.mSplashScreen;
        if (splashScreen != null && splashScreen.isShowing()) {
            this.mSplashScreen.pause();
        }
        super.onPause();
        if (CamLog.DEBUG) {
            CamLog.m77d("onPause() X");
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity, androidx.core.app.ActivityCompat.OnRequestPermissionsResultCallback
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        if (i == 256) {
            setupCompleted();
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        if (this.mTutorial.backToPreviousPage()) {
            return;
        }
        super.onBackPressed();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        if (i == 27) {
            return true;
        }
        return super.onKeyDown(i, keyEvent);
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i, KeyEvent keyEvent) {
        if (i == 27) {
            return true;
        }
        return super.onKeyUp(i, keyEvent);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setupCompleted() {
        CinemaSettings.getInstance().set(CinemaSettingKeys.KEY_REQUEST_TUTORIAL, true);
        CinemaSettings.getInstance().apply();
        Intent intent = new Intent(this, (Class<?>) CinemaProActivity.class);
        intent.putExtra(EXTRA_FIRST_BOOT, true);
        startActivity(intent);
        if (isFinishing()) {
            return;
        }
        finish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openTutorial() {
        if (this.mTutorial != null) {
            ArrayList arrayList = new ArrayList();
            arrayList.add(TutorialType.CINEMA_WIZARD);
            this.mTutorial.open(new TutorialController.OpenType(arrayList, true), null);
        }
    }
}
