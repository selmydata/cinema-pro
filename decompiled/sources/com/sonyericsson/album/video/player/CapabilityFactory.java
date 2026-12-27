package com.sonyericsson.album.video.player;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import com.sonyericsson.album.video.C0686R;
import com.sonyericsson.album.video.common.Constants;
import com.sonyericsson.album.video.common.ShareManager;
import com.sonyericsson.album.video.common.VideoTypeChecker;

/* JADX INFO: loaded from: classes.dex */
public final class CapabilityFactory {
    public static Capability createCapability(Context context, Intent intent, boolean z, PlaylistSeed playlistSeed) {
        Capability.Builder builderCreateLocalCapability;
        if (context == null) {
            throw new IllegalArgumentException("Context not allowed to be null.");
        }
        if (intent != null) {
            String action = intent.getAction();
            if ("android.intent.action.VIEW".equals(action) || Constants.Intent.ACTION_VIEW.equals(action)) {
                builderCreateLocalCapability = createNormalCapability(context, intent, playlistSeed);
            } else {
                throw new IllegalArgumentException("Unsupported Action.");
            }
        } else {
            builderCreateLocalCapability = createLocalCapability(context.getString(C0686R.string.play_local), null, null, null);
        }
        return builderCreateLocalCapability.build();
    }

    private static Capability.Builder createNormalCapability(Context context, Intent intent, PlaylistSeed playlistSeed) {
        getPlaylistSeedType(playlistSeed);
        if (getPlaylistSeedType(playlistSeed) == 1) {
            return createSequentialCapability(context.getString(C0686R.string.play_local));
        }
        return createLocalCapability(context.getString(C0686R.string.play_local), playlistSeed, context, intent);
    }

    private static int getPlaylistSeedType(PlaylistSeed playlistSeed) {
        if (playlistSeed != null) {
            return playlistSeed.getParams().getType();
        }
        return -1;
    }

    private static Capability.Builder createLocalCapability(String str, PlaylistSeed playlistSeed, Context context, Intent intent) {
        Capability.Builder builder = new Capability.Builder(str);
        builder.setForcePlayMode(Capability.ForcePlayMode.USER);
        setIsSharable(builder, playlistSeed, context);
        setIsDeletable(builder, playlistSeed, intent);
        builder.setIsEnableSecFlash(true);
        builder.setIsEnableEditMovie(true);
        return builder;
    }

    private static Capability.Builder createSequentialCapability(String str) {
        Capability.Builder builder = new Capability.Builder(str);
        builder.setForcePlayMode(Capability.ForcePlayMode.USER);
        builder.setIsSharable(true);
        builder.setIsDeletable(true);
        builder.setIsEnableSecFlash(true);
        builder.setIsEnableEditMovie(true);
        return builder;
    }

    private static void setIsSharable(Capability.Builder builder, PlaylistSeed playlistSeed, Context context) {
        Uri uri;
        if (playlistSeed == null || (uri = playlistSeed.getParams().getUri()) == null || context == null) {
            return;
        }
        builder.setIsSharable(ShareManager.isUriSharable(context, uri));
    }

    private static void setIsDeletable(Capability.Builder builder, PlaylistSeed playlistSeed, Intent intent) {
        Uri uri;
        if (playlistSeed == null || (uri = playlistSeed.getParams().getUri()) == null || VideoTypeChecker.isPhotosUri(uri) || VideoTypeChecker.isOfflinePhotosUri(uri) || VideoTypeChecker.isLaunchedFromMeizu(intent)) {
            return;
        }
        builder.setIsDeletable(true);
    }

    private CapabilityFactory() {
    }
}
