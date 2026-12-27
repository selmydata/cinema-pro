package com.sonymobile.album.cinema.p003ui.cinemalist;

import android.content.Context;
import android.text.TextUtils;
import androidx.core.content.ContentResolverCompat;
import androidx.core.os.CancellationSignal;
import com.sonymobile.cinemapro.common.util.database.OptCursor;
import com.sonymobile.cinemapro.common.util.database.SqlOps;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.project.ProjectPathUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class CinemaListDataRepository {
    private static final String SELECTION = "relative_path=?";
    private static final String SORT_ORDER = "datetaken DESC ,_display_name";

    public static OptCursor query(Context context, StorageType[] storageTypeArr, CancellationSignal cancellationSignal) {
        return new OptCursor(ContentResolverCompat.query(context.getContentResolver(), MediaUtils.URI_VIDEOS, null, SqlOps.concat("volume_name IN (" + TextUtils.join(",", getVolumeNameArgs(context, storageTypeArr)) + ")", SqlOps.AND, SELECTION), new String[]{ProjectPathUtils.getProjectRelativePath()}, SORT_ORDER, cancellationSignal));
    }

    public static OptCursor queryScreenGrab(Context context, StorageType[] storageTypeArr, CancellationSignal cancellationSignal) {
        return new OptCursor(ContentResolverCompat.query(context.getContentResolver(), MediaUtils.URI_IMAGES, null, SqlOps.concat("volume_name IN (" + TextUtils.join(",", getVolumeNameArgs(context, storageTypeArr)) + ")", SqlOps.AND, SELECTION), new String[]{ProjectPathUtils.getProjectRelativePath()}, SORT_ORDER, cancellationSignal));
    }

    private static String[] getVolumeNameArgs(Context context, StorageType[] storageTypeArr) {
        ArrayList arrayList = new ArrayList();
        for (StorageType storageType : storageTypeArr) {
            String volume = StorageUtil.getVolume(storageType, context);
            if (volume != null && !TextUtils.isEmpty(volume)) {
                arrayList.add("'" + volume + "'");
            }
        }
        return (String[]) arrayList.toArray(new String[0]);
    }
}
