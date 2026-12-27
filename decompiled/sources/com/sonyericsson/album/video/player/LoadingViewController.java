package com.sonyericsson.album.video.player;

import android.view.View;
import android.widget.ProgressBar;
import android.widget.TextView;
import com.sonyericsson.album.video.C0686R;

/* JADX INFO: loaded from: classes.dex */
final class LoadingViewController {
    private final ProgressBar mLoadingIndicator;
    private final TextView mLoadingText;

    LoadingViewController(View view, boolean z) {
        if (view == null) {
            throw new IllegalArgumentException("Arguments are not allowed to be null");
        }
        this.mLoadingIndicator = (ProgressBar) view.findViewById(C0686R.id.player_loading_icon);
        this.mLoadingText = (TextView) view.findViewById(C0686R.id.player_loading_text);
        if (z) {
            showLoadingIndicator();
        }
    }

    void showLoadingIndicator() {
        this.mLoadingIndicator.setVisibility(0);
        this.mLoadingIndicator.setKeepScreenOn(true);
        this.mLoadingText.setVisibility(0);
    }

    void hideLoadingIndicator() {
        this.mLoadingIndicator.setVisibility(8);
        this.mLoadingIndicator.setKeepScreenOn(false);
        this.mLoadingText.setVisibility(8);
    }

    void setText(String str) {
        this.mLoadingText.setText(str);
    }

    String getText() {
        if (this.mLoadingText.getText() == null) {
            return null;
        }
        return this.mLoadingText.getText().toString();
    }

    boolean isShownLoadingIndicator() {
        return this.mLoadingIndicator.getVisibility() == 0;
    }
}
