package com.sonyericsson.mediaproxy.content.mediastore;

import android.content.ContentUris;
import android.content.ContentValues;
import android.content.Context;
import android.content.UriMatcher;
import android.content.pm.PackageManager;
import android.database.ContentObserver;
import android.database.Cursor;
import android.database.sqlite.SQLiteException;
import android.net.Uri;
import android.os.Environment;
import android.provider.MediaStore;
import com.sonyericsson.album.video.common.Constants;
import com.sonyericsson.mediaextra.provider.MediaExtraStore;
import com.sonyericsson.mediaproxy.content.Capability;
import com.sonyericsson.mediaproxy.content.ContentResolverWrapper;
import com.sonyericsson.mediaproxy.content.lyrics.Lyric;
import com.sonymobile.providers.media.ExtensionColumns;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class MediaStoreContentResolverWrapper extends ContentResolverWrapper {
    private static final String ALBUM_ORDER_BY = "_id";
    private static final String ALBUM_YOMI_ORDER_BY = "album_id";
    private static final String ARTIST_ORDER_BY = "_id";
    private static final String ARTIST_YOMI_ORDER_BY = "artist_id";
    private static final String COLUMN_NAME_TITLE_YOMI = "TITLE_YOMI";
    private static final String EXTENDED_MEDIA_STORE = "com.sonyericsson.provider.SemcMediaStore$ExtendedAudio$ExtendedAudioColumns";
    public static final int URI_TYPE_ALBUM = 1;
    public static final int URI_TYPE_ARTIST = 2;
    private static final UriMatcher sUriMatcher;
    private Capability mCapability;
    private final Context mContext;
    private Boolean mIsArtistAlbumYomiSupported;
    private Boolean mIsTitleYomiSupported;
    private static final String USER_CREATED_PLAYLIST_DATA_PATH = Environment.getExternalStorageDirectory() + "/Playlists/";
    private static final Uri URI_ALBUM_YOMI = MediaExtraStore.AlbumYomi.EXTERNAL_CONTENT_URI;
    private static final String[] PROJECTION_ALBUM_YOMI = {"album_id", MediaExtraStore.AlbumYomiColumns.ALBUM_YOMI};
    private static final Uri URI_ARTIST_YOMI = MediaExtraStore.ArtistYomi.EXTERNAL_CONTENT_URI;
    private static final String[] PROJECTION_ARTIST_YOMI = {"artist_id", MediaExtraStore.ArtistYomiColumns.ARTIST_YOMI};
    private static final String[] PROJECTION_ALBUMART = {"album_art"};
    private static final String[] PROJECTION_ARTISTIMAGE = {"_data"};

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public void addAlbumArt(byte[] bArr, long j) {
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public void addArtistImage(String str, long j) {
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public void addArtistImage(byte[] bArr, long j) {
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public void addGenre(String str, long j) {
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public void addSmfmfData(byte[] bArr, long j) {
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public String getColumnName(String str) {
        return str;
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public Uri getRawUri(Uri uri) {
        return uri;
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public Lyric getSyncLyrics(int i) {
        return null;
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public void setPlayed(long j) {
    }

    static {
        UriMatcher uriMatcher = new UriMatcher(-1);
        sUriMatcher = uriMatcher;
        uriMatcher.addURI("media", "*/audio/albums", 1);
        uriMatcher.addURI("media", "*/audio/artists", 2);
    }

    public MediaStoreContentResolverWrapper(Context context) {
        super(context.getContentResolver());
        this.mCapability = new MediaStoreCapability();
        this.mContext = context;
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public Capability getCapability() {
        return this.mCapability;
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        Locale locale = Locale.getDefault();
        if (str2 != null && locale.getCountry().equals(Locale.JAPAN.getCountry()) && isArtistAlbumYomiSupported()) {
            int iMatch = sUriMatcher.match(uri);
            if (iMatch == 1) {
                return queryAlbumWithYomiSort(uri, strArr, str, strArr2);
            }
            if (iMatch == 2) {
                return queryArtistWithYomiSort(uri, strArr, str, strArr2);
            }
            return getContentResolver().query(uri, strArr, str, strArr2, str2);
        }
        return getContentResolver().query(uri, strArr, str, strArr2, str2);
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public Cursor queryWithSetCursorWindowWidth(Uri uri, String[] strArr, String str, String[] strArr2, String str2, int i) {
        return query(uri, strArr, str, strArr2, str2);
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public InputStream openInputStream(Uri uri) throws FileNotFoundException {
        return getContentResolver().openInputStream(uri);
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public Uri insert(Uri uri, ContentValues contentValues) {
        return getContentResolver().insert(uri, contentValues);
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public int delete(Uri uri, String str, String[] strArr) {
        return getContentResolver().delete(uri, str, strArr);
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public int bulkInsert(Uri uri, ContentValues[] contentValuesArr) {
        return getContentResolver().bulkInsert(uri, contentValuesArr);
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public void notifyChange(Uri uri, ContentObserver contentObserver) {
        getContentResolver().notifyChange(uri, contentObserver);
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        return getContentResolver().update(uri, contentValues, str, strArr);
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public boolean moveItem(long j, int i, int i2) {
        return MediaStore.Audio.Playlists.Members.moveItem(getContentResolver(), j, i, i2);
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public void registerContentObserver(Uri uri, boolean z, ContentObserver contentObserver) {
        getContentResolver().registerContentObserver(uri, z, contentObserver);
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public void unregisterContentObserver(ContentObserver contentObserver) {
        getContentResolver().unregisterContentObserver(contentObserver);
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public String getType(Uri uri) {
        return getContentResolver().getType(uri);
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public Uri getTrackUri(int i) {
        return ContentUris.withAppendedId(MediaStore.Audio.Media.EXTERNAL_CONTENT_URI, i);
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public boolean isPlaylistUserCreated(long j) {
        String string;
        boolean z = false;
        if (j > -1) {
            Cursor cursorQuery = getContentResolver().query(Uri.withAppendedPath(MediaStore.Audio.Playlists.EXTERNAL_CONTENT_URI, String.valueOf(j)), new String[]{"_data"}, null, null, null);
            if (cursorQuery == null) {
                return false;
            }
            try {
                if (cursorQuery.moveToFirst() && ((string = cursorQuery.getString(cursorQuery.getColumnIndex("_data"))) == null || (string != null && (string.length() == 0 || string.startsWith(USER_CREATED_PLAYLIST_DATA_PATH))))) {
                    z = true;
                }
            } finally {
                cursorQuery.close();
            }
        }
        return z;
    }

    private Cursor queryAlbumWithYomiSort(Uri uri, String[] strArr, String str, String[] strArr2) {
        Cursor cursorQuery = getContentResolver().query(uri, getProjectionWithColumn(strArr, ExtensionColumns._ID), str, strArr2, ExtensionColumns._ID);
        if (cursorQuery == null) {
            return null;
        }
        return new YomiSortCursor(cursorQuery, getContentResolver().query(URI_ALBUM_YOMI, PROJECTION_ALBUM_YOMI, null, null, "album_id"), ExtensionColumns._ID, "album_id", MediaExtraStore.AlbumYomiColumns.ALBUM_YOMI, "album");
    }

    private String[] getProjectionWithColumn(String[] strArr, String str) {
        List listAsList = Arrays.asList(strArr);
        if (listAsList.contains(str)) {
            return strArr;
        }
        listAsList.add(str);
        return (String[]) listAsList.toArray();
    }

    private Cursor queryArtistWithYomiSort(Uri uri, String[] strArr, String str, String[] strArr2) {
        Cursor cursorQuery = getContentResolver().query(uri, getProjectionWithColumn(strArr, ExtensionColumns._ID), str, strArr2, ExtensionColumns._ID);
        if (cursorQuery == null) {
            return null;
        }
        return new YomiSortCursor(cursorQuery, getContentResolver().query(URI_ARTIST_YOMI, PROJECTION_ARTIST_YOMI, null, null, "artist_id"), ExtensionColumns._ID, "artist_id", MediaExtraStore.ArtistYomiColumns.ARTIST_YOMI, "artist");
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public boolean isTitleSortedByYomi() {
        if (!Locale.getDefault().getCountry().equals(Locale.JAPAN.getCountry())) {
            return false;
        }
        Boolean bool = this.mIsTitleYomiSupported;
        return bool != null ? bool.booleanValue() : isTitleYomiSupported();
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public boolean isArtistAlbumSortedByYomi() {
        if (!Locale.getDefault().getCountry().equals(Locale.JAPAN.getCountry())) {
            return false;
        }
        Boolean bool = this.mIsArtistAlbumYomiSupported;
        return bool != null ? bool.booleanValue() : isArtistAlbumYomiSupported();
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public boolean hasAlbumArt(long j) {
        Cursor cursorQuery = query(MediaStore.Audio.Albums.EXTERNAL_CONTENT_URI, PROJECTION_ALBUMART, "_id = " + j, null, null);
        String string = null;
        if (cursorQuery != null) {
            try {
                string = cursorQuery.moveToFirst() ? cursorQuery.getString(cursorQuery.getColumnIndex("album_art")) : null;
                cursorQuery.close();
            } catch (Throwable th) {
                cursorQuery.close();
                throw th;
            }
        }
        return string != null;
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public boolean hasArtistImage(long j) {
        Cursor cursorQuery = query(MediaExtraStore.ArtistImageInfo.EXTERNAL_CONTENT_URI, PROJECTION_ARTISTIMAGE, "_id = " + j, null, null);
        String string = null;
        if (cursorQuery != null) {
            try {
                string = cursorQuery.moveToFirst() ? cursorQuery.getString(cursorQuery.getColumnIndex("_data")) : null;
                cursorQuery.close();
            } catch (Throwable th) {
                cursorQuery.close();
                throw th;
            }
        }
        return string != null;
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public Cursor getNeverPlayedPlaylistCursor(long j, String[] strArr) {
        Cursor cursorQuery;
        String string = null;
        if (j != -1) {
            try {
                cursorQuery = query(Uri.withAppendedPath(MediaStore.Audio.Playlists.EXTERNAL_CONTENT_URI, j + "/members"), new String[]{"audio_id"}, "is_music <> 0", null, null);
            } catch (SQLiteException unused) {
                cursorQuery = null;
            }
        } else {
            cursorQuery = null;
        }
        if (cursorQuery != null) {
            try {
                if (cursorQuery.moveToFirst()) {
                    StringBuilder sb = new StringBuilder();
                    sb.append("is_music <> 0 AND ");
                    int columnIndex = cursorQuery.getColumnIndex("audio_id");
                    sb.append("_id NOT IN (");
                    do {
                        sb.append(cursorQuery.getInt(columnIndex));
                        if (!cursorQuery.isLast()) {
                            sb.append(",");
                        }
                    } while (cursorQuery.moveToNext());
                    sb.append(")");
                    string = sb.toString();
                }
            } finally {
                cursorQuery.close();
            }
        }
        return query(MediaStore.Audio.Media.EXTERNAL_CONTENT_URI, strArr, string, null, Constants.Intent.KEY_TITLE_OLD);
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public void removeTracks(Cursor cursor, ContentResolverWrapper.RemoveListener removeListener) {
        if (cursor == null) {
            throw new IllegalArgumentException("null tracks cursor is not allowed");
        }
        ArrayList arrayList = new ArrayList();
        if (cursor.moveToFirst()) {
            do {
                int i = cursor.getInt(cursor.getColumnIndex(ExtensionColumns._ID));
                String string = cursor.getString(cursor.getColumnIndex("_data"));
                if (removeListener != null) {
                    if (removeListener.filter(i) && new File(string).delete()) {
                        removeListener.onDeleted(i);
                        arrayList.add(Integer.valueOf(i));
                    } else {
                        removeListener.onFailed(i);
                    }
                } else if (new File(string).delete()) {
                    arrayList.add(Integer.valueOf(i));
                }
            } while (cursor.moveToNext());
        }
        removeTracksFromDatabase(arrayList);
    }

    private void removeTracksFromDatabase(List<Integer> list) {
        if (list.size() == 0) {
            return;
        }
        StringBuilder sb = new StringBuilder("_id IN (");
        sb.append(list.remove(0));
        int size = list.size();
        for (int i = 0; i < size; i++) {
            sb.append("," + list.get(i));
        }
        sb.append(")");
        delete(MediaStore.Audio.Media.EXTERNAL_CONTENT_URI, sb.toString(), null);
    }

    private boolean isTitleYomiSupported() {
        if (this.mIsTitleYomiSupported == null) {
            try {
                Class.forName(EXTENDED_MEDIA_STORE).getDeclaredField(COLUMN_NAME_TITLE_YOMI).get(null);
                this.mIsTitleYomiSupported = true;
            } catch (ClassNotFoundException unused) {
                this.mIsTitleYomiSupported = false;
            } catch (IllegalAccessException unused2) {
                this.mIsTitleYomiSupported = false;
            } catch (IllegalArgumentException unused3) {
                this.mIsTitleYomiSupported = false;
            } catch (NoSuchFieldException unused4) {
                this.mIsTitleYomiSupported = false;
            }
        }
        return this.mIsTitleYomiSupported.booleanValue();
    }

    private boolean isArtistAlbumYomiSupported() {
        if (this.mIsArtistAlbumYomiSupported == null) {
            PackageManager packageManager = this.mContext.getPackageManager();
            Uri uri = URI_ARTIST_YOMI;
            if (packageManager.resolveContentProvider(uri.getAuthority(), 0) != null) {
                try {
                    getContentResolver().query(uri, PROJECTION_ARTIST_YOMI, null, null, null).close();
                    this.mIsArtistAlbumYomiSupported = true;
                } catch (Exception unused) {
                    this.mIsArtistAlbumYomiSupported = false;
                }
            } else {
                this.mIsArtistAlbumYomiSupported = false;
            }
        }
        return this.mIsArtistAlbumYomiSupported.booleanValue();
    }
}
