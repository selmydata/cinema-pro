package com.sonymobile.album.cinema.idd.event;

import android.content.Context;
import com.sonymobile.album.cinema.p003ui.cinemalist.CinemaListDataRepository;
import com.sonymobile.album.cinema.p003ui.projectlist.ProjectListDataRepository;
import com.sonymobile.cinemapro.common.util.PermissionUtils;
import com.sonymobile.cinemapro.common.util.database.OptCursor;
import com.sonymobile.cinemapro.common.util.idd.value.IddScreenName;
import com.sonymobile.cinemapro.common.util.storage.StorageType;

/* JADX INFO: loaded from: classes.dex */
public class IddLaunchEventTask implements Runnable {
    private final Context mContext;
    private final IddScreenName mLaunchedFrom;
    private final StorageType mStorageType;

    public IddLaunchEventTask(Context context, StorageType storageType, IddScreenName iddScreenName) {
        this.mContext = context.getApplicationContext();
        this.mStorageType = storageType;
        this.mLaunchedFrom = iddScreenName;
    }

    @Override // java.lang.Runnable
    public void run() {
        if (PermissionUtils.hasStoragePermission(this.mContext)) {
            IddLaunchEvent iddLaunchEventFrom = IddLaunchEvent.create().from(this.mLaunchedFrom);
            OptCursor optCursorQuery = CinemaListDataRepository.query(this.mContext, new StorageType[]{this.mStorageType}, null);
            try {
                iddLaunchEventFrom.numberOfFinalFilms(Integer.valueOf(optCursorQuery.getCount()));
                if (optCursorQuery != null) {
                    optCursorQuery.close();
                }
                OptCursor optCursorQuery2 = ProjectListDataRepository.query(this.mContext, this.mStorageType, true, null);
                try {
                    iddLaunchEventFrom.numberOfProjects(Integer.valueOf(optCursorQuery2.getCount()));
                    if (optCursorQuery2 != null) {
                        optCursorQuery2.close();
                    }
                    iddLaunchEventFrom.send();
                } catch (Throwable th) {
                    if (optCursorQuery2 != null) {
                        try {
                            optCursorQuery2.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                    }
                    throw th;
                }
            } catch (Throwable th3) {
                if (optCursorQuery != null) {
                    try {
                        optCursorQuery.close();
                    } catch (Throwable th4) {
                        th3.addSuppressed(th4);
                    }
                }
                throw th3;
            }
        }
    }
}
