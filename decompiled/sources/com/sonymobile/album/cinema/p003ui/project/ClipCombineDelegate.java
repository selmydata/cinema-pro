package com.sonymobile.album.cinema.p003ui.project;

import android.app.PendingIntent;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.net.Uri;
import android.os.Bundle;
import android.os.IBinder;
import android.os.RemoteException;
import androidx.core.app.TaskStackBuilder;
import androidx.fragment.app.Fragment;
import com.sonymobile.album.cinema.service.IVideoCombineService;
import com.sonymobile.album.cinema.service.VideoCombineService;
import com.sonymobile.cinemapro.common.util.Constants;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
class ClipCombineDelegate implements ServiceConnection {
    public static final int REQUEST_COMBINE_CLIP = 1000;
    private Context mContext;
    private final Fragment mFragment;
    private IVideoCombineService mService;

    @Override // android.content.ServiceConnection
    public void onServiceDisconnected(ComponentName componentName) {
    }

    public ClipCombineDelegate(Fragment fragment) {
        this.mFragment = fragment;
    }

    public void onAttach(Context context) {
        this.mContext = context;
    }

    public void onStart() {
        this.mContext.bindService(new Intent(this.mContext, (Class<?>) VideoCombineService.class), this, 129);
    }

    public void onStop() {
        this.mContext.unbindService(this);
    }

    public void onDetach() {
        this.mContext = null;
    }

    public void startCombineAction(String str, Bundle bundle, ArrayList<Uri> arrayList, StorageType storageType) {
        this.mFragment.startActivityForResult(ClipCombineActivity.getCombineClipsActionIntent(this.mContext, str, bundle, arrayList, getPendingIntent(), storageType), 1000);
    }

    @Override // android.content.ServiceConnection
    public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
        this.mService = (IVideoCombineService) iBinder;
        if (isCombiningCombineService()) {
            this.mFragment.startActivityForResult(ClipCombineActivity.getShowProgressActionIntent(this.mContext, getPendingIntent()), 1000);
        }
    }

    private boolean isCombiningCombineService() {
        try {
            return this.mService.isCombining();
        } catch (RemoteException unused) {
            return false;
        }
    }

    private PendingIntent getPendingIntent() {
        return TaskStackBuilder.create(this.mContext).addNextIntentWithParentStack(this.mFragment.getActivity().getIntent()).getPendingIntent(Constants.PENDING_REQUEST_VIEW_PROJECT, 201326592);
    }
}
