package com.sonyericsson.album.video.player;

import android.content.Intent;
import android.net.Uri;
import com.sonyericsson.album.video.common.Constants;

/* JADX INFO: loaded from: classes.dex */
public final class IntentExtraMetadata {
    private final String mTitle;
    private final Uri mUri;

    IntentExtraMetadata(Intent intent) {
        if (intent == null) {
            throw new IllegalArgumentException("intent must not be null");
        }
        this.mUri = intent.getData();
        this.mTitle = retrieveExtraTitle(intent);
    }

    Uri getUri() {
        return this.mUri;
    }

    String getTitle() {
        return this.mTitle;
    }

    private static String retrieveExtraTitle(Intent intent) {
        String stringExtra = intent.getStringExtra(Constants.Intent.KEY_TITLE);
        return stringExtra == null ? intent.getStringExtra(Constants.Intent.KEY_TITLE_OLD) : stringExtra;
    }
}
