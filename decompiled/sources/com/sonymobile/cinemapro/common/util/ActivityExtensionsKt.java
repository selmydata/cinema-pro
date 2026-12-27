package com.sonymobile.cinemapro.common.util;

import android.R;
import android.app.Activity;
import android.view.View;
import android.view.ViewGroup;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ActivityExtensions.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000\f\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u001a\n\u0010\u0000\u001a\u00020\u0001*\u00020\u0002¨\u0006\u0003"}, m89d2 = {"getActivityRootView", "Landroid/view/View;", "Landroid/app/Activity;", "common_release"}, m90k = 2, m91mv = {1, 9, 0}, m93xi = 48)
public final class ActivityExtensionsKt {
    public static final View getActivityRootView(Activity activity) {
        Intrinsics.checkNotNullParameter(activity, "<this>");
        View childAt = ((ViewGroup) activity.getWindow().getDecorView().findViewById(R.id.content)).getChildAt(0);
        Intrinsics.checkNotNullExpressionValue(childAt, "getChildAt(...)");
        return childAt;
    }
}
