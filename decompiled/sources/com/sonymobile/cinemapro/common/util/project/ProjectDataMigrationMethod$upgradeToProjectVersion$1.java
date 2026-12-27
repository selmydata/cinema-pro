package com.sonymobile.cinemapro.common.util.project;

import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import kotlin.Metadata;
import kotlin.jvm.functions.Function4;
import kotlin.jvm.internal.FunctionReferenceImpl;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ProjectDataMigrationMethod.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m90k = 3, m91mv = {1, 9, 0}, m93xi = 48)
/* synthetic */ class ProjectDataMigrationMethod$upgradeToProjectVersion$1 extends FunctionReferenceImpl implements Function4<Context, StorageType, String, SQLiteDatabase, Boolean> {
    ProjectDataMigrationMethod$upgradeToProjectVersion$1(Object obj) {
        super(4, obj, ProjectDataMigrationMethod.class, "upgradeProjectVersionFrom1To2", "upgradeProjectVersionFrom1To2(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase;)Z", 0);
    }

    @Override // kotlin.jvm.functions.Function4
    public final Boolean invoke(Context p0, StorageType p1, String p2, SQLiteDatabase p3) {
        Intrinsics.checkNotNullParameter(p0, "p0");
        Intrinsics.checkNotNullParameter(p1, "p1");
        Intrinsics.checkNotNullParameter(p2, "p2");
        Intrinsics.checkNotNullParameter(p3, "p3");
        return Boolean.valueOf(((ProjectDataMigrationMethod) this.receiver).upgradeProjectVersionFrom1To2(p0, p1, p2, p3));
    }
}
