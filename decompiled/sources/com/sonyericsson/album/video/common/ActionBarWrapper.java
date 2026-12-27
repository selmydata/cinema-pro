package com.sonyericsson.album.video.common;

import android.R;
import android.app.Activity;
import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Outline;
import android.graphics.drawable.Drawable;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.ViewPropertyAnimator;
import android.view.WindowInsets;
import android.view.WindowManager;
import androidx.appcompat.app.ActionBar;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.widget.Toolbar;
import com.sonyericsson.album.video.C0686R;

/* JADX INFO: loaded from: classes.dex */
public class ActionBarWrapper {
    private static final int ACTION_BAR_FADE_ANIM_DURATION = 175;
    private final ActionBar mActionBar;
    private final View mActionBarView;
    private final ActionBarVisibilityController mActionBarVisController;
    private final Activity mActivity;
    private final View mBackgroundView;
    private final ViewColorAlphaAnimController mBgAlphaAnimController;
    private final int mDefaultAppBarElevation;
    private final int mHeaderColor;
    private boolean mIsEnableActionBarShadow;
    private int mOrientation;
    private final int mRootViewId;
    private final int mTitleTextStyleId;
    private final TransparentSolidDrawable mTransparentSolidDrawable;
    private final View mWrapperView;

    public interface IActionBarWrapperAccessible {
        ActionBarWrapper getActionBarWrapper();
    }

    public static int getActionBarHeight(Context context) {
        if (context == null) {
            throw new IllegalArgumentException("null context is not allowed");
        }
        TypedValue typedValue = new TypedValue();
        if (context.getTheme().resolveAttribute(R.attr.actionBarSize, typedValue, true)) {
            return context.getResources().getDimensionPixelSize(typedValue.resourceId);
        }
        return 0;
    }

    public static ActionBarWrapper get(Object obj) {
        if (obj instanceof IActionBarWrapperAccessible) {
            return ((IActionBarWrapperAccessible) obj).getActionBarWrapper();
        }
        return null;
    }

    public ActionBarWrapper(Activity activity, int i) {
        this(activity, i, 0);
    }

    public ActionBarWrapper(Activity activity, int i, int i2) {
        TransparentSolidDrawable transparentSolidDrawable = new TransparentSolidDrawable();
        this.mTransparentSolidDrawable = transparentSolidDrawable;
        this.mActivity = activity;
        this.mRootViewId = i;
        View viewFindViewById = activity.findViewById(i);
        if (viewFindViewById != null) {
            viewFindViewById.addOnLayoutChangeListener(new View.OnLayoutChangeListener() { // from class: com.sonyericsson.album.video.common.ActionBarWrapper.1
                @Override // android.view.View.OnLayoutChangeListener
                public void onLayoutChange(View view, int i3, int i4, int i5, int i6, int i7, int i8, int i9, int i10) {
                    ActionBarWrapper.this.adjustBackgroundViewSize();
                }
            });
        }
        this.mDefaultAppBarElevation = activity.getResources().getDimensionPixelSize(C0686R.dimen.action_bar_elevation);
        View viewFindViewById2 = activity.findViewById(C0686R.id.toolbar_wrapper);
        this.mWrapperView = viewFindViewById2;
        transparentSolidDrawable.setSolid();
        viewFindViewById2.setBackground(transparentSolidDrawable);
        if (DeviceProperty.isLollipopOrLater()) {
            setOutlineProvider();
        }
        this.mHeaderColor = ResourceUtils.getColor(activity, C0686R.color.material_primary_dark);
        this.mActionBarView = activity.findViewById(C0686R.id.toolbar);
        View viewFindViewById3 = viewFindViewById2.findViewById(C0686R.id.toolbar_background);
        this.mBackgroundView = viewFindViewById3;
        this.mTitleTextStyleId = i2;
        this.mOrientation = activity.getResources().getConfiguration().orientation;
        this.mActionBar = ((AppCompatActivity) activity).getSupportActionBar();
        adjustBackgroundViewSize();
        resizeActionBar();
        if (viewFindViewById3 != null) {
            this.mBgAlphaAnimController = new ViewColorAlphaAnimController(viewFindViewById3);
        } else {
            this.mBgAlphaAnimController = null;
        }
        this.mActionBarVisController = new ActionBarVisibilityController();
    }

    public void onConfigurationChanged(Configuration configuration) {
        if (this.mActionBarView == null || this.mOrientation == configuration.orientation) {
            return;
        }
        adjustBackgroundViewSize();
        resizeActionBar();
        this.mOrientation = configuration.orientation;
    }

    public void setTitle(CharSequence charSequence) {
        this.mActionBar.setTitle(charSequence);
    }

    public void setTitle(int i) {
        this.mActionBar.setTitle(i);
    }

    public CharSequence getTitle() {
        return this.mActionBar.getTitle();
    }

    public void setHomeAsUpIndicatorResource(Drawable drawable, CharSequence charSequence) {
        if (drawable == null) {
            drawable = ResourceUtils.getDrawable(this.mActivity, C0686R.drawable.ic_ab_back);
        }
        if (drawable != null) {
            drawable.setAutoMirrored(true);
            this.mActionBar.setHomeAsUpIndicator(drawable);
        }
        this.mActionBar.setHomeActionContentDescription(charSequence);
    }

    public void setDisplayHomeAsUpEnabled(boolean z) {
        if (z) {
            this.mActionBar.setDisplayHomeAsUpEnabled(true);
        }
    }

    public boolean isShowing() {
        return this.mActionBarVisController.isShowing();
    }

    public void hide(boolean z) {
        this.mActionBarVisController.hide(z);
    }

    public void show(boolean z) {
        this.mActionBarVisController.show(z);
    }

    public void setBackgroundColorAlpha(float f) {
        if (this.mBackgroundView != null) {
            ViewColorAlphaAnimController viewColorAlphaAnimController = this.mBgAlphaAnimController;
            if (viewColorAlphaAnimController != null) {
                viewColorAlphaAnimController.cancel();
            }
            this.mBackgroundView.setAlpha(f);
        }
        setActionBarElevation(this.mDefaultAppBarElevation * f);
    }

    public void setBackgroundDrawable(Drawable drawable) {
        this.mActionBar.setBackgroundDrawable(drawable);
    }

    public void addOnMenuVisibilityListener(ActionBar.OnMenuVisibilityListener onMenuVisibilityListener) {
        this.mActionBar.addOnMenuVisibilityListener(onMenuVisibilityListener);
    }

    public void removeOnMenuVisibilityListener(ActionBar.OnMenuVisibilityListener onMenuVisibilityListener) {
        this.mActionBar.removeOnMenuVisibilityListener(onMenuVisibilityListener);
    }

    public void showBackgroundColorWithoutAnimation(Activity activity) {
        ViewColorAlphaAnimController viewColorAlphaAnimController = this.mBgAlphaAnimController;
        if (viewColorAlphaAnimController != null) {
            viewColorAlphaAnimController.setColorAndAlphaAnim(true, this.mHeaderColor);
        }
        this.mIsEnableActionBarShadow = true;
        setActionBarShadow(true, false);
        setBackgroundColorAlpha(1.0f);
    }

    private void setActionBarShadow(boolean z, boolean z2) {
        if (DeviceProperty.isLollipopOrLater()) {
            if (z) {
                ViewPropertyAnimator viewPropertyAnimatorAnimate = this.mWrapperView.animate();
                if (z2 && viewPropertyAnimatorAnimate != null) {
                    viewPropertyAnimatorAnimate.z(this.mDefaultAppBarElevation);
                    viewPropertyAnimatorAnimate.setDuration(175L);
                    viewPropertyAnimatorAnimate.start();
                    return;
                }
                this.mWrapperView.setZ(this.mDefaultAppBarElevation);
                return;
            }
            this.mWrapperView.setZ(0.0f);
        }
    }

    private void setActionBarElevation(float f) {
        if (DeviceProperty.isLollipopOrLater() && this.mIsEnableActionBarShadow) {
            this.mWrapperView.setTranslationZ(f);
        }
    }

    private void resizeActionBar() {
        View view = this.mActionBarView;
        if (view instanceof Toolbar) {
            Toolbar toolbar = (Toolbar) view;
            int i = this.mTitleTextStyleId;
            if (i > 0) {
                toolbar.setTitleTextAppearance(this.mActivity, i);
            }
            int actionBarHeight = getActionBarHeight(this.mActivity);
            ViewGroup.LayoutParams layoutParams = toolbar.getLayoutParams();
            layoutParams.height = actionBarHeight;
            WindowUtils.adjustHorizontalPaddingForNavibar(this.mWrapperView, this.mActivity);
            toolbar.setLayoutParams(layoutParams);
            toolbar.setMinimumHeight(actionBarHeight);
            toolbar.requestLayout();
            View view2 = this.mBackgroundView;
            if (view2 != null) {
                view2.requestLayout();
            }
        }
    }

    public void updateHorizontalPaddingForNavibar() {
        WindowUtils.adjustHorizontalPaddingForNavibar(this.mWrapperView, this.mActivity);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void adjustBackgroundViewSize() {
        ViewGroup.LayoutParams layoutParams;
        int actionBarHeight;
        View view = this.mBackgroundView;
        if (view == null || (layoutParams = view.getLayoutParams()) == null || layoutParams.height == (actionBarHeight = ((WindowManager) this.mActivity.getSystemService("window")).getCurrentWindowMetrics().getWindowInsets().getInsetsIgnoringVisibility(WindowInsets.Type.statusBars() | WindowInsets.Type.displayCutout()).top + getActionBarHeight(this.mActivity))) {
            return;
        }
        layoutParams.height = actionBarHeight;
        this.mBackgroundView.setLayoutParams(layoutParams);
    }

    private void setOutlineProvider() {
        this.mWrapperView.setOutlineProvider(new ViewOutlineProvider() { // from class: com.sonyericsson.album.video.common.ActionBarWrapper.2
            @Override // android.view.ViewOutlineProvider
            public void getOutline(View view, Outline outline) {
                outline.setRect(view.getLeft() - ActionBarWrapper.this.mDefaultAppBarElevation, (0 - ((int) ActionBarWrapper.this.mWrapperView.getY())) - ActionBarWrapper.this.mDefaultAppBarElevation, view.getRight() + ActionBarWrapper.this.mDefaultAppBarElevation, view.getBottom());
            }
        });
    }

    private class ActionBarVisibilityController {
        private final Runnable mHideEndAction;
        private boolean mIsShowing;

        private ActionBarVisibilityController() {
            this.mHideEndAction = new Runnable() { // from class: com.sonyericsson.album.video.common.ActionBarWrapper.ActionBarVisibilityController.1
                @Override // java.lang.Runnable
                public void run() {
                    ActionBarWrapper.this.mActionBar.hide();
                    ActionBarWrapper.this.mWrapperView.setVisibility(8);
                }
            };
            this.mIsShowing = true;
        }

        void show(boolean z) {
            ActionBarWrapper.this.mActionBarView.animate().cancel();
            ActionBarWrapper.this.mWrapperView.setVisibility(0);
            ActionBarWrapper.this.mActionBar.show();
            if (!z) {
                ActionBarWrapper.this.mActionBarView.setAlpha(1.0f);
                this.mIsShowing = true;
            } else {
                ActionBarWrapper.this.mActionBarView.animate().alpha(1.0f).setDuration(175L).start();
                this.mIsShowing = true;
            }
        }

        void hide(boolean z) {
            ActionBarWrapper.this.mActionBarView.animate().cancel();
            if (!z) {
                this.mHideEndAction.run();
                this.mIsShowing = false;
            } else {
                ActionBarWrapper.this.mActionBarView.animate().alpha(0.0f).setDuration(175L).withEndAction(this.mHideEndAction).start();
                this.mIsShowing = false;
            }
        }

        boolean isShowing() {
            return this.mIsShowing;
        }
    }

    public static void show(Activity activity) {
        if (activity == null) {
            throw new IllegalArgumentException("Activity cannot be null");
        }
        if (activity instanceof AppCompatActivity) {
            ActionBar supportActionBar = ((AppCompatActivity) activity).getSupportActionBar();
            if (supportActionBar != null) {
                supportActionBar.show();
                return;
            }
            return;
        }
        ActionBarWrapper actionBarWrapper = get(activity);
        if (actionBarWrapper != null) {
            actionBarWrapper.show(false);
        }
    }

    public static void hide(Activity activity) {
        if (activity == null) {
            throw new IllegalArgumentException("Activity cannot be null");
        }
        if (activity instanceof AppCompatActivity) {
            ActionBar supportActionBar = ((AppCompatActivity) activity).getSupportActionBar();
            if (supportActionBar != null) {
                supportActionBar.hide();
                return;
            }
            return;
        }
        ActionBarWrapper actionBarWrapper = get(activity);
        if (actionBarWrapper != null) {
            actionBarWrapper.hide(false);
        }
    }

    public static void setTitle(Activity activity, int i) {
        if (activity == null) {
            throw new IllegalArgumentException("Activity cannot be null");
        }
        if (activity instanceof AppCompatActivity) {
            ActionBar supportActionBar = ((AppCompatActivity) activity).getSupportActionBar();
            if (supportActionBar != null) {
                supportActionBar.setTitle(i);
                return;
            }
            return;
        }
        android.app.ActionBar actionBar = activity.getActionBar();
        if (actionBar != null) {
            actionBar.setTitle(i);
        }
    }

    public static void setTitle(Activity activity, String str) {
        if (activity == null) {
            throw new IllegalArgumentException("Activity cannot be null");
        }
        if (activity instanceof AppCompatActivity) {
            ActionBar supportActionBar = ((AppCompatActivity) activity).getSupportActionBar();
            if (supportActionBar != null) {
                supportActionBar.setTitle(str);
                return;
            }
            return;
        }
        android.app.ActionBar actionBar = activity.getActionBar();
        if (actionBar != null) {
            actionBar.setTitle(str);
        }
    }
}
