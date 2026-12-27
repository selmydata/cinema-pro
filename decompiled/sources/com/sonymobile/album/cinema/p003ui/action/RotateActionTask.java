package com.sonymobile.album.cinema.p003ui.action;

import android.app.RecoverableSecurityException;
import android.content.ContentResolver;
import android.content.Context;
import android.content.IntentSender;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import androidx.core.util.Pair;
import com.sonymobile.album.cinema.util.ExifUtils;
import com.sonymobile.cinemapro.common.util.CamLog;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class RotateActionTask extends ProgressActionTask {
    public static final int REQUEST_CONTENTS_ACCESS = 1000;
    private final Callback mCallBack;
    private final ContentResolver mContentResolver;
    private final Context mContext;
    protected Pair<Uri, Integer> mPair;

    public interface Callback {
        void onContentsAccessFailed(IntentSender intentSender);
    }

    public RotateActionTask(Context context, Callback callback, Pair<Uri, Integer> pair) {
        this.mContext = context.getApplicationContext();
        this.mContentResolver = context.getContentResolver();
        this.mCallBack = callback;
        this.mPair = pair;
    }

    @Override // com.sonymobile.album.cinema.p003ui.action.ProgressActionTask
    protected void doInBackground() {
        if (rotate(this.mPair.first, this.mPair.second.intValue())) {
            return;
        }
        CamLog.m79e("Rotate action failed.");
    }

    private boolean rotate(Uri uri, int i) {
        if (uri == null) {
            return false;
        }
        try {
            ParcelFileDescriptor parcelFileDescriptorOpenFileDescriptor = this.mContentResolver.openFileDescriptor(uri, "rw");
            if (parcelFileDescriptorOpenFileDescriptor == null) {
                if (parcelFileDescriptorOpenFileDescriptor != null) {
                    parcelFileDescriptorOpenFileDescriptor.close();
                }
                return false;
            }
            try {
                boolean orientationInDegree = ExifUtils.setOrientationInDegree(parcelFileDescriptorOpenFileDescriptor.getFileDescriptor(), i);
                if (parcelFileDescriptorOpenFileDescriptor != null) {
                    parcelFileDescriptorOpenFileDescriptor.close();
                }
                return orientationInDegree;
            } catch (Throwable th) {
                if (parcelFileDescriptorOpenFileDescriptor != null) {
                    try {
                        parcelFileDescriptorOpenFileDescriptor.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (RecoverableSecurityException e) {
            if (this.mCallBack != null) {
                this.mCallBack.onContentsAccessFailed(e.getUserAction().getActionIntent().getIntentSender());
            }
            return false;
        } catch (IOException unused) {
            return false;
        }
    }
}
