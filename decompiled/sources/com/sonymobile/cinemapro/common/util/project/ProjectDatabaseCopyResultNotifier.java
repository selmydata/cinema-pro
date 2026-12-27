package com.sonymobile.cinemapro.common.util.project;

import java.util.Iterator;
import java.util.concurrent.CopyOnWriteArrayList;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ProjectDatabaseCopyResultNotifier.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0005\bÆ\u0002\u0018\u00002\u00020\u0001:\u0001\u000bB\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\b\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010\b\u001a\u00020\u00072\u0006\u0010\t\u001a\u00020\u0005H\u0007J\u0010\u0010\n\u001a\u00020\u00072\u0006\u0010\t\u001a\u00020\u0005H\u0007R\u0014\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\f"}, m89d2 = {"Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier;", "", "()V", "listeners", "Ljava/util/concurrent/CopyOnWriteArrayList;", "Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier$DatabaseCopyResultListener;", "notifyError", "", "registerListener", "listener", "unregisterListener", "DatabaseCopyResultListener", "common_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class ProjectDatabaseCopyResultNotifier {
    public static final ProjectDatabaseCopyResultNotifier INSTANCE = new ProjectDatabaseCopyResultNotifier();
    private static final CopyOnWriteArrayList<DatabaseCopyResultListener> listeners = new CopyOnWriteArrayList<>();

    /* JADX INFO: compiled from: ProjectDatabaseCopyResultNotifier.kt */
    @Metadata(m88d1 = {"\u0000\u0010\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\bf\u0018\u00002\u00020\u0001J\b\u0010\u0002\u001a\u00020\u0003H&¨\u0006\u0004"}, m89d2 = {"Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier$DatabaseCopyResultListener;", "", "onError", "", "common_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public interface DatabaseCopyResultListener {
        void onError();
    }

    private ProjectDatabaseCopyResultNotifier() {
    }

    @JvmStatic
    public static final void notifyError() {
        Iterator it = CollectionsKt.reversed(listeners).iterator();
        while (it.hasNext()) {
            ((DatabaseCopyResultListener) it.next()).onError();
        }
    }

    @JvmStatic
    public static final void registerListener(DatabaseCopyResultListener listener) {
        Intrinsics.checkNotNullParameter(listener, "listener");
        listeners.add(listener);
    }

    @JvmStatic
    public static final void unregisterListener(DatabaseCopyResultListener listener) {
        Intrinsics.checkNotNullParameter(listener, "listener");
        listeners.remove(listener);
    }
}
