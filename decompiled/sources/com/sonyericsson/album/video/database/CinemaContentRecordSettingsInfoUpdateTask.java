package com.sonyericsson.album.video.database;

import android.content.Context;
import android.net.Uri;
import com.sonyericsson.album.video.metadata.common.VideoMetadata;
import com.sonymobile.cinemapro.common.util.media.CinemaMediaItemData;
import com.sonymobile.cinemapro.common.util.media.ContentRecordSettingsItem;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import com.sonymobile.cinemapro.common.util.project.ProjectPathUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.cinemapro.util.capability.SharedPrefsTranslator;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: CinemaContentRecordSettingsInfoUpdateTask.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007¢\u0006\u0002\u0010\bJ\b\u0010\t\u001a\u00020\nH\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u000b"}, m89d2 = {"Lcom/sonyericsson/album/video/database/CinemaContentRecordSettingsInfoUpdateTask;", "Ljava/lang/Runnable;", "context", "Landroid/content/Context;", com.sonymobile.cinemapro.status.eachcamera.Metadata.KEY, "Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;", "dstFileUri", "Landroid/net/Uri;", "(Landroid/content/Context;Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;Landroid/net/Uri;)V", "run", "", "video-player_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class CinemaContentRecordSettingsInfoUpdateTask implements Runnable {
    private final Context context;
    private final Uri dstFileUri;
    private final VideoMetadata metadata;

    public CinemaContentRecordSettingsInfoUpdateTask(Context context, VideoMetadata metadata, Uri dstFileUri) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(metadata, "metadata");
        Intrinsics.checkNotNullParameter(dstFileUri, "dstFileUri");
        this.metadata = metadata;
        this.dstFileUri = dstFileUri;
        Context applicationContext = context.getApplicationContext();
        Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
        this.context = applicationContext;
    }

    @Override // java.lang.Runnable
    public void run() {
        String relativePath;
        String displayName;
        Uri contentUri = this.metadata.getContentUri();
        if (contentUri == null) {
            return;
        }
        String string = this.dstFileUri.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        List listSplit$default = StringsKt.split$default((CharSequence) string, new String[]{SharedPrefsTranslator.CONNECTOR_SLASH}, false, 0, 6, (Object) null);
        String str = (String) listSplit$default.get(CollectionsKt.getLastIndex(listSplit$default));
        CinemaMediaItemData cinemaMediaItems = MediaUtils.getCinemaMediaItems(this.context, contentUri);
        Intrinsics.checkNotNullExpressionValue(cinemaMediaItems, "getCinemaMediaItems(...)");
        String volumeName = cinemaMediaItems.getVolumeName();
        if (volumeName == null || (relativePath = cinemaMediaItems.getRelativePath()) == null || (displayName = cinemaMediaItems.getDisplayName()) == null) {
            return;
        }
        StorageType storageTypeFromVolumeName = StorageUtil.getStorageTypeFromVolumeName(volumeName);
        String projectNameFromPath = ProjectPathUtils.getProjectNameFromPath(relativePath);
        ProjectDataStore.ContentMetadata contentMetadata = ProjectDataStore.ContentMetadata.INSTANCE;
        Context context = this.context;
        Intrinsics.checkNotNull(storageTypeFromVolumeName);
        ContentRecordSettingsItem contentRecordSettings = ProjectDataStore.ContentMetadata.getContentRecordSettings(context, projectNameFromPath, displayName, storageTypeFromVolumeName);
        if (contentRecordSettings != null) {
            ProjectDataStore.ContentMetadata.setContentRecordSettings(this.context, projectNameFromPath, str, contentRecordSettings, storageTypeFromVolumeName);
        }
    }
}
