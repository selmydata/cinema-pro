package com.sonyericsson.album.video.player;

import android.app.Activity;
import android.content.Intent;
import android.content.res.Configuration;
import android.os.Bundle;
import com.sonyericsson.album.video.C0686R;

/* JADX INFO: loaded from: classes.dex */
public class MultiWindowActivity extends Activity {
    private boolean mIsForeground = false;
    private boolean mIsVideoPlayerActivityLaunched = false;

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(C0686R.layout.player_multi_window_mode);
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        this.mIsForeground = true;
        if (isInMultiWindowMode() || this.mIsVideoPlayerActivityLaunched) {
            return;
        }
        launchVideoPlayer();
    }

    @Override // android.app.Activity
    protected void onPause() {
        super.onPause();
        this.mIsForeground = false;
    }

    @Override // android.app.Activity
    public void onMultiWindowModeChanged(boolean z, Configuration configuration) {
        super.onMultiWindowModeChanged(z, configuration);
        if (!this.mIsForeground || z || this.mIsVideoPlayerActivityLaunched) {
            return;
        }
        launchVideoPlayer();
    }

    private void launchVideoPlayer() {
        this.mIsVideoPlayerActivityLaunched = true;
        Intent intent = new Intent(getIntent());
        intent.setClass(getApplicationContext(), PlayerActivity.class);
        intent.addFlags(33554432);
        startActivity(intent);
        finish();
    }
}
