package com.sonyericsson.album.video.player;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.text.TextUtils;
import android.widget.Toast;
import com.sonyericsson.album.video.C0686R;
import com.sonyericsson.album.video.common.Constants;
import com.sonyericsson.album.video.common.VideoTypeChecker;

/* JADX INFO: loaded from: classes.dex */
public class IntentParameterHolder {
    private final Context mContext;
    private Intent mIntent;

    public IntentParameterHolder(Context context) {
        if (context == null) {
            throw new IllegalArgumentException("Params is null");
        }
        this.mContext = context;
    }

    public void clear() {
        this.mIntent = null;
    }

    public void setInitParameter(Intent intent) {
        if (intent == null) {
            throw new IllegalArgumentException("Params is null");
        }
        Intent intent2 = new Intent(intent);
        this.mIntent = intent2;
        intent2.setExtrasClassLoader(getClass().getClassLoader());
        Uri data = this.mIntent.getData();
        if (data != null && (VideoTypeChecker.isPhotosUri(data) || VideoTypeChecker.isOfflinePhotosUri(data))) {
            this.mIntent.setAction("android.intent.action.VIEW");
        }
        if (this.mIntent.hasExtra(Constants.PLAYLIST_SEED) || intent.getData() != null) {
            return;
        }
        showToast(C0686R.string.video_playback_error_generic_failure_txt);
    }

    public Intent putExtra(String str, boolean z) {
        if (this.mIntent == null) {
            throw new IllegalStateException("Not call init");
        }
        if (TextUtils.isEmpty(str)) {
            throw new IllegalArgumentException("Params is null");
        }
        return this.mIntent.putExtra(str, z);
    }

    public void removeExtra(String str) {
        if (this.mIntent == null) {
            throw new IllegalStateException("Not call init");
        }
        if (TextUtils.isEmpty(str)) {
            throw new IllegalArgumentException("Params is null");
        }
        this.mIntent.removeExtra(str);
    }

    private void showToast(int i) {
        Context context = this.mContext;
        Toast.makeText(context, context.getResources().getString(i), 1).show();
    }

    public Intent getIntent() {
        return this.mIntent;
    }
}
