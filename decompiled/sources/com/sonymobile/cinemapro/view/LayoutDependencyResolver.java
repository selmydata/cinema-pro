package com.sonymobile.cinemapro.view;

import android.content.Context;
import android.graphics.Point;
import android.graphics.Rect;
import com.sonyericsson.cameracommon.utility.LayoutOrientationResolver;
import com.sonyericsson.cameracommon.utility.ResourceUtil;
import com.sonymobile.cinemapro.C1007R;

/* JADX INFO: loaded from: classes.dex */
public class LayoutDependencyResolver {
    private static final float SCREEN_ASPECT_EIGHTEEN_NINE = 2.0f;
    private static final float SCREEN_ASPECT_NOT_DEFINED = -1.0f;
    private static final float SCREEN_ASPECT_SIXTEEN_NINE = 1.7777778f;
    private static final float SCREEN_ASPECT_TWENTYONE_NINE = 2.3333333f;
    private static final String TAG = "LayoutDependencyResolver";

    public enum SystemBarStatus {
        ALWAYS_CANCELED,
        REGION_OVERLAID
    }

    public enum ScreenAspect {
        NOT_DEFINED(-1.0f),
        SIXTEEN_NINE(LayoutDependencyResolver.SCREEN_ASPECT_SIXTEEN_NINE),
        EIGHTEEN_NINE(2.0f),
        TWENTYONE_NINE(LayoutDependencyResolver.SCREEN_ASPECT_TWENTYONE_NINE);

        private final float mScreenAspectRatio;

        ScreenAspect(float f) {
            this.mScreenAspectRatio = f;
        }

        public float getScreenAspectRatio() {
            return this.mScreenAspectRatio;
        }
    }

    public static Rect getViewFinderSize(Context context) {
        Point point = new Point();
        context.getDisplay().getRealSize(point);
        return cropWithAspectRatio(point, (Math.max(point.x, point.y) * 1.0f) / Math.min(point.x, point.y));
    }

    private static Rect cropWithAspectRatio(Point point, float f) {
        float fMax = Math.max(point.x, point.y);
        float fMin = Math.min(point.x, point.y);
        if (fMax / fMin < f) {
            return new Rect(0, 0, (int) Math.ceil(fMax), (int) Math.ceil(fMax / f));
        }
        return new Rect(0, 0, (int) Math.ceil(f * fMin), (int) Math.ceil(fMin));
    }

    public static Rect getSurfaceViewRect(Context context, float f, ScreenAspect screenAspect) {
        Rect rectAccordingToLayoutOrientation = LayoutOrientationResolver.getInstance().getRectAccordingToLayoutOrientation(getViewFinderSize(context));
        if (f > rectAccordingToLayoutOrientation.width() / rectAccordingToLayoutOrientation.height()) {
            if (screenAspect == ScreenAspect.EIGHTEEN_NINE && Math.abs(f - 0.5625f) < 0.01f) {
                int iHeight = rectAccordingToLayoutOrientation.height() - ResourceUtil.getDimensionPixelSize(context, context.getPackageName(), C1007R.dimen.navigator_container_width);
                return new Rect(0, 0, (int) (iHeight * f), iHeight);
            }
            if (Math.abs(f - 1.0f) < 0.01f) {
                return new Rect(0, rectAccordingToLayoutOrientation.width() / 3, rectAccordingToLayoutOrientation.width(), (rectAccordingToLayoutOrientation.width() * 4) / 3);
            }
            return new Rect(0, 0, rectAccordingToLayoutOrientation.width(), (int) (rectAccordingToLayoutOrientation.width() / f));
        }
        if (screenAspect == ScreenAspect.EIGHTEEN_NINE && Math.abs(f - SCREEN_ASPECT_SIXTEEN_NINE) < 0.01f) {
            int iWidth = rectAccordingToLayoutOrientation.width() - ResourceUtil.getDimensionPixelSize(context, context.getPackageName(), C1007R.dimen.navigator_container_width);
            return new Rect(0, 0, iWidth, (int) (iWidth / f));
        }
        if (Math.abs(f - 1.0f) < 0.01f) {
            return new Rect(rectAccordingToLayoutOrientation.height() / 3, 0, (rectAccordingToLayoutOrientation.height() * 4) / 3, rectAccordingToLayoutOrientation.height());
        }
        return new Rect(0, 0, (int) (rectAccordingToLayoutOrientation.height() * f), rectAccordingToLayoutOrientation.height());
    }

    public static SystemBarStatus getCurrentSystemBarStatus(Context context) {
        return SystemBarStatus.REGION_OVERLAID;
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.view.LayoutDependencyResolver$1 */
    static /* synthetic */ class C11811 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$view$LayoutDependencyResolver$SystemBarStatus */
        static final /* synthetic */ int[] f290xf95b3f6c;

        static {
            int[] iArr = new int[SystemBarStatus.values().length];
            f290xf95b3f6c = iArr;
            try {
                iArr[SystemBarStatus.ALWAYS_CANCELED.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f290xf95b3f6c[SystemBarStatus.REGION_OVERLAID.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    public static int getNavigationBarMargin(Context context) {
        int i = C11811.f290xf95b3f6c[getCurrentSystemBarStatus(context).ordinal()];
        if (i == 1) {
            return 0;
        }
        if (i == 2) {
            int identifier = context.getResources().getIdentifier("navigation_bar_height", "dimen", "android");
            if (identifier > 0) {
                return context.getResources().getDimensionPixelSize(identifier);
            }
            return context.getResources().getDimensionPixelSize(C1007R.dimen.navigationbar_width);
        }
        throw new IllegalStateException("getNavigationBarMargin(): Unknown navigation bar status");
    }
}
