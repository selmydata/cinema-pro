package com.sonymobile.cinemapro.util;

import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityManager;
import com.sonymobile.cinemapro.CinemaProApplication;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AccessibilityUtil.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0006\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u0001J\u000e\u0010\u000f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u0001J\u001e\u0010\u0010\u001a\u00020\r2\b\u0010\u0011\u001a\u0004\u0018\u00010\u00122\f\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\r0\u0014R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010\u0005\u001a\u00020\u0006X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0007\"\u0004\b\b\u0010\tR\u001a\u0010\n\u001a\u00020\u0006X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\n\u0010\u0007\"\u0004\b\u000b\u0010\t¨\u0006\u0015"}, m89d2 = {"Lcom/sonymobile/cinemapro/util/AccessibilityUtil;", "", "()V", "accessibilityManager", "Landroid/view/accessibility/AccessibilityManager;", "isAccessibilityEnbaled", "", "()Z", "setAccessibilityEnbaled", "(Z)V", "isTalkBackEnabled", "setTalkBackEnabled", "register", "", "listener", "unregister", "watchFocused", "view", "Landroid/view/View;", "onFocused", "Lkotlin/Function0;", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class AccessibilityUtil {
    public static final AccessibilityUtil INSTANCE;
    private static AccessibilityManager accessibilityManager;
    private static boolean isAccessibilityEnbaled;
    private static boolean isTalkBackEnabled;

    private AccessibilityUtil() {
    }

    public final boolean isAccessibilityEnbaled() {
        return isAccessibilityEnbaled;
    }

    public final void setAccessibilityEnbaled(boolean z) {
        isAccessibilityEnbaled = z;
    }

    public final boolean isTalkBackEnabled() {
        return isTalkBackEnabled;
    }

    public final void setTalkBackEnabled(boolean z) {
        isTalkBackEnabled = z;
    }

    static {
        AccessibilityUtil accessibilityUtil = new AccessibilityUtil();
        INSTANCE = accessibilityUtil;
        Object systemService = CinemaProApplication.getContext().getSystemService("accessibility");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.view.accessibility.AccessibilityManager");
        AccessibilityManager accessibilityManager2 = (AccessibilityManager) systemService;
        accessibilityManager = accessibilityManager2;
        if (accessibilityManager2 != null) {
            isAccessibilityEnbaled = accessibilityManager2.isEnabled();
            isTalkBackEnabled = accessibilityManager2.isTouchExplorationEnabled();
        }
        accessibilityUtil.register(new AccessibilityManager.TouchExplorationStateChangeListener() { // from class: com.sonymobile.cinemapro.util.AccessibilityUtil$$ExternalSyntheticLambda0
            @Override // android.view.accessibility.AccessibilityManager.TouchExplorationStateChangeListener
            public final void onTouchExplorationStateChanged(boolean z) {
                AccessibilityUtil.isTalkBackEnabled = z;
            }
        });
        accessibilityUtil.register(new AccessibilityManager.AccessibilityStateChangeListener() { // from class: com.sonymobile.cinemapro.util.AccessibilityUtil$$ExternalSyntheticLambda1
            @Override // android.view.accessibility.AccessibilityManager.AccessibilityStateChangeListener
            public final void onAccessibilityStateChanged(boolean z) {
                AccessibilityUtil.isAccessibilityEnbaled = z;
            }
        });
    }

    public final void register(Object listener) {
        AccessibilityManager accessibilityManager2;
        Intrinsics.checkNotNullParameter(listener, "listener");
        if (listener instanceof AccessibilityManager.TouchExplorationStateChangeListener) {
            AccessibilityManager accessibilityManager3 = accessibilityManager;
            if (accessibilityManager3 != null) {
                accessibilityManager3.addTouchExplorationStateChangeListener((AccessibilityManager.TouchExplorationStateChangeListener) listener);
                return;
            }
            return;
        }
        if (!(listener instanceof AccessibilityManager.AccessibilityStateChangeListener) || (accessibilityManager2 = accessibilityManager) == null) {
            return;
        }
        accessibilityManager2.addAccessibilityStateChangeListener((AccessibilityManager.AccessibilityStateChangeListener) listener);
    }

    public final void unregister(Object listener) {
        AccessibilityManager accessibilityManager2;
        Intrinsics.checkNotNullParameter(listener, "listener");
        if (listener instanceof AccessibilityManager.TouchExplorationStateChangeListener) {
            AccessibilityManager accessibilityManager3 = accessibilityManager;
            if (accessibilityManager3 != null) {
                accessibilityManager3.removeTouchExplorationStateChangeListener((AccessibilityManager.TouchExplorationStateChangeListener) listener);
                return;
            }
            return;
        }
        if (!(listener instanceof AccessibilityManager.AccessibilityStateChangeListener) || (accessibilityManager2 = accessibilityManager) == null) {
            return;
        }
        accessibilityManager2.removeAccessibilityStateChangeListener((AccessibilityManager.AccessibilityStateChangeListener) listener);
    }

    public final void watchFocused(final View view, final Function0<Unit> onFocused) {
        Intrinsics.checkNotNullParameter(onFocused, "onFocused");
        if (view != null) {
            view.setAccessibilityDelegate(new View.AccessibilityDelegate() { // from class: com.sonymobile.cinemapro.util.AccessibilityUtil$watchFocused$1$1
                @Override // android.view.View.AccessibilityDelegate
                public boolean onRequestSendAccessibilityEvent(ViewGroup host, View child, AccessibilityEvent event) {
                    Intrinsics.checkNotNullParameter(host, "host");
                    Intrinsics.checkNotNullParameter(child, "child");
                    Intrinsics.checkNotNullParameter(event, "event");
                    if (event.getEventType() == 32768) {
                        view.setAccessibilityDelegate(null);
                        onFocused.invoke();
                    }
                    return super.onRequestSendAccessibilityEvent(host, child, event);
                }
            });
        }
    }
}
