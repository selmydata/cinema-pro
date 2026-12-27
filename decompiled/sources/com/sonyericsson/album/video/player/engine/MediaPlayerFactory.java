package com.sonyericsson.album.video.player.engine;

import android.content.Context;
import android.media.MediaPlayer;
import android.net.Uri;
import com.sonyericsson.mediaproxy.player.IPlayer;
import com.sonyericsson.mediaproxy.player.defaultplayer.DefaultPlayerImpl;

/* JADX INFO: loaded from: classes.dex */
public class MediaPlayerFactory {
    private static final int PLAYER_TYPE_DEFAULT = 0;
    private static IPlayer sMediaPlayerForceUse;
    private final IPlayer mPlayer;
    private final MediaPlayer.OnTimedTextListener mTimedTextListener;
    private final String mTimedTextPath;

    public static class Builder {
        private final Context mContext;
        private boolean mIsRemotePlayback;
        private MediaPlayer.OnTimedTextListener mTimedTextListener;
        private String mTimedTextPath;

        public Builder(Context context, Uri uri) {
            if (context == null || uri == null) {
                throw new IllegalArgumentException("No values can be null.");
            }
            this.mContext = context;
        }

        Builder setRemotePlaybackParam(boolean z) {
            this.mIsRemotePlayback = z;
            return this;
        }

        Builder setTimedTextParam(String str, MediaPlayer.OnTimedTextListener onTimedTextListener) {
            this.mTimedTextPath = str;
            this.mTimedTextListener = onTimedTextListener;
            return this;
        }

        MediaPlayerFactory build() {
            return new MediaPlayerFactory(this);
        }
    }

    private MediaPlayerFactory(Builder builder) {
        this.mTimedTextPath = builder.mTimedTextPath;
        this.mTimedTextListener = builder.mTimedTextListener;
        this.mPlayer = getPlayerInterfaces().getPlayer();
    }

    private PlayerInterfacesHolder getPlayerInterfaces() {
        if (sMediaPlayerForceUse != null) {
            return new PlayerInterfacesHolder(sMediaPlayerForceUse);
        }
        return createPlayerInterfacesHolder(0);
    }

    public IPlayer getMediaPlayer() {
        return this.mPlayer;
    }

    private PlayerInterfacesHolder createPlayerInterfacesHolder(int i) {
        if (i == 0) {
            return new PlayerInterfacesHolder(new DefaultPlayerImpl(this.mTimedTextPath, this.mTimedTextListener));
        }
        throw new IllegalArgumentException("Type is illegal.");
    }

    private static class PlayerInterfacesHolder {
        private final IPlayer mPlayer;

        private PlayerInterfacesHolder(IPlayer iPlayer) {
            this.mPlayer = iPlayer;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public IPlayer getPlayer() {
            return this.mPlayer;
        }
    }
}
