package com.sonyericsson.mediaproxy.content.genie;

import android.content.ContentValues;
import android.content.Context;
import android.database.ContentObserver;
import android.database.Cursor;
import android.net.Uri;
import android.provider.MediaStore;
import android.text.TextUtils;
import android.util.Log;
import com.sony.walkman.mediadb.BaseConditionFactory;
import com.sony.walkman.mediadb.Constant;
import com.sony.walkman.mediadb.CoverArt;
import com.sony.walkman.mediadb.DeleteCondition;
import com.sony.walkman.mediadb.InsertCondition;
import com.sony.walkman.mediadb.MediaDatabaseClient;
import com.sony.walkman.mediadb.MediaDatabaseException;
import com.sony.walkman.mediadb.QueryCondition;
import com.sony.walkman.mediadb.RichMetadataFactory;
import com.sony.walkman.mediadb.Selection;
import com.sony.walkman.mediadb.SmartConditionFactory;
import com.sony.walkman.mediadb.Smfmf;
import com.sony.walkman.mediadb.SortOrder;
import com.sony.walkman.mediadb.SyncLyric;
import com.sony.walkman.mediadb.UpdateCondition;
import com.sonyericsson.album.video.common.Constants;
import com.sonyericsson.album.video.common.VideoTypeChecker;
import com.sonyericsson.mediaextra.provider.MediaExtraStore;
import com.sonyericsson.mediaproxy.content.Capability;
import com.sonyericsson.mediaproxy.content.ContentResolverWrapper;
import com.sonyericsson.mediaproxy.content.lyrics.Lyric;
import com.sonymobile.cinemapro.util.capability.SharedPrefsTranslator;
import com.sonymobile.providers.media.ExtensionColumns;
import java.io.FileNotFoundException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public class GenieContentResolverWrapper extends ContentResolverWrapper {
    private static final String AAD_FILE_PATH = "/mnt/sdcard/OMGAUDIO";
    private static final String ALBUM_ART_URI = "content://media/external/audio/albumart";
    private static final Pattern ARGS_EQUAL_REGEXP;
    private static final Pattern DESC_REGEXP;
    private static final boolean DOLOGGING = false;
    private static final Pattern EQUAL_ID_REGEXP;
    private static final Pattern EQUAL_STRING_REGEXP;
    private static final int INVALID_CURSOR_WINDOW_WIDTH = -1;
    private static final int INVALID_ID = -1;
    private static final Pattern IN_REGEXP;
    private static final Pattern LIMIT_REGEXP;
    private static final Pattern[] NEGATIVE_SELECTION_PATTERNS;
    private static final Pattern NOT_IN_REGEXP;
    private static final int PLAYED = 1;
    private static final Pattern[] POSITIVE_SELECTION_PATTERNS;
    private static final Pattern UNKNOWN_REGEXP;
    private static final String WHERE = " = ";
    private Capability mCapability;
    private MediaDatabaseClient mClient;
    private static final String[] ALBUM_ART_RAW_PROJ = {ExtensionColumns._ID, "album_rep_media_coverart"};
    private static final String[] ARTIST_IMAGE_RAW_PROJ = {ExtensionColumns._ID, "artist_image"};
    private static final String[] PROJECTION_FOR_YOMI = {ExtensionColumns._ID};
    private static final String[] PROJECTION_FOR_TRACK_ID_IN_PLAYLIST = {ExtensionColumns._ID, "reference_id"};
    private static final String[] PROJECTION_ID = {ExtensionColumns._ID};

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public boolean isArtistAlbumSortedByYomi() {
        return true;
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public boolean isTitleSortedByYomi() {
        return true;
    }

    static {
        Pattern patternCompile = Pattern.compile("(?<!NOT)\\s+IN\\s+\\((.*)\\)", 2);
        IN_REGEXP = patternCompile;
        Pattern patternCompile2 = Pattern.compile("\\s+NOT IN\\s+\\((.*)\\)", 2);
        NOT_IN_REGEXP = patternCompile2;
        Pattern patternCompile3 = Pattern.compile("\\s*\\w+\\s*=\\s*(\\d+)");
        EQUAL_ID_REGEXP = patternCompile3;
        Pattern patternCompile4 = Pattern.compile("\\s*\\w+\\s*=\\s*(\\D+)");
        EQUAL_STRING_REGEXP = patternCompile4;
        Pattern patternCompile5 = Pattern.compile("\\s*?=\\s*?\\?");
        ARGS_EQUAL_REGEXP = patternCompile5;
        DESC_REGEXP = Pattern.compile("\\s*(\\w+)\\s+DESC\\s*");
        LIMIT_REGEXP = Pattern.compile("LIMIT\\s+(\\d+)");
        UNKNOWN_REGEXP = Pattern.compile("replace\\((\\w+),\\s*\\\".+\\\",\\s*\\\"(.+)\\\"\\)");
        POSITIVE_SELECTION_PATTERNS = new Pattern[]{patternCompile, patternCompile5, patternCompile3, patternCompile4};
        NEGATIVE_SELECTION_PATTERNS = new Pattern[]{patternCompile2};
    }

    public GenieContentResolverWrapper(Context context) {
        super(context.getContentResolver());
        this.mClient = new MediaDatabaseClient(context);
        this.mCapability = new GenieCapability();
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public Capability getCapability() {
        return this.mCapability;
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        return executeQuery(uri, strArr, str, strArr2, str2, -1);
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public Cursor queryWithSetCursorWindowWidth(Uri uri, String[] strArr, String str, String[] strArr2, String str2, int i) {
        return executeQuery(uri, strArr, str, strArr2, str2, i);
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public InputStream openInputStream(Uri uri) throws FileNotFoundException {
        if (uri == null) {
            throw new IllegalArgumentException();
        }
        int iUriMatch = GenieConvertUtil.uriMatch(uri);
        if (iUriMatch == 200) {
            CoverArt coverart = getCoverart(Long.valueOf(uri.toString().substring(40)).longValue());
            if (coverart != null) {
                return coverart.getRawDataInputStream();
            }
            return null;
        }
        if (iUriMatch == 100) {
            try {
                CoverArt richMetadata = this.mClient.getRichMetadata(Constant.Volume.DEFAULT, Integer.valueOf(uri.toString().substring((MediaStore.Audio.Media.EXTERNAL_CONTENT_URI + SharedPrefsTranslator.CONNECTOR_SLASH).length())).intValue(), "coverart", CoverArt.class);
                if (richMetadata != null) {
                    return richMetadata.getRawDataInputStream();
                }
                return null;
            } catch (MediaDatabaseException unused) {
                throw new IllegalArgumentException("invalid parameter for openInputStream");
            }
        }
        if (iUriMatch == 210) {
            return null;
        }
        if (iUriMatch == 10005) {
            try {
                Smfmf richMetadata2 = this.mClient.getRichMetadata(Constant.Volume.DEFAULT, getIdFromUri(uri, MediaExtraStore.SmfmfInfo.EXTERNAL_CONTENT_URI + SharedPrefsTranslator.CONNECTOR_SLASH, null), "smfmf", Smfmf.class);
                if (richMetadata2 != null) {
                    return richMetadata2.getInputStream();
                }
                return null;
            } catch (MediaDatabaseException unused2) {
                throw new IllegalArgumentException("invalid parameter for openInputStream");
            }
        }
        return getContentResolver().openInputStream(uri);
    }

    private void insertAlbumYomi(ContentValues contentValues) {
        insertYomiInternal(contentValues.getAsString(MediaExtraStore.AlbumYomiColumns.ALBUM_YOMI), "album_sortstr", SmartConditionFactory.createQueryConditionAudioAlbumMediaList(Constant.Volume.DEFAULT, contentValues.getAsLong(MediaExtraStore.AlbumYomiColumns.ALBUM_ID).longValue()));
    }

    private void insertArtistYomi(ContentValues contentValues) {
        insertYomiInternal(contentValues.getAsString(MediaExtraStore.ArtistYomiColumns.ARTIST_YOMI), "artist_sortstr", SmartConditionFactory.createQueryConditionAudioArtistMediaList(Constant.Volume.DEFAULT, contentValues.getAsLong("artist_id").longValue()));
    }

    private void insertYomiInternal(String str, String str2, QueryCondition queryCondition) {
        try {
            Cursor cursorQuery = this.mClient.query(queryCondition, PROJECTION_FOR_YOMI);
            ContentValues contentValues = new ContentValues();
            if (cursorQuery != null) {
                try {
                    cursorQuery.moveToFirst();
                    do {
                        UpdateCondition updateConditionCreateUpdateCondition = SmartConditionFactory.createUpdateCondition(Constant.Volume.DEFAULT, cursorQuery.getLong(cursorQuery.getColumnIndex(ExtensionColumns._ID)));
                        contentValues.clear();
                        contentValues.put(str2, str);
                        try {
                            this.mClient.update(updateConditionCreateUpdateCondition, contentValues);
                        } catch (MediaDatabaseException unused) {
                            throw new IllegalArgumentException("Database error");
                        }
                    } while (cursorQuery.moveToNext());
                    cursorQuery.close();
                } catch (Throwable th) {
                    cursorQuery.close();
                    throw th;
                }
            }
        } catch (MediaDatabaseException unused2) {
            throw new IllegalArgumentException("Database error");
        }
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public Uri insert(Uri uri, ContentValues contentValues) {
        int iUriMatch = GenieConvertUtil.uriMatch(uri);
        if (iUriMatch == 6) {
            InsertCondition insertConditionCreateInsertConditionPlaylist = BaseConditionFactory.createInsertConditionPlaylist(Constant.Volume.DEFAULT);
            ContentValues contentValues2 = new ContentValues();
            contentValues2.put(Constants.Intent.KEY_TITLE_OLD, contentValues.getAsString("name"));
            try {
                return Uri.withAppendedPath(MediaStore.Audio.Playlists.EXTERNAL_CONTENT_URI, Long.valueOf(this.mClient.insert(insertConditionCreateInsertConditionPlaylist, contentValues2)).toString());
            } catch (MediaDatabaseException unused) {
                throw new IllegalArgumentException("invalid parameter for insert");
            }
        }
        if (iUriMatch == 300) {
            long idFromUri = getIdFromUri(uri, MediaStore.Audio.Playlists.EXTERNAL_CONTENT_URI + SharedPrefsTranslator.CONNECTOR_SLASH, "/members");
            InsertCondition insertConditionCreateInsertConditionIntoPlaylist = BaseConditionFactory.createInsertConditionIntoPlaylist(Constant.Volume.DEFAULT, idFromUri);
            ContentValues contentValues3 = new ContentValues();
            int iIntValue = contentValues.getAsInteger("audio_id").intValue();
            if (iIntValue != -1) {
                contentValues3.put(ExtensionColumns._ID, Integer.valueOf(iIntValue));
            }
            try {
                this.mClient.insert(insertConditionCreateInsertConditionIntoPlaylist, contentValues3);
                Integer asInteger = contentValues.getAsInteger("play_order");
                if (asInteger != null && asInteger.intValue() != -1) {
                    updatePlaylistMember((int) idFromUri, iIntValue, contentValues);
                }
            } catch (MediaDatabaseException unused2) {
                throw new IllegalArgumentException("invalid parameter for insert");
            }
        } else if (iUriMatch == 10002) {
            insertAlbumYomi(contentValues);
        } else if (iUriMatch == 10003) {
            insertArtistYomi(contentValues);
        } else if (iUriMatch == 10004) {
            addFaceInfo(contentValues.getAsInteger(MediaExtraStore.ArtistFaceInfoColumns.POSITION_X), contentValues.getAsInteger(MediaExtraStore.ArtistFaceInfoColumns.POSITION_Y), contentValues.getAsInteger("height"), contentValues.getAsInteger("width"), Long.parseLong(uri.getLastPathSegment()));
        } else {
            return getContentResolver().insert(uri, contentValues);
        }
        return null;
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public int delete(Uri uri, String str, String[] strArr) {
        int iDeleteId;
        int i;
        int iUriMatch = GenieConvertUtil.uriMatch(uri);
        int i2 = 0;
        if (iUriMatch == 300) {
            int idFromUri = getIdFromUri(uri, MediaStore.Audio.Playlists.EXTERNAL_CONTENT_URI + SharedPrefsTranslator.CONNECTOR_SLASH, "/members");
            if (!TextUtils.isEmpty(str)) {
                if (str.startsWith("audio_id")) {
                    int[] targetIds = getTargetIds("audio_id", str, null, POSITIVE_SELECTION_PATTERNS);
                    int length = targetIds.length;
                    int iDeleteId2 = 0;
                    while (i2 < length) {
                        int trackIdInPlaylist = getTrackIdInPlaylist(targetIds[i2], idFromUri);
                        if (trackIdInPlaylist != -1) {
                            iDeleteId2 += deleteId(trackIdInPlaylist);
                        }
                        i2++;
                    }
                    return iDeleteId2;
                }
                if (str.startsWith(ExtensionColumns._ID)) {
                    int[] targetIds2 = getTargetIds(ExtensionColumns._ID, str, null, POSITIVE_SELECTION_PATTERNS);
                    int length2 = targetIds2.length;
                    iDeleteId = 0;
                    while (i2 < length2) {
                        int i3 = targetIds2[i2];
                        if (i3 != -1) {
                            iDeleteId += deleteId(i3);
                        }
                        i2++;
                    }
                } else {
                    if (!str.startsWith("playlist_id")) {
                        return 0;
                    }
                    int[] targetIds3 = getTargetIds("playlist_id", str, null, POSITIVE_SELECTION_PATTERNS);
                    if (targetIds3.length <= 0 || (i = targetIds3[0]) == -1) {
                        return 0;
                    }
                    clearPlaylistMembers(i);
                    return 0;
                }
            } else {
                clearPlaylistMembers(idFromUri);
                return 0;
            }
        } else if (iUriMatch == 0) {
            int[] targetIds4 = getTargetIds(ExtensionColumns._ID, str, strArr, POSITIVE_SELECTION_PATTERNS);
            int length3 = targetIds4.length;
            iDeleteId = 0;
            while (i2 < length3) {
                iDeleteId += deleteId(targetIds4[i2]);
                i2++;
            }
        } else {
            if (iUriMatch == 10) {
                return deleteId(Integer.parseInt(uri.getPathSegments().get(3)));
            }
            if (iUriMatch != 6) {
                if (iUriMatch == 200) {
                    addAlbumArt(null, Long.parseLong(uri.getPathSegments().get(3)));
                    return 0;
                }
                return getContentResolver().delete(uri, str, strArr);
            }
            int[] targetIds5 = getTargetIds(ExtensionColumns._ID, str, strArr, POSITIVE_SELECTION_PATTERNS);
            int length4 = targetIds5.length;
            iDeleteId = 0;
            while (i2 < length4) {
                int i4 = targetIds5[i2];
                if (i4 != -1) {
                    iDeleteId += deleteId(i4);
                }
                i2++;
            }
        }
        return iDeleteId;
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public int bulkInsert(Uri uri, ContentValues[] contentValuesArr) {
        if (GenieConvertUtil.uriMatch(uri) != 300) {
            return 0;
        }
        int idFromUri = getIdFromUri(uri, MediaStore.Audio.Playlists.EXTERNAL_CONTENT_URI + SharedPrefsTranslator.CONNECTOR_SLASH, "/members");
        if (contentValuesArr.length != 0) {
            ContentValues[] contentValuesArr2 = new ContentValues[contentValuesArr.length];
            for (int i = 0; i < contentValuesArr.length; i++) {
                ContentValues contentValues = new ContentValues();
                Integer asInteger = contentValuesArr[i].getAsInteger("audio_id");
                if (asInteger != null && asInteger.intValue() != -1) {
                    contentValues.put(ExtensionColumns._ID, Long.valueOf(asInteger.intValue()));
                }
                Integer asInteger2 = contentValuesArr[i].getAsInteger("play_order");
                if (asInteger2 != null && asInteger2.intValue() != -1) {
                    contentValues.put("child_index", asInteger2);
                }
                contentValuesArr2[i] = contentValues;
            }
            InsertCondition insertConditionCreateInsertConditionIntoPlaylist = SmartConditionFactory.createInsertConditionIntoPlaylist(Constant.Volume.DEFAULT, idFromUri);
            insertConditionCreateInsertConditionIntoPlaylist.addOption(InsertCondition.InsertOption.OMIT_VERIFICATION);
            try {
                return this.mClient.bulkInsert(insertConditionCreateInsertConditionIntoPlaylist, contentValuesArr2);
            } catch (MediaDatabaseException e) {
                throw new IllegalArgumentException("invalid parameter for bulkInsert. " + e.getError());
            }
        }
        return getContentResolver().bulkInsert(uri, contentValuesArr);
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public void notifyChange(Uri uri, ContentObserver contentObserver) {
        int iUriMatch = GenieConvertUtil.uriMatch(uri);
        if (iUriMatch == -1) {
            getContentResolver().notifyChange(uri, contentObserver);
        } else {
            getContentResolver().notifyChange(convToQueryCondition(iUriMatch, uri, null, null, null, null).createResolverArgs().getUri(), contentObserver);
        }
    }

    private void clearPlaylistMembers(int i) {
        try {
            this.mClient.update(BaseConditionFactory.createReplacePlaylistUpdateCondition(Constant.Volume.DEFAULT, i, new long[0]), new ContentValues());
        } catch (MediaDatabaseException unused) {
            throw new IllegalStateException();
        }
    }

    private int updatePlaylistMember(int i, int i2, ContentValues contentValues) {
        int trackIdInPlaylist = getTrackIdInPlaylist(i2, i);
        if (trackIdInPlaylist == -1) {
            return -1;
        }
        try {
            return this.mClient.update(SmartConditionFactory.createUpdateCondition(Constant.Volume.DEFAULT, trackIdInPlaylist), GenieConvertUtil.convToRawContentValuesPlaylistMember(contentValues));
        } catch (MediaDatabaseException unused) {
            throw new IllegalStateException("Database error");
        }
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public void setPlayed(long j) {
        UpdateCondition updateConditionCreateUpdateCondition = SmartConditionFactory.createUpdateCondition(Constant.Volume.DEFAULT, j);
        ContentValues contentValues = new ContentValues();
        contentValues.put("play_count", (Integer) 1);
        try {
            this.mClient.update(updateConditionCreateUpdateCondition, contentValues);
        } catch (MediaDatabaseException unused) {
            throw new IllegalStateException("Database error");
        }
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        int iUpdate;
        int iUriMatch = GenieConvertUtil.uriMatch(uri);
        if (iUriMatch == -1) {
            return getContentResolver().update(uri, contentValues, str, strArr);
        }
        int i = 0;
        if (iUriMatch == 0 || iUriMatch == 10000) {
            ContentValues contentValuesConvToRawContentValuesMedia = GenieConvertUtil.convToRawContentValuesMedia(contentValues);
            int[] targetIds = getTargetIds(ExtensionColumns._ID, str, strArr, POSITIVE_SELECTION_PATTERNS);
            int length = targetIds.length;
            iUpdate = 0;
            while (i < length) {
                int i2 = targetIds[i];
                if (i2 != -1) {
                    iUpdate += update(i2, contentValuesConvToRawContentValuesMedia);
                }
                i++;
            }
        } else {
            if (iUriMatch != 6) {
                if (iUriMatch != 300) {
                    return -1;
                }
                int idFromUri = getIdFromUri(uri, MediaStore.Audio.Playlists.EXTERNAL_CONTENT_URI.toString() + SharedPrefsTranslator.CONNECTOR_SLASH, "/members");
                int[] targetIds2 = getTargetIds("audio_id", str, strArr, POSITIVE_SELECTION_PATTERNS);
                int length2 = targetIds2.length;
                int iUpdatePlaylistMember = -1;
                while (i < length2) {
                    int i3 = targetIds2[i];
                    if (i3 != -1) {
                        iUpdatePlaylistMember = updatePlaylistMember(idFromUri, i3, contentValues);
                    }
                    i++;
                }
                return iUpdatePlaylistMember;
            }
            ContentValues contentValuesConvToRawContentValuesPlaylist = GenieConvertUtil.convToRawContentValuesPlaylist(contentValues);
            int[] targetIds3 = getTargetIds(ExtensionColumns._ID, str, strArr, POSITIVE_SELECTION_PATTERNS);
            int length3 = targetIds3.length;
            iUpdate = 0;
            while (i < length3) {
                int i4 = targetIds3[i];
                if (i4 != -1) {
                    iUpdate += update(i4, contentValuesConvToRawContentValuesPlaylist);
                }
                i++;
            }
        }
        return iUpdate;
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public boolean moveItem(long j, int i, int i2) {
        if (j == -1 || i == -1 || i2 == -1) {
            throw new IllegalArgumentException("invalid parameter for moveItem");
        }
        try {
            return this.mClient.update(SmartConditionFactory.createMoveItemUpdateCondition(Constant.Volume.DEFAULT, j, (long) i, (long) i2), new ContentValues()) != 0;
        } catch (MediaDatabaseException unused) {
            throw new IllegalStateException("Database error");
        }
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public void registerContentObserver(Uri uri, boolean z, ContentObserver contentObserver) {
        int iUriMatch = GenieConvertUtil.uriMatch(uri);
        if (iUriMatch == -1) {
            getContentResolver().registerContentObserver(uri, z, contentObserver);
        } else {
            getContentResolver().registerContentObserver(convToQueryCondition(iUriMatch, uri, null, null, null, null).createResolverArgs().getUri(), z, contentObserver);
        }
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public void unregisterContentObserver(ContentObserver contentObserver) {
        getContentResolver().unregisterContentObserver(contentObserver);
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public String getType(Uri uri) {
        int iUriMatch = GenieConvertUtil.uriMatch(uri);
        if (iUriMatch == -1) {
            return getContentResolver().getType(uri);
        }
        return getContentResolver().getType(convToQueryCondition(iUriMatch, uri, null, null, null, null).createResolverArgs().getUri());
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public Lyric getSyncLyrics(int i) {
        try {
            SyncLyric richMetadata = this.mClient.getRichMetadata(Constant.Volume.DEFAULT, i, "synclyric", SyncLyric.class);
            if (richMetadata != null) {
                return new GenieSyncLyric(richMetadata);
            }
            return null;
        } catch (MediaDatabaseException unused) {
            throw new IllegalStateException("Database error");
        }
    }

    private int[] getTargetIds(String str, String str2, String[] strArr, Pattern[] patternArr) {
        int[] iArr = {-1};
        if (str2 != null && str2.contains(str) && patternArr != null) {
            for (Pattern pattern : patternArr) {
                Matcher matcher = pattern.matcher(str2);
                if (matcher.find()) {
                    if (matcher.pattern().equals(EQUAL_ID_REGEXP)) {
                        return new int[]{Integer.parseInt(matcher.group(matcher.groupCount()).trim())};
                    }
                    if (matcher.pattern().equals(ARGS_EQUAL_REGEXP) && strArr != null && strArr.length > 0) {
                        return new int[]{Integer.valueOf(strArr[0]).intValue()};
                    }
                    if (!matcher.pattern().equals(IN_REGEXP) && !matcher.pattern().equals(NOT_IN_REGEXP)) {
                        return iArr;
                    }
                    String strGroup = matcher.group(matcher.groupCount());
                    String[] strArrSplit = strGroup.split(",");
                    int length = !strGroup.isEmpty() ? strArrSplit.length : 0;
                    boolean z = strArr != null && strArr.length == strArrSplit.length;
                    if (length <= 0) {
                        return iArr;
                    }
                    int[] iArr2 = new int[length];
                    for (int i = 0; i < length; i++) {
                        String strTrim = strArrSplit[i].trim();
                        if (strTrim.equals("?")) {
                            iArr2[i] = z ? Integer.parseInt(strArr[i]) : -1;
                        } else {
                            iArr2[i] = Integer.parseInt(strTrim);
                        }
                    }
                    return iArr2;
                }
            }
        }
        return iArr;
    }

    private String[] getTargetStrings(String str, String str2, String[] strArr, Pattern[] patternArr) {
        String[] strArr2 = {null};
        if (str2 != null && str2.contains(str) && patternArr != null) {
            for (Pattern pattern : patternArr) {
                Matcher matcher = pattern.matcher(str2);
                if (matcher.find()) {
                    if (matcher.pattern().equals(EQUAL_STRING_REGEXP)) {
                        return new String[]{matcher.group(matcher.groupCount()).trim()};
                    }
                    if (matcher.pattern().equals(ARGS_EQUAL_REGEXP) && strArr != null && strArr.length > 0) {
                        return new String[]{strArr[0]};
                    }
                    if (!matcher.pattern().equals(IN_REGEXP) && !matcher.pattern().equals(NOT_IN_REGEXP)) {
                        return strArr2;
                    }
                    String strGroup = matcher.group(matcher.groupCount());
                    String[] strArrSplit = strGroup.split(",");
                    int length = !strGroup.isEmpty() ? strArrSplit.length : 0;
                    boolean z = strArr != null && strArr.length == strArrSplit.length;
                    if (length <= 0) {
                        return strArr2;
                    }
                    String[] strArr3 = new String[length];
                    for (int i = 0; i < length; i++) {
                        String strTrim = strArrSplit[i].trim();
                        if (strTrim.equals("?")) {
                            strArr3[i] = z ? strArr[i] : null;
                        } else {
                            strArr3[i] = strTrim;
                        }
                    }
                    return strArr3;
                }
            }
        }
        return strArr2;
    }

    private QueryCondition convToQueryConditionTrackWithTrackId(String str, String[] strArr, Pattern[] patternArr) {
        int[] targetIds = getTargetIds(ExtensionColumns._ID, str, strArr, patternArr);
        if (targetIds.length == 1 && targetIds[0] == -1) {
            return null;
        }
        QueryCondition queryConditionCreateQueryConditionAudioMediaList = SmartConditionFactory.createQueryConditionAudioMediaList(Constant.Volume.DEFAULT);
        for (int i : targetIds) {
            queryConditionCreateQueryConditionAudioMediaList.addSelection(Selection.eq(ExtensionColumns._ID, Integer.valueOf(i)));
        }
        return queryConditionCreateQueryConditionAudioMediaList;
    }

    private QueryCondition convToQueryConditionTrack(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        if (str == null) {
            return SmartConditionFactory.createQueryConditionAudioMediaList(Constant.Volume.DEFAULT);
        }
        Pattern[] patternArr = POSITIVE_SELECTION_PATTERNS;
        int i = getTargetIds("artist_id", str, strArr2, patternArr)[0];
        if (i != -1) {
            return SmartConditionFactory.createQueryConditionAudioArtistMediaList(Constant.Volume.DEFAULT, i);
        }
        int i2 = getTargetIds(MediaExtraStore.AlbumYomiColumns.ALBUM_ID, str, strArr2, patternArr)[0];
        if (i2 != -1) {
            return SmartConditionFactory.createQueryConditionAudioAlbumMediaList(Constant.Volume.DEFAULT, i2);
        }
        String str3 = getTargetStrings("_data", str, strArr2, patternArr)[0];
        if (str3 != null) {
            return SmartConditionFactory.createQueryConditionMedia(Constant.Volume.DEFAULT, str3);
        }
        QueryCondition queryConditionConvToQueryConditionTrackWithTrackId = convToQueryConditionTrackWithTrackId(str, strArr2, patternArr);
        if (queryConditionConvToQueryConditionTrackWithTrackId != null) {
            return queryConditionConvToQueryConditionTrackWithTrackId;
        }
        QueryCondition queryConditionConvToQueryConditionTrackWithTrackId2 = convToQueryConditionTrackWithTrackId(str, strArr2, NEGATIVE_SELECTION_PATTERNS);
        return queryConditionConvToQueryConditionTrackWithTrackId2 != null ? queryConditionConvToQueryConditionTrackWithTrackId2 : SmartConditionFactory.createQueryConditionAudioMediaList(Constant.Volume.DEFAULT);
    }

    private QueryCondition convToQueryConditionAlbum(Uri uri, String str, String[] strArr, String str2) {
        if (str == null) {
            return SmartConditionFactory.createQueryConditionAudioAlbumList(Constant.Volume.DEFAULT);
        }
        int i = getTargetIds("artist_id", str, strArr, POSITIVE_SELECTION_PATTERNS)[0];
        if (i != -1) {
            return SmartConditionFactory.createQueryConditionAudioAlbumMediaList(Constant.Volume.DEFAULT, i);
        }
        return SmartConditionFactory.createQueryConditionAudioAlbumList(Constant.Volume.DEFAULT);
    }

    private QueryCondition convToQueryConditionArtist(Uri uri, String str, String[] strArr, String str2) {
        QueryCondition queryConditionCreateQueryConditionAudioArtistList = SmartConditionFactory.createQueryConditionAudioArtistList(Constant.Volume.DEFAULT);
        if (str != null) {
            boolean z = false;
            for (int i : getTargetIds(ExtensionColumns._ID, str, strArr, POSITIVE_SELECTION_PATTERNS)) {
                if (i != -1) {
                    queryConditionCreateQueryConditionAudioArtistList.addSelection(Selection.eq("artist_id", Integer.valueOf(i)));
                    z = true;
                }
            }
            if (!z) {
                for (String str3 : getTargetStrings("artist", str, strArr, POSITIVE_SELECTION_PATTERNS)) {
                    if (str3 != null) {
                        queryConditionCreateQueryConditionAudioArtistList.addSelection(Selection.eq("artist", str3));
                    }
                }
            }
        }
        return queryConditionCreateQueryConditionAudioArtistList;
    }

    private QueryCondition convToQueryConditionPlaylist(Uri uri, String str, String[] strArr, String str2) {
        QueryCondition queryConditionCreateQueryConditionAudioPlaylistList = SmartConditionFactory.createQueryConditionAudioPlaylistList(Constant.Volume.DEFAULT);
        if (str != null) {
            for (int i : getTargetIds(ExtensionColumns._ID, str, strArr, POSITIVE_SELECTION_PATTERNS)) {
                if (i != -1) {
                    queryConditionCreateQueryConditionAudioPlaylistList.addSelection(Selection.eq(ExtensionColumns._ID, Integer.valueOf(i)));
                }
            }
            for (String str3 : getTargetStrings("name", str, strArr, POSITIVE_SELECTION_PATTERNS)) {
                if (str3 != null) {
                    queryConditionCreateQueryConditionAudioPlaylistList.addSelection(Selection.eq(Constants.Intent.KEY_TITLE_OLD, str3));
                }
            }
            for (String str4 : getTargetStrings("name", str, strArr, new Pattern[]{NOT_IN_REGEXP})) {
                if (str4 != null) {
                    queryConditionCreateQueryConditionAudioPlaylistList.addSelection(Selection.ne(Constants.Intent.KEY_TITLE_OLD, str4));
                }
            }
        }
        return queryConditionCreateQueryConditionAudioPlaylistList;
    }

    private QueryCondition convToQueryConditionAudioInfo(Uri uri, String str, String[] strArr, String str2) {
        int i;
        int i2;
        QueryCondition queryConditionCreateQueryConditionAudioMediaList = SmartConditionFactory.createQueryConditionAudioMediaList(Constant.Volume.DEFAULT);
        if (str != null) {
            Pattern[] patternArr = POSITIVE_SELECTION_PATTERNS;
            int[] targetIds = getTargetIds(ExtensionColumns._ID, str, strArr, patternArr);
            if (targetIds.length > 0 && (i2 = targetIds[0]) != -1) {
                queryConditionCreateQueryConditionAudioMediaList.addSelection(Selection.eq(ExtensionColumns._ID, Integer.valueOf(i2)));
            }
            int[] targetIds2 = getTargetIds(MediaExtraStore.AudioInfoColumns.CLEANUP_FLAG, str, strArr, patternArr);
            if (targetIds2.length > 0 && (i = targetIds2[0]) != -1) {
                queryConditionCreateQueryConditionAudioMediaList.addSelection(Selection.eq(MediaExtraStore.AudioInfoColumns.CLEANUP_FLAG, Integer.valueOf(i)));
            }
        }
        return queryConditionCreateQueryConditionAudioMediaList;
    }

    private QueryCondition convToQueryConditionAlbumYomi(Uri uri, String str, String[] strArr, String str2) {
        if (str == null) {
            return SmartConditionFactory.createQueryConditionAudioAlbumList(Constant.Volume.DEFAULT);
        }
        int idFromString = getIdFromString(str, "album_id = ", null);
        if (idFromString != -1) {
            return SmartConditionFactory.createQueryConditionAudioAlbumMediaList(Constant.Volume.DEFAULT, idFromString);
        }
        return null;
    }

    private QueryCondition convToQueryConditionArtistYomi(Uri uri, String str, String[] strArr, String str2) {
        if (str == null) {
            return SmartConditionFactory.createQueryConditionAudioArtistList(Constant.Volume.DEFAULT);
        }
        int idFromString = getIdFromString(str, "artist_id = ", null);
        if (idFromString != -1) {
            return SmartConditionFactory.createQueryConditionAudioArtistMediaList(Constant.Volume.DEFAULT, idFromString);
        }
        return null;
    }

    private QueryCondition convToQueryConditionGenre(Uri uri, String str, String[] strArr, String str2) {
        String str3;
        QueryCondition queryConditionCreateQueryConditionAudioGenreList = SmartConditionFactory.createQueryConditionAudioGenreList(Constant.Volume.DEFAULT);
        if (str != null && (str3 = getTargetStrings("name", str, strArr, POSITIVE_SELECTION_PATTERNS)[0]) != null) {
            queryConditionCreateQueryConditionAudioGenreList.addSelection(Selection.like("genre", str3));
        }
        return queryConditionCreateQueryConditionAudioGenreList;
    }

    private QueryCondition convToQueryCondition(int i, Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        if (i == 100) {
            return SmartConditionFactory.createQueryConditionMedia(Constant.Volume.DEFAULT, getIdFromUri(uri, MediaStore.Audio.Media.EXTERNAL_CONTENT_URI + SharedPrefsTranslator.CONNECTOR_SLASH, null));
        }
        if (i == 220) {
            return SmartConditionFactory.createQueryConditionAudioArtistAlbumList(Constant.Volume.DEFAULT, getIdFromUri(uri, MediaStore.Audio.Artists.EXTERNAL_CONTENT_URI.toString() + SharedPrefsTranslator.CONNECTOR_SLASH, "/album"));
        }
        if (i == 300) {
            QueryCondition queryConditionCreateQueryConditionAudioPlaylistMediaList = SmartConditionFactory.createQueryConditionAudioPlaylistMediaList(Constant.Volume.DEFAULT, getIdFromUri(uri, MediaStore.Audio.Playlists.EXTERNAL_CONTENT_URI + SharedPrefsTranslator.CONNECTOR_SLASH, "/members"));
            int[] targetIds = getTargetIds("audio_id", str, strArr2, POSITIVE_SELECTION_PATTERNS);
            for (int i2 : targetIds) {
                if (i2 != -1) {
                    queryConditionCreateQueryConditionAudioPlaylistMediaList.addSelection(Selection.eq("reference_id", Integer.valueOf(i2)));
                }
            }
            return setLimit(i, setSortOrderDesc(i, queryConditionCreateQueryConditionAudioPlaylistMediaList, str2), str2);
        }
        if (i == 1000) {
            return SmartConditionFactory.createQueryConditionVideoMediaList(Constant.Volume.DEFAULT);
        }
        if (i == 1100) {
            return SmartConditionFactory.createQueryConditionMedia(Constant.Volume.DEFAULT, getIdFromUri(uri, MediaStore.Video.Media.EXTERNAL_CONTENT_URI + SharedPrefsTranslator.CONNECTOR_SLASH, null));
        }
        if (i == 1006) {
            return SmartConditionFactory.createQueryConditionAudioGenreMediaList(Constant.Volume.DEFAULT, getIdFromUri(uri, MediaStore.Audio.Genres.EXTERNAL_CONTENT_URI + SharedPrefsTranslator.CONNECTOR_SLASH, "/members"));
        }
        if (i == 1007) {
            int idFromUri = getIdFromUri(uri, MediaStore.Audio.Media.EXTERNAL_CONTENT_URI + SharedPrefsTranslator.CONNECTOR_SLASH, "/genre");
            QueryCondition queryConditionCreateQueryConditionAudioGenreList = SmartConditionFactory.createQueryConditionAudioGenreList(Constant.Volume.DEFAULT);
            queryConditionCreateQueryConditionAudioGenreList.addSelection(Selection.eq(ExtensionColumns._ID, Integer.valueOf(idFromUri)));
            return queryConditionCreateQueryConditionAudioGenreList;
        }
        switch (i) {
            case 0:
                QueryCondition queryConditionConvToQueryConditionTrack = convToQueryConditionTrack(uri, strArr, str, strArr2, str2);
                return queryConditionConvToQueryConditionTrack != null ? setLimit(i, setSortOrderDesc(i, queryConditionConvToQueryConditionTrack, str2), str2) : queryConditionConvToQueryConditionTrack;
            case 1:
                return convToQueryConditionAlbum(uri, str, strArr2, str2);
            case 2:
                return convToQueryConditionArtist(uri, str, strArr2, str2);
            case 3:
                return convToQueryConditionGenre(uri, str, strArr2, str2);
            case 4:
                return SmartConditionFactory.createQueryConditionAudioYearList(Constant.Volume.DEFAULT);
            case 5:
                return SmartConditionFactory.createQueryConditionAudioRecentAlbumList(Constant.Volume.DEFAULT, 0L);
            case 6:
                return convToQueryConditionPlaylist(uri, str, strArr2, str2);
            default:
                switch (i) {
                    case 8:
                        QueryCondition queryConditionCreateQueryConditionAudioAlbumList = SmartConditionFactory.createQueryConditionAudioAlbumList(Constant.Volume.DEFAULT);
                        queryConditionCreateQueryConditionAudioAlbumList.addSelection(Selection.eq(MediaExtraStore.AlbumYomiColumns.ALBUM_ID, Integer.valueOf(Integer.parseInt(uri.getPathSegments().get(3)))));
                        return queryConditionCreateQueryConditionAudioAlbumList;
                    case 9:
                        QueryCondition queryConditionCreateQueryConditionAudioArtistList = SmartConditionFactory.createQueryConditionAudioArtistList(Constant.Volume.DEFAULT);
                        queryConditionCreateQueryConditionAudioArtistList.addSelection(Selection.eq("artist_id", Integer.valueOf(Integer.parseInt(uri.getPathSegments().get(3)))));
                        return queryConditionCreateQueryConditionAudioArtistList;
                    case 10:
                        QueryCondition queryConditionCreateQueryConditionAudioPlaylistList = SmartConditionFactory.createQueryConditionAudioPlaylistList(Constant.Volume.DEFAULT);
                        queryConditionCreateQueryConditionAudioPlaylistList.addSelection(Selection.eq(ExtensionColumns._ID, Integer.valueOf(Integer.parseInt(uri.getPathSegments().get(3)))));
                        return queryConditionCreateQueryConditionAudioPlaylistList;
                    default:
                        switch (i) {
                            case GenieConvertUtil.URI_TYPE_EXTRA_AUDIO_INFO /* 10000 */:
                                return convToQueryConditionAudioInfo(uri, str, strArr2, str2);
                            case GenieConvertUtil.URI_TYPE_EXTRA_AUDIO_INFO_ID /* 10001 */:
                                QueryCondition queryConditionCreateQueryConditionAudioMediaList = SmartConditionFactory.createQueryConditionAudioMediaList(Constant.Volume.DEFAULT);
                                queryConditionCreateQueryConditionAudioMediaList.addSelection(Selection.eq(ExtensionColumns._ID, Long.valueOf(getIdFromUri(uri, MediaExtraStore.AudioInfo.EXTERNAL_CONTENT_URI + SharedPrefsTranslator.CONNECTOR_SLASH, null))));
                                return queryConditionCreateQueryConditionAudioMediaList;
                            case GenieConvertUtil.URI_TYPE_EXTRA_ALBUM_YOMI /* 10002 */:
                                return convToQueryConditionAlbumYomi(uri, str, strArr2, str2);
                            case GenieConvertUtil.URI_TYPE_EXTRA_ARTIST_YOMI /* 10003 */:
                                return convToQueryConditionArtistYomi(uri, str, strArr2, str2);
                            case GenieConvertUtil.URI_TYPE_EXTRA_ARTIST_FACE_INFO_ID /* 10004 */:
                                return SmartConditionFactory.createQueryConditionAudioArtistMediaList(Constant.Volume.DEFAULT, Long.parseLong(uri.getLastPathSegment()));
                            case GenieConvertUtil.URI_TYPE_EXTRA_SMFMF_INFO_ID /* 10005 */:
                                return SmartConditionFactory.createQueryConditionMedia(Constant.Volume.DEFAULT, getIdFromUri(uri, MediaExtraStore.SmfmfInfo.EXTERNAL_CONTENT_URI + SharedPrefsTranslator.CONNECTOR_SLASH, null));
                            default:
                                return null;
                        }
                }
        }
    }

    private String[] convToRawProjection(int i, String[] strArr) {
        if (strArr == null) {
            throw new IllegalArgumentException();
        }
        ArrayList arrayList = new ArrayList();
        for (String str : strArr) {
            String strConvToRawColumnName = GenieConvertUtil.convToRawColumnName(i, str);
            if (strConvToRawColumnName != null) {
                if (strConvToRawColumnName.equals(GenieConvertUtil.SMFMF_VERSIONS)) {
                    arrayList.add("smfmf_12tonev1_state");
                    arrayList.add("smfmf_12tonev2_state");
                }
                arrayList.add(strConvToRawColumnName);
            }
        }
        if (i == 1 && arrayList.contains("album")) {
            arrayList.add("album_sortstr");
        }
        if (i == 2 && arrayList.contains("artist")) {
            arrayList.add("artist_sortstr");
        }
        return (String[]) arrayList.toArray(new String[0]);
    }

    private byte[] getCoverArtBlob(long j) {
        try {
            Cursor cursorQuery = this.mClient.query(SmartConditionFactory.createQueryConditionAlbum(Constant.Volume.DEFAULT, j), ALBUM_ART_RAW_PROJ);
            byte[] blob = null;
            if (cursorQuery != null) {
                try {
                    blob = cursorQuery.moveToFirst() ? cursorQuery.getBlob(cursorQuery.getColumnIndex("album_rep_media_coverart")) : null;
                } finally {
                    cursorQuery.close();
                }
            }
            return blob;
        } catch (MediaDatabaseException unused) {
            throw new IllegalArgumentException("invalid parameter for getCoverArtBlob");
        }
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public boolean hasAlbumArt(long j) {
        return getCoverArtBlob(j) != null;
    }

    private CoverArt getCoverart(long j) {
        byte[] coverArtBlob = getCoverArtBlob(j);
        if (coverArtBlob != null) {
            return this.mClient.getRichMetadata(coverArtBlob, CoverArt.class);
        }
        return null;
    }

    private byte[] getArtistImageBlob(long j) {
        try {
            Cursor cursorQuery = this.mClient.query(SmartConditionFactory.createQueryConditionArtist(Constant.Volume.DEFAULT, j), ARTIST_IMAGE_RAW_PROJ);
            byte[] blob = null;
            if (cursorQuery != null) {
                try {
                    blob = cursorQuery.moveToFirst() ? cursorQuery.getBlob(cursorQuery.getColumnIndex("artist_image")) : null;
                } finally {
                    cursorQuery.close();
                }
            }
            return blob;
        } catch (MediaDatabaseException unused) {
            throw new IllegalArgumentException("invalid parameter for getArtistImageBlob");
        }
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public boolean hasArtistImage(long j) {
        return getArtistImageBlob(j) != null;
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public Uri getTrackUri(int i) {
        Cursor cursorQuery;
        Uri uriBuild = null;
        try {
            cursorQuery = this.mClient.query(SmartConditionFactory.createQueryConditionMedia(Constant.Volume.DEFAULT, i), new String[]{ExtensionColumns._ID, "filepath"});
        } catch (MediaDatabaseException unused) {
            Log.e(com.sonyericsson.mediaproxy.content.common.Constants.LOG_TAG, "query error in getTrackUri");
            cursorQuery = null;
        }
        if (cursorQuery != null) {
            try {
                if (cursorQuery.moveToFirst()) {
                    String string = cursorQuery.getString(cursorQuery.getColumnIndex("filepath"));
                    Uri.Builder builder = new Uri.Builder();
                    builder.path(string);
                    builder.scheme(VideoTypeChecker.SCHEME_FILE);
                    uriBuild = builder.build();
                }
            } finally {
                cursorQuery.close();
            }
        }
        return uriBuild;
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public String getColumnName(String str) {
        return GenieConvertUtil.convToMediaRawColumnName(str);
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public Uri getRawUri(Uri uri) {
        if (uri == null) {
            throw new IllegalArgumentException("uri cannot be null");
        }
        int iUriMatch = GenieConvertUtil.uriMatch(uri);
        return iUriMatch == -1 ? uri : convToQueryCondition(iUriMatch, uri, null, null, null, null).createResolverArgs().getUri();
    }

    private static int getIdFromUri(Uri uri, String str, String str2) {
        String string = uri.toString();
        return Integer.valueOf(string.substring(str != null ? str.length() : 0, str2 != null ? string.indexOf(str2) : string.length())).intValue();
    }

    private static int getIdFromString(String str, String str2, String str3) {
        return Integer.valueOf(str.substring(str2 != null ? str2.length() : 0, str3 != null ? str.indexOf(str3) : str.length())).intValue();
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public boolean isPlaylistUserCreated(long j) {
        boolean z = false;
        if (j == -1) {
            return false;
        }
        String[] strArr = {"playlist_type"};
        try {
            Cursor cursorQuery = this.mClient.query(convToQueryCondition(10, Uri.withAppendedPath(MediaStore.Audio.Playlists.EXTERNAL_CONTENT_URI, String.valueOf(j)), null, null, null, null), strArr);
            if (cursorQuery == null) {
                return false;
            }
            try {
                if (cursorQuery.moveToFirst() && cursorQuery.getInt(cursorQuery.getColumnIndex("playlist_type")) == 6) {
                    z = true;
                }
                return z;
            } finally {
                cursorQuery.close();
            }
        } catch (MediaDatabaseException unused) {
            throw new IllegalStateException("Database error");
        }
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public void addAlbumArt(byte[] bArr, long j) {
        try {
            Cursor cursorQuery = this.mClient.query(SmartConditionFactory.createQueryConditionAudioAlbumMediaList(Constant.Volume.DEFAULT, j), new String[]{ExtensionColumns._ID});
            CoverArt coverArtCreateCoverArt = bArr != null ? RichMetadataFactory.createCoverArt(bArr) : null;
            if (cursorQuery != null) {
                try {
                    cursorQuery.moveToFirst();
                    do {
                        try {
                            this.mClient.setRichMetadata(Constant.Volume.DEFAULT, cursorQuery.getLong(cursorQuery.getColumnIndex(ExtensionColumns._ID)), "coverart", coverArtCreateCoverArt);
                        } catch (MediaDatabaseException unused) {
                            throw new IllegalArgumentException("Database error");
                        }
                    } while (cursorQuery.moveToNext());
                    cursorQuery.close();
                } catch (Throwable th) {
                    cursorQuery.close();
                    throw th;
                }
            }
        } catch (MediaDatabaseException unused2) {
            throw new IllegalArgumentException("Database error");
        }
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public void addSmfmfData(byte[] bArr, long j) {
        Smfmf smfmf;
        try {
            smfmf = (Smfmf) this.mClient.getRichMetadata(Constant.Volume.DEFAULT, j, "smfmf", Smfmf.class);
        } catch (MediaDatabaseException unused) {
            smfmf = null;
        }
        Smfmf smfmfCreateSmfmf = RichMetadataFactory.createSmfmf(bArr);
        if (smfmf != null) {
            smfmfCreateSmfmf = smfmfCreateSmfmf.merge(smfmf);
        }
        try {
            this.mClient.setRichMetadata(Constant.Volume.DEFAULT, j, "smfmf", smfmfCreateSmfmf);
        } catch (MediaDatabaseException unused2) {
            throw new IllegalArgumentException("Database error");
        }
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public void addGenre(String str, long j) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("genre", str);
        try {
            this.mClient.update(SmartConditionFactory.createUpdateCondition(Constant.Volume.DEFAULT, j), contentValues);
        } catch (MediaDatabaseException unused) {
            throw new IllegalArgumentException("Database error");
        }
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public void addArtistImage(byte[] bArr, long j) {
        long firstMediaIdInArtist = getFirstMediaIdInArtist(j);
        if (firstMediaIdInArtist != -1) {
            try {
                this.mClient.setRichMetadata(Constant.Volume.DEFAULT, firstMediaIdInArtist, "artist_image", RichMetadataFactory.createCoverArt(bArr));
            } catch (MediaDatabaseException unused) {
            }
        }
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public void addArtistImage(String str, long j) {
        long firstMediaIdInArtist = getFirstMediaIdInArtist(j);
        if (firstMediaIdInArtist != -1) {
            try {
                this.mClient.setRichMetadata(Constant.Volume.DEFAULT, firstMediaIdInArtist, "artist_image", RichMetadataFactory.createCoverArt(str));
            } catch (MediaDatabaseException unused) {
            }
        }
    }

    private int getTrackIdInPlaylist(int i, int i2) {
        int i3 = -1;
        if (i2 != -1) {
            try {
                Cursor cursorQuery = this.mClient.query(SmartConditionFactory.createQueryConditionAudioPlaylistMediaList(Constant.Volume.DEFAULT, i2), PROJECTION_FOR_TRACK_ID_IN_PLAYLIST);
                if (cursorQuery != null) {
                    try {
                        cursorQuery.moveToFirst();
                        while (!cursorQuery.isAfterLast()) {
                            if (cursorQuery.getLong(cursorQuery.getColumnIndex("reference_id")) == i) {
                                i3 = cursorQuery.getInt(cursorQuery.getColumnIndex(ExtensionColumns._ID));
                                break;
                            }
                            cursorQuery.moveToNext();
                        }
                    } finally {
                        cursorQuery.close();
                    }
                }
            } catch (MediaDatabaseException unused) {
                throw new IllegalStateException("Database error");
            }
        }
        return i3;
    }

    private int deleteId(int i) {
        try {
            return this.mClient.delete(SmartConditionFactory.createDeleteCondition(Constant.Volume.DEFAULT, i));
        } catch (MediaDatabaseException unused) {
            throw new IllegalStateException("Database error");
        }
    }

    private int update(long j, ContentValues contentValues) {
        try {
            return this.mClient.update(SmartConditionFactory.createUpdateCondition(Constant.Volume.DEFAULT, j), contentValues);
        } catch (MediaDatabaseException unused) {
            throw new IllegalStateException("Database error");
        }
    }

    private long getFirstMediaIdInArtist(long j) {
        Cursor cursorQuery;
        try {
            cursorQuery = this.mClient.query(SmartConditionFactory.createQueryConditionAudioArtistMediaList(Constant.Volume.DEFAULT, j), PROJECTION_ID);
        } catch (MediaDatabaseException unused) {
            cursorQuery = null;
        }
        long j2 = -1;
        if (cursorQuery != null) {
            try {
                j2 = cursorQuery.moveToFirst() ? cursorQuery.getLong(cursorQuery.getColumnIndex(ExtensionColumns._ID)) : -1L;
            } finally {
                cursorQuery.close();
            }
        }
        return j2;
    }

    private QueryCondition setSortOrderDesc(int i, QueryCondition queryCondition, String str) {
        if (TextUtils.isEmpty(str)) {
            return queryCondition;
        }
        Matcher matcher = DESC_REGEXP.matcher(str);
        if (matcher.find()) {
            String strGroup = matcher.group(matcher.groupCount());
            if (!TextUtils.isEmpty(strGroup)) {
                String strConvToRawColumnName = GenieConvertUtil.convToRawColumnName(i, strGroup);
                SortOrder sortOrder = new SortOrder();
                sortOrder.add(strConvToRawColumnName, SortOrder.Order.DESCEND);
                queryCondition.setSortOrder(sortOrder);
            }
        }
        return queryCondition;
    }

    private QueryCondition setLimit(int i, QueryCondition queryCondition, String str) {
        if (TextUtils.isEmpty(str)) {
            return queryCondition;
        }
        Matcher matcher = LIMIT_REGEXP.matcher(str);
        if (matcher.find()) {
            String strGroup = matcher.group(matcher.groupCount());
            if (!TextUtils.isEmpty(strGroup)) {
                queryCondition.setLimit(Integer.valueOf(strGroup.trim()).intValue());
            }
        }
        return queryCondition;
    }

    private Cursor executeQuery(Uri uri, String[] strArr, String str, String[] strArr2, String str2, int i) {
        if (uri == null) {
            throw new IllegalArgumentException("uri cannot be null");
        }
        int iUriMatch = GenieConvertUtil.uriMatch(uri);
        if (iUriMatch == -1) {
            return getContentResolver().query(uri, strArr, str, strArr2, str2);
        }
        QueryCondition queryConditionConvToQueryCondition = convToQueryCondition(iUriMatch, uri, strArr, str, strArr2, str2);
        if (i != -1) {
            queryConditionConvToQueryCondition.setWindowWidth(i);
        }
        try {
            Cursor cursorQuery = this.mClient.query(queryConditionConvToQueryCondition, convToRawProjection(iUriMatch, strArr));
            if (cursorQuery != null) {
                return new GenieCursor(iUriMatch, cursorQuery, getUnknownInfo(iUriMatch, strArr, cursorQuery));
            }
            return null;
        } catch (MediaDatabaseException unused) {
            throw new IllegalArgumentException("invalid parameter for query");
        }
    }

    private void addFaceInfo(Integer num, Integer num2, Integer num3, Integer num4, long j) {
        if (getFirstMediaIdInArtist(j) != -1) {
            ContentValues contentValues = new ContentValues();
            if (num != null) {
                contentValues.put("artist_facex", num);
            }
            if (num2 != null) {
                contentValues.put("artist_facey", num2);
            }
            if (num3 != null) {
                contentValues.put("artist_facew", num3);
            }
            if (num4 != null) {
                contentValues.put("artist_faceh", num4);
            }
            update(j, contentValues);
        }
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public Cursor getNeverPlayedPlaylistCursor(long j, String[] strArr) {
        QueryCondition queryConditionCreateQueryConditionAudioMediaList = SmartConditionFactory.createQueryConditionAudioMediaList(Constant.Volume.DEFAULT);
        queryConditionCreateQueryConditionAudioMediaList.addSelection(Selection.eq("play_count", 0).or(Selection.isNull("play_count")));
        try {
            return this.mClient.query(queryConditionCreateQueryConditionAudioMediaList, strArr);
        } catch (MediaDatabaseException unused) {
            throw new IllegalStateException("Database error");
        }
    }

    @Override // com.sonyericsson.mediaproxy.content.ContentResolverWrapper
    public void removeTracks(Cursor cursor, ContentResolverWrapper.RemoveListener removeListener) {
        if (cursor == null) {
            throw new IllegalArgumentException("null tracks cursor is not allowed");
        }
        if (cursor.moveToFirst()) {
            do {
                int i = cursor.getInt(cursor.getColumnIndex(ExtensionColumns._ID));
                String string = cursor.getString(cursor.getColumnIndex("_data"));
                if (removeListener != null) {
                    if (removeListener.filter(i) && removeTrack(i, string)) {
                        removeListener.onDeleted(i);
                    } else {
                        removeListener.onFailed(i);
                    }
                } else {
                    removeTrack(i, string);
                }
            } while (cursor.moveToNext());
        }
    }

    private boolean removeTrack(long j, String str) {
        if (str.startsWith(AAD_FILE_PATH)) {
            return false;
        }
        DeleteCondition deleteConditionCreateDeleteCondition = BaseConditionFactory.createDeleteCondition(Constant.Volume.DEFAULT, j);
        deleteConditionCreateDeleteCondition.setDeleteOption(DeleteCondition.DeleteOption.DBENTRY_AND_MEDIAFILE);
        try {
            this.mClient.delete(deleteConditionCreateDeleteCondition);
            return true;
        } catch (MediaDatabaseException e) {
            throw new IllegalArgumentException("invalid parameter. " + e.getError());
        }
    }

    private GenieCursor.UnknownInfo getUnknownInfo(int i, String[] strArr, Cursor cursor) {
        String strGroup;
        String strGroup2;
        int length = strArr.length;
        int i2 = 0;
        while (true) {
            if (i2 >= length) {
                strGroup = null;
                strGroup2 = null;
                break;
            }
            Matcher matcher = UNKNOWN_REGEXP.matcher(strArr[i2]);
            if (matcher.find()) {
                strGroup = matcher.group(1);
                strGroup2 = matcher.group(2);
                break;
            }
            i2++;
        }
        if (strGroup == null || strGroup2 == null) {
            return null;
        }
        return new GenieCursor.UnknownInfo(strGroup2, cursor.getColumnIndex(GenieConvertUtil.convToRawColumnName(i, strGroup)));
    }
}
