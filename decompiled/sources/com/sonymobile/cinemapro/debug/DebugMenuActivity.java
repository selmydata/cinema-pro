package com.sonymobile.cinemapro.debug;

import android.os.Bundle;
import androidx.fragment.app.FragmentActivity;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.common.util.ActivityExtensionsKt;
import com.sonymobile.cinemapro.common.util.ViewExtensionsKt;
import com.sonymobile.cinemapro.common.util.debug.DebugParameterUtils;
import kotlin.Metadata;

/* JADX INFO: compiled from: DebugMenuActivity.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0012\u0010\u0003\u001a\u00020\u00042\b\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014¨\u0006\u0007"}, m89d2 = {"Lcom/sonymobile/cinemapro/debug/DebugMenuActivity;", "Landroidx/fragment/app/FragmentActivity;", "()V", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class DebugMenuActivity extends FragmentActivity {
    @Override // androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        if (DebugParameterUtils.INSTANCE.isUserBuild()) {
            finish();
            return;
        }
        setContentView(C1007R.layout.activity_debug_menu);
        ViewExtensionsKt.reserveSystemBarMargin(ActivityExtensionsKt.getActivityRootView(this));
        if (savedInstanceState == null) {
            getSupportFragmentManager().beginTransaction().replace(C1007R.id.content_frame, new DebugMenuFragment(), null).commit();
        }
    }
}
