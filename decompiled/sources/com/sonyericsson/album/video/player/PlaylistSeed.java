package com.sonyericsson.album.video.player;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Parcel;
import android.os.Parcelable;
import com.sonyericsson.album.video.common.VideoTypeChecker;
import com.sonymobile.cinemapro.common.util.ArchiveIntents;
import com.sonymobile.cinemapro.common.util.CinemaContentFileHelper;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.providers.media.ExtensionColumns;
import java.util.ArrayList;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public final class PlaylistSeed implements Parcelable {
    public static final Parcelable.Creator<PlaylistSeed> CREATOR = new Parcelable.Creator<PlaylistSeed>() { // from class: com.sonyericsson.album.video.player.PlaylistSeed.1
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public PlaylistSeed[] newArray(int i) {
            return null;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public PlaylistSeed createFromParcel(Parcel parcel) {
            PlaylistSeedParams defaultContentPlaylistSeedParams;
            int i = parcel.readInt();
            if (i == 0) {
                defaultContentPlaylistSeedParams = new DefaultContentPlaylistSeedParams(parcel);
            } else if (i == 1) {
                defaultContentPlaylistSeedParams = new SequencePlaylistSeedParams(parcel);
            } else {
                throw new IllegalStateException("PaylistSeed type is illegal!");
            }
            return new PlaylistSeed(defaultContentPlaylistSeedParams);
        }
    };
    public static final int PLAYLIST_TYPE_DEFAULT_CONTENT = 0;
    public static final int PLAYLIST_TYPE_SEQUENCE_CONTENT = 1;
    private final PlaylistSeedParams mPlaylistSeedParams;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public static PlaylistSeed createOneContentPlaylistSeed(Uri uri, String str, String str2, String str3) {
        return createDefaultContentPlaylistSeed(uri, str, str2, str3);
    }

    private static PlaylistSeed createDefaultContentPlaylistSeed(Uri uri, String str, String str2, String str3) {
        return new PlaylistSeed(new DefaultContentPlaylistSeedParams(uri, str, str2, str3));
    }

    public static PlaylistSeed createSequencePlaylistSeed(Uri uri, String str, String str2, String str3, String[] strArr, String str4, int i, int i2) {
        return new PlaylistSeed(new SequencePlaylistSeedParams(uri, null, str, str2, str3, strArr, str4, i, i2));
    }

    public static PlaylistSeed createSequencePlaylistSeed(Uri uri, String str, String str2, String str3, String[] strArr, String str4, int i, int i2, String str5) {
        return new PlaylistSeed(new SequencePlaylistSeedParams(uri, null, str, str2, str3, strArr, str4, i, i2, str5));
    }

    public static PlaylistSeed createFromIntent(Intent intent, IntentExtraMetadata intentExtraMetadata) {
        Uri data = intent.getData();
        if (data == null) {
            return null;
        }
        if (VideoTypeChecker.isPhotosUri(data) || VideoTypeChecker.isOfflinePhotosUri(data) || VideoTypeChecker.isLaunchedFromMeizu(intent)) {
            return createOneContentPlaylistSeed(data, intent.getType(), intentExtraMetadata.getTitle(), null);
        }
        ArrayList parcelableArrayListExtra = intent.getParcelableArrayListExtra(ArchiveIntents.EXTRA_PLAY_LIST_KEY, Uri.class);
        if (parcelableArrayListExtra == null) {
            parcelableArrayListExtra = new ArrayList(Collections.singletonList(data));
        }
        String stringExtra = intent.getStringExtra(ArchiveIntents.EXTRA_PLAY_LIST_ORDER_KEY);
        if (stringExtra == null) {
            stringExtra = "datetaken DESC , _display_name DESC ";
        }
        return createSequencePlaylistSeed(MediaUtils.URI_FILES, ExtensionColumns._ID, ExtensionColumns.DISPLAY_NAME, CinemaContentFileHelper.createSelectionForContentScheme(parcelableArrayListExtra), null, stringExtra, parcelableArrayListExtra.indexOf(data), -1);
    }

    public static PlaylistSeed create(PlaylistSeedParams playlistSeedParams) {
        return new PlaylistSeed(playlistSeedParams).copy();
    }

    private PlaylistSeed(PlaylistSeedParams playlistSeedParams) {
        if (playlistSeedParams == null) {
            throw new IllegalArgumentException("argument is not allowed to be null!");
        }
        this.mPlaylistSeedParams = playlistSeedParams;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        this.mPlaylistSeedParams.writeToParcel(parcel, i);
    }

    public PlaylistSeedParams getParams() {
        return this.mPlaylistSeedParams;
    }

    public IPlaylist createPlaylist(Context context) {
        return this.mPlaylistSeedParams.createPlaylist(context);
    }

    public PlaylistSeed copy() {
        int type = this.mPlaylistSeedParams.getType();
        if (type == 0) {
            DefaultContentPlaylistSeedParams defaultContentPlaylistSeedParams = (DefaultContentPlaylistSeedParams) this.mPlaylistSeedParams;
            return createOneContentPlaylistSeed(defaultContentPlaylistSeedParams.getUri(), defaultContentPlaylistSeedParams.getMimeType(), defaultContentPlaylistSeedParams.getTitle(), defaultContentPlaylistSeedParams.getData());
        }
        if (type == 1) {
            SequencePlaylistSeedParams sequencePlaylistSeedParams = (SequencePlaylistSeedParams) this.mPlaylistSeedParams;
            return createSequencePlaylistSeed(sequencePlaylistSeedParams.getUri(), sequencePlaylistSeedParams.getIdColumnName(), sequencePlaylistSeedParams.getUriColumnName(), sequencePlaylistSeedParams.getSelection(), sequencePlaylistSeedParams.getSelectionArgs(), sequencePlaylistSeedParams.getSortOrder(), sequencePlaylistSeedParams.getStartPosition(), sequencePlaylistSeedParams.getDataBaseId(), sequencePlaylistSeedParams.getData());
        }
        throw new IllegalStateException("PlaylistSeed Type is Illegal!");
    }

    public boolean isSameSeed(PlaylistSeed playlistSeed) {
        return playlistSeed != null && this.mPlaylistSeedParams.isSameSeedParams(playlistSeed.getParams());
    }
}
