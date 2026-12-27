package com.sonyericsson.album.video.common;

import android.app.Activity;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Insets;
import android.graphics.Point;
import android.graphics.Rect;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.view.WindowMetrics;
import com.sonyericsson.album.common.util.SeascapeModeUtil;

/* JADX INFO: loaded from: classes.dex */
public final class WindowUtils {
    public static Point getWindowSize(Activity activity) {
        Resources resources = activity.getResources();
        Window window = activity.getWindow();
        if (resources == null || window == null) {
            return null;
        }
        return getDisplaySize(activity);
    }

    public static Point getDisplaySize(Context context) {
        Point point = new Point();
        context.getDisplay().getSize(point);
        return point;
    }

    public static void adjustHorizontalPaddingForNavibar(View view, Activity activity) {
        if (activity == null) {
            return;
        }
        if (SeascapeModeUtil.isInSeascapeMode(activity)) {
            adjustPaddingStartForNavibar(view, activity);
        } else {
            adjustPaddingEndForNavibar(view, activity);
        }
    }

    public static void adjustPaddingEndForNavibar(View view, Activity activity) {
        if (view == null || activity == null) {
            return;
        }
        view.setPadding(0, view.getPaddingTop(), getHorizontalPaddingForNavibar(activity), view.getPaddingBottom());
    }

    private static void adjustPaddingStartForNavibar(View view, Activity activity) {
        if (view == null || activity == null) {
            return;
        }
        view.setPadding(getHorizontalPaddingForNavibar(activity), view.getPaddingTop(), 0, view.getPaddingBottom());
    }

    public static void adjustHorizontalMarginForNavibar(View view, Activity activity) {
        if (activity == null) {
            return;
        }
        if (SeascapeModeUtil.isInSeascapeMode(activity)) {
            adjustMarginStartForNavibar(view, activity);
        } else {
            adjustMarginEndForNavibar(view, activity);
        }
    }

    private static void adjustMarginEndForNavibar(View view, Activity activity) {
        if (view == null || activity == null) {
            return;
        }
        int horizontalPaddingForNavibar = getHorizontalPaddingForNavibar(activity);
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
        if (marginLayoutParams != null) {
            marginLayoutParams.setMargins(0, marginLayoutParams.topMargin, horizontalPaddingForNavibar, marginLayoutParams.bottomMargin);
            view.setLayoutParams(marginLayoutParams);
            view.requestLayout();
        }
    }

    private static void adjustMarginStartForNavibar(View view, Activity activity) {
        if (view == null || activity == null) {
            return;
        }
        int horizontalPaddingForNavibar = getHorizontalPaddingForNavibar(activity);
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
        if (marginLayoutParams != null) {
            marginLayoutParams.setMargins(horizontalPaddingForNavibar, marginLayoutParams.topMargin, 0, marginLayoutParams.bottomMargin);
            view.setLayoutParams(marginLayoutParams);
            view.requestLayout();
        }
    }

    public static void adjustPaddingBottomForNavibar(View view, Activity activity) {
        if (view == null || activity == null) {
            return;
        }
        view.setPadding(view.getPaddingLeft(), view.getPaddingTop(), view.getPaddingRight(), getPaddingBottomForNavibar(activity));
    }

    private static int getHorizontalPaddingForNavibar(Activity activity) {
        Insets insetsIgnoringVisibility = ((WindowManager) activity.getSystemService("window")).getCurrentWindowMetrics().getWindowInsets().getInsetsIgnoringVisibility(WindowInsets.Type.navigationBars() | WindowInsets.Type.displayCutout());
        return insetsIgnoringVisibility.right == 0 ? insetsIgnoringVisibility.left : insetsIgnoringVisibility.right;
    }

    private static int getPaddingBottomForNavibar(Activity activity) {
        return ((WindowManager) activity.getSystemService("window")).getCurrentWindowMetrics().getWindowInsets().getInsetsIgnoringVisibility(WindowInsets.Type.navigationBars() | WindowInsets.Type.displayCutout()).bottom;
    }

    public static Rect getDisplayRectSize(Context context) {
        WindowMetrics currentWindowMetrics = ((WindowManager) context.getSystemService("window")).getCurrentWindowMetrics();
        Insets insetsIgnoringVisibility = currentWindowMetrics.getWindowInsets().getInsetsIgnoringVisibility(WindowInsets.Type.navigationBars() | WindowInsets.Type.displayCutout());
        int i = insetsIgnoringVisibility.right + insetsIgnoringVisibility.left;
        int i2 = insetsIgnoringVisibility.top + insetsIgnoringVisibility.bottom;
        Rect bounds = currentWindowMetrics.getBounds();
        return new Rect(0, 0, bounds.width() - i, bounds.height() - i2);
    }
}
