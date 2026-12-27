package com.sonymobile.album.cinema.service;

import android.content.Context;
import android.content.Intent;
import androidx.core.app.JobIntentService;
import com.sonyericsson.album.video.common.Constants;
import com.sonymobile.cinemapro.common.util.ArchiveIntents;
import com.sonymobile.cinemapro.common.util.FileUtils;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import com.sonymobile.cinemapro.common.util.project.ProjectDatabaseManager;
import com.sonymobile.cinemapro.common.util.project.ProjectPathUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import kotlin.Metadata;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ProjectMigrationService.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u0000 \u00072\u00020\u0001:\u0001\u0007B\u0005¢\u0006\u0002\u0010\u0002J\u0010\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0014¨\u0006\b"}, m89d2 = {"Lcom/sonymobile/album/cinema/service/ProjectMigrationService;", "Landroidx/core/app/JobIntentService;", "()V", "onHandleWork", "", Constants.INTENT, "Landroid/content/Intent;", "Companion", "archive_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class ProjectMigrationService extends JobIntentService {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int JOB_ID = 1000;

    @JvmStatic
    public static final void migrateProject(Context context, String str, StorageType storageType) {
        INSTANCE.migrateProject(context, str, storageType);
    }

    /* JADX INFO: compiled from: ProjectMigrationService.kt */
    @Metadata(m88d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J \u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\fH\u0007R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000¨\u0006\r"}, m89d2 = {"Lcom/sonymobile/album/cinema/service/ProjectMigrationService$Companion;", "", "()V", "JOB_ID", "", "migrateProject", "", "context", "Landroid/content/Context;", "projectName", "", "storageType", "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;", "archive_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        @JvmStatic
        public final void migrateProject(Context context, String projectName, StorageType storageType) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(projectName, "projectName");
            Intrinsics.checkNotNullParameter(storageType, "storageType");
            Intent intent = new Intent(ArchiveIntents.ACTION_MIGRATE_CINEMA_PROJECT);
            intent.setPackage(context.getPackageName());
            intent.putExtra("com.sonymobile.album.cinema.intent.extra.PROJECT_NAME", projectName);
            intent.putExtra("com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE", storageType);
            JobIntentService.enqueueWork(context, (Class<?>) ProjectMigrationService.class, 1000, intent);
        }
    }

    @Override // androidx.core.app.JobIntentService
    protected void onHandleWork(Intent intent) {
        Intrinsics.checkNotNullParameter(intent, "intent");
        String stringExtra = intent.getStringExtra("com.sonymobile.album.cinema.intent.extra.PROJECT_NAME");
        if (stringExtra == null) {
            return;
        }
        Intrinsics.checkNotNull(stringExtra);
        StorageType storageType = (StorageType) intent.getSerializableExtra("com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE", StorageType.class);
        if (storageType == null) {
            return;
        }
        Intrinsics.checkNotNull(storageType);
        if (FileUtils.exists(getApplicationContext(), storageType, ProjectPathUtils.getProjectRelativePath(stringExtra))) {
            ProjectDatabaseManager.INSTANCE.getInstance().call(this, ProjectDataStore.Method.MIGRATION, stringExtra, storageType);
            getContentResolver().notifyChange(MediaUtils.URI_FILES, null);
        }
    }
}
