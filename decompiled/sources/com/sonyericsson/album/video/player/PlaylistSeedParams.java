package com.sonyericsson.album.video.player;

import android.content.Context;
import android.net.Uri;
import android.os.Parcel;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
public abstract class PlaylistSeedParams {
    private String mData;
    private int mDatabaseId;
    private final String mMimeType;
    private int mStartPosition;
    private final String mTitle;
    private final Uri mUri;

    public abstract boolean canSequencePlay();

    public abstract IPlaylist createPlaylist(Context context);

    public abstract int getType();

    protected abstract boolean isSameSeedParamsImpl(PlaylistSeedParams playlistSeedParams);

    public abstract boolean isScreenCaptureAllowed(Context context);

    protected PlaylistSeedParams(Uri uri, String str, String str2, String str3, int i, int i2) {
        this.mUri = uri;
        this.mMimeType = str;
        this.mTitle = str2;
        this.mData = str3;
        this.mStartPosition = i;
        this.mDatabaseId = i2;
    }

    protected PlaylistSeedParams(Parcel parcel) {
        String string = parcel.readString();
        if (TextUtils.isEmpty(string)) {
            this.mUri = null;
        } else {
            this.mUri = Uri.parse(string);
        }
        this.mMimeType = parcel.readString();
        this.mTitle = parcel.readString();
        this.mData = parcel.readString();
        this.mStartPosition = parcel.readInt();
        this.mDatabaseId = parcel.readInt();
    }

    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeInt(getType());
        Uri uri = this.mUri;
        parcel.writeString(uri == null ? null : uri.toString());
        parcel.writeString(this.mMimeType);
        parcel.writeString(this.mTitle);
        parcel.writeString(this.mData);
        parcel.writeInt(this.mStartPosition);
        parcel.writeInt(this.mDatabaseId);
    }

    public Uri getUri() {
        return this.mUri;
    }

    public String getMimeType() {
        return this.mMimeType;
    }

    public String getTitle() {
        return this.mTitle;
    }

    public String getData() {
        return this.mData;
    }

    public int getStartPosition() {
        return this.mStartPosition;
    }

    public int getDataBaseId() {
        return this.mDatabaseId;
    }

    public void updateStartPosition(int i, int i2, String str) {
        if (this.mDatabaseId != -1) {
            this.mDatabaseId = i2;
        }
        if (!TextUtils.isEmpty(this.mData)) {
            this.mData = str;
        }
        this.mStartPosition = i;
    }

    final boolean isSameSeedParams(PlaylistSeedParams playlistSeedParams) {
        if (playlistSeedParams == null) {
            return false;
        }
        Uri uri = getUri();
        String mimeType = getMimeType();
        String title = getTitle();
        String data = getData();
        int startPosition = getStartPosition();
        int dataBaseId = getDataBaseId();
        if (getType() == playlistSeedParams.getType() && isSameUri(uri, playlistSeedParams.getUri()) && isSameString(mimeType, playlistSeedParams.getMimeType()) && isSameString(title, playlistSeedParams.getTitle()) && isSameString(data, playlistSeedParams.getData()) && startPosition == playlistSeedParams.getStartPosition() && dataBaseId == playlistSeedParams.getDataBaseId()) {
            return isSameSeedParamsImpl(playlistSeedParams);
        }
        return false;
    }

    protected boolean isSameUri(Uri uri, Uri uri2) {
        if (uri == null && uri2 == null) {
            return true;
        }
        if (uri == null || uri2 == null) {
            return false;
        }
        return uri.equals(uri2);
    }

    protected boolean isSameString(String str, String str2) {
        if (str == null && str2 == null) {
            return true;
        }
        return str != null && str.equals(str2);
    }
}
