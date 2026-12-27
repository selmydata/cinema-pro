package com.sonymobile.cinemapro.common.util.project;

import android.database.sqlite.SQLiteDatabase;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.FunctionReferenceImpl;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ProjectDatabaseOpenHelper.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m90k = 3, m91mv = {1, 9, 0}, m93xi = 48)
/* synthetic */ class ProjectDatabaseOpenHelper$upgradeToVersion$3 extends FunctionReferenceImpl implements Function1<SQLiteDatabase, Unit> {
    ProjectDatabaseOpenHelper$upgradeToVersion$3(Object obj) {
        super(1, obj, ProjectDatabaseOpenHelper.class, "upgradeToVersion4", "upgradeToVersion4(Landroid/database/sqlite/SQLiteDatabase;)V", 0);
    }

    @Override // kotlin.jvm.functions.Function1
    public /* bridge */ /* synthetic */ Unit invoke(SQLiteDatabase sQLiteDatabase) {
        invoke2(sQLiteDatabase);
        return Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final void invoke2(SQLiteDatabase p0) {
        Intrinsics.checkNotNullParameter(p0, "p0");
        ((ProjectDatabaseOpenHelper) this.receiver).upgradeToVersion4(p0);
    }
}
