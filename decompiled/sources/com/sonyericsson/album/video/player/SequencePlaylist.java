package com.sonyericsson.album.video.player;

import android.content.ContentUris;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.text.TextUtils;
import com.sonyericsson.album.video.common.Logger;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.providers.media.ExtensionColumns;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
class SequencePlaylist implements IPlaylist {
    private static final String[] PROJECTION = {ExtensionColumns._ID, ExtensionColumns.DISPLAY_NAME};
    private final Uri mContentUri;
    private final Context mContext;
    private Cursor mCursor;
    private final int mDataBaseId;
    private final String mDisplayName;
    private final String mMimeType;
    private final String[] mProjection;
    private final String mSelection;
    private final String[] mSelectionArgs;
    private final String mSortOrder;
    private final int mStartPosition;

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public long getDuration() {
        return -1L;
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public String getTitle() {
        return null;
    }

    SequencePlaylist(Context context, SequencePlaylistSeedParams sequencePlaylistSeedParams) {
        if (context == null || sequencePlaylistSeedParams == null) {
            throw new IllegalArgumentException("null parameter is not allowed");
        }
        this.mContext = context;
        this.mContentUri = sequencePlaylistSeedParams.getUri();
        this.mSelection = sequencePlaylistSeedParams.getSelection();
        String[] projection = sequencePlaylistSeedParams.getProjection();
        if (projection != null && projection.length > 0) {
            this.mProjection = (String[]) Arrays.copyOf(projection, projection.length);
        } else {
            this.mProjection = PROJECTION;
        }
        String[] selectionArgs = sequencePlaylistSeedParams.getSelectionArgs();
        if (selectionArgs != null) {
            this.mSelectionArgs = (String[]) Arrays.copyOf(selectionArgs, selectionArgs.length);
        } else {
            this.mSelectionArgs = null;
        }
        this.mSortOrder = sequencePlaylistSeedParams.getSortOrder();
        this.mStartPosition = sequencePlaylistSeedParams.getStartPosition();
        this.mDataBaseId = sequencePlaylistSeedParams.getDataBaseId();
        this.mMimeType = sequencePlaylistSeedParams.getMimeType();
        this.mDisplayName = sequencePlaylistSeedParams.getData();
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public void open() throws PlaylistOpenException {
        if (this.mCursor != null) {
            throw new IllegalStateException("Already opened");
        }
        try {
            Cursor cursorQuery = this.mContext.getContentResolver().query(this.mContentUri, this.mProjection, this.mSelection, this.mSelectionArgs, this.mSortOrder);
            this.mCursor = cursorQuery;
            if (cursorQuery == null || cursorQuery.getCount() <= 0) {
                close();
                throw new PlaylistOpenException("Playlist source is empty.");
            }
            if (!this.mCursor.moveToPosition(this.mStartPosition)) {
                this.mCursor.moveToFirst();
            }
            Cursor cursor = this.mCursor;
            String string = cursor.getString(cursor.getColumnIndex(this.mProjection[1]));
            if (!TextUtils.isEmpty(this.mDisplayName) && !this.mDisplayName.equals(string)) {
                if (this.mCursor.moveToPosition(getDataPosition(this.mDisplayName))) {
                    return;
                }
                close();
                throw new PlaylistOpenException("No items in playlist.");
            }
            Cursor cursor2 = this.mCursor;
            int i = cursor2.getInt(cursor2.getColumnIndex(this.mProjection[0]));
            int i2 = this.mDataBaseId;
            if (i2 == -1 || i2 == i || this.mCursor.moveToPosition(getDataBasePosition(i2))) {
                return;
            }
            close();
            throw new PlaylistOpenException("No items in playlist.");
        } catch (Exception e) {
            Logger.m66e("query failed");
            throw new PlaylistOpenException("Could'nt fetch the playlist source.", e);
        }
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public void close() {
        Cursor cursor = this.mCursor;
        if (cursor != null) {
            cursor.close();
            this.mCursor = null;
        }
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public boolean isOpened() {
        return this.mCursor != null;
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public Uri getContentUri() {
        Cursor cursor = this.mCursor;
        if (cursor == null) {
            throw new IllegalStateException("Not opened");
        }
        long j = cursor.getLong(cursor.getColumnIndex(this.mProjection[0]));
        if (j > 0) {
            return ContentUris.withAppendedId(MediaUtils.URI_VIDEOS, j);
        }
        return null;
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public int getPosition() {
        Cursor cursor = this.mCursor;
        if (cursor == null) {
            throw new IllegalStateException("Not opened");
        }
        return cursor.getPosition();
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public void setPosition(int i) {
        if (this.mCursor == null) {
            throw new IllegalStateException("Not opened");
        }
        if (i < 0 || i >= getCount()) {
            throw new IndexOutOfBoundsException("position is invalid");
        }
        this.mCursor.moveToPosition(i);
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public int getCount() {
        Cursor cursor = this.mCursor;
        if (cursor == null) {
            throw new IllegalStateException("Not opened");
        }
        return cursor.getCount();
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public boolean next() {
        Cursor cursor = this.mCursor;
        if (cursor == null) {
            throw new IllegalStateException("Not opened");
        }
        return cursor.moveToNext();
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public boolean prev() {
        Cursor cursor = this.mCursor;
        if (cursor == null) {
            throw new IllegalStateException("Not opened");
        }
        return cursor.moveToPrevious();
    }

    private int getDataBasePosition(int i) {
        if (this.mCursor.moveToPosition(-1)) {
            return 0;
        }
        while (this.mCursor.moveToNext()) {
            Cursor cursor = this.mCursor;
            if (i == cursor.getInt(cursor.getColumnIndex(this.mProjection[0]))) {
                return this.mCursor.getPosition();
            }
        }
        return 0;
    }

    private int getDataPosition(String str) {
        if (this.mCursor.moveToPosition(-1)) {
            return 0;
        }
        while (this.mCursor.moveToNext()) {
            Cursor cursor = this.mCursor;
            if (str.equals(cursor.getString(cursor.getColumnIndex(this.mProjection[1])))) {
                return this.mCursor.getPosition();
            }
        }
        return 0;
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public String getMimeType() {
        return this.mMimeType;
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public String getDisplayName() {
        Cursor cursor = this.mCursor;
        return cursor.getString(cursor.getColumnIndex(this.mProjection[1]));
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public PlaylistSeed getOneContentPlaylistSeed() {
        return PlaylistSeed.createOneContentPlaylistSeed(getContentUri(), getMimeType(), getTitle(), getDisplayName());
    }
}
