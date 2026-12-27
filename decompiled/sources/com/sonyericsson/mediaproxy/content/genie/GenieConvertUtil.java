package com.sonyericsson.mediaproxy.content.genie;

import android.content.ContentValues;
import android.content.UriMatcher;
import android.net.Uri;
import com.sonyericsson.album.video.common.Constants;
import com.sonyericsson.album.video.player.controller.MediaPlayerHandler;
import com.sonyericsson.mediaextra.provider.MediaExtraStore;
import com.sonymobile.providers.media.ExtensionColumns;

/* JADX INFO: loaded from: classes.dex */
public class GenieConvertUtil {
    public static final String ALBUM_NAME = "album_name";
    public static final String ARTIST_ALBUM_YOMI = "yomi";
    public static final String ARTIST_NAME = "artist_name";
    private static final String MEDIA_EXTRA_STORE_AUTHORITY = "com.sonyericsson.mediaextra";
    public static final String PREFIX_REPLACE = "replace(";
    public static final String SMFMF_VERSIONS = "smfmf_versions";
    public static final String TITLE_YOMI = "title_yomi";
    public static final int URI_TYPE_ALBUM = 1;
    public static final int URI_TYPE_ALBUMART = 200;
    public static final int URI_TYPE_ALBUM_ID = 8;
    public static final int URI_TYPE_ARTIST = 2;
    public static final int URI_TYPE_ARTISTALBUM = 220;
    public static final int URI_TYPE_ARTISTART = 210;
    public static final int URI_TYPE_ARTIST_ID = 9;
    public static final int URI_TYPE_EXTRA_ALBUM_YOMI = 10002;
    public static final int URI_TYPE_EXTRA_ARTIST_FACE_INFO_ID = 10004;
    public static final int URI_TYPE_EXTRA_ARTIST_YOMI = 10003;
    public static final int URI_TYPE_EXTRA_AUDIO_INFO = 10000;
    public static final int URI_TYPE_EXTRA_AUDIO_INFO_ID = 10001;
    public static final int URI_TYPE_EXTRA_SMFMF_INFO_ID = 10005;
    public static final int URI_TYPE_FOLDER = 7;
    public static final int URI_TYPE_GENRE = 3;
    public static final int URI_TYPE_GENRE_TRACK_MEMBERS = 1006;
    public static final int URI_TYPE_PLAYLIST = 6;
    public static final int URI_TYPE_PLAYLIST_ID = 10;
    public static final int URI_TYPE_PLAYLIST_MEMBERS = 300;
    public static final int URI_TYPE_RECENTLY_ADDED = 5;
    public static final int URI_TYPE_RELEASE_YEAR = 4;
    public static final int URI_TYPE_TRACK = 0;
    public static final int URI_TYPE_TRACK_ID = 100;
    public static final int URI_TYPE_TRACK_ID_GENRES = 1007;
    public static final int URI_TYPE_VIDEO_TRACK = 1000;
    public static final int URI_TYPE_VIDEO_TRACK_INFO = 1100;
    private static final UriMatcher sUriMatcher;

    static {
        UriMatcher uriMatcher = new UriMatcher(-1);
        sUriMatcher = uriMatcher;
        uriMatcher.addURI("media", "*/audio/media", 0);
        uriMatcher.addURI("media", "*/audio/media/#", 100);
        uriMatcher.addURI("media", "*/audio/media/#/genres", 1007);
        uriMatcher.addURI("media", "*/audio/albums", 1);
        uriMatcher.addURI("media", "*/audio/albums/#", 8);
        uriMatcher.addURI("media", "*/audio/artists/#/*", 220);
        uriMatcher.addURI("media", "*/audio/albumart/#", 200);
        uriMatcher.addURI("media", "*/audio/artists", 2);
        uriMatcher.addURI("media", "*/audio/artists/#", 9);
        uriMatcher.addURI("media", "*/audio/genres", 3);
        uriMatcher.addURI("media", "*/audio/genres/#/members", 1006);
        uriMatcher.addURI("media", "*/audio/playlists", 6);
        uriMatcher.addURI("media", "*/audio/playlists/#", 10);
        uriMatcher.addURI("media", "*/audio/playlists/#/members", 300);
        uriMatcher.addURI("media", "*/audio/folder", 7);
        uriMatcher.addURI("media", "*/video/media", 1000);
        uriMatcher.addURI("media", "*/video/media/#", URI_TYPE_VIDEO_TRACK_INFO);
        uriMatcher.addURI("com.sonyericsson.mediaextra", "*/audioinfo", URI_TYPE_EXTRA_AUDIO_INFO);
        uriMatcher.addURI("com.sonyericsson.mediaextra", "*/audioinfo/#", URI_TYPE_EXTRA_AUDIO_INFO_ID);
        uriMatcher.addURI("com.sonyericsson.mediaextra", "*/albumyomi", URI_TYPE_EXTRA_ALBUM_YOMI);
        uriMatcher.addURI("com.sonyericsson.mediaextra", "*/artistyomi", URI_TYPE_EXTRA_ARTIST_YOMI);
        uriMatcher.addURI("com.sonyericsson.mediaextra", "*/smfmfinfo/#", URI_TYPE_EXTRA_SMFMF_INFO_ID);
        uriMatcher.addURI("com.sonyericsson.mediaextra", "*/artistfaceinfo/#", URI_TYPE_EXTRA_ARTIST_FACE_INFO_ID);
        uriMatcher.addURI("media", "*/extended_file", 0);
    }

    private GenieConvertUtil() {
    }

    public static int uriMatch(Uri uri) {
        return sUriMatcher.match(uri);
    }

    /* JADX WARN: Code duplicated, block: B:24:0x003b  */
    /* JADX WARN: Code duplicated, block: B:26:0x0045  */
    public static String convToRawColumnName(int i, String str) {
        if (i != 100) {
            if (i != 220) {
                if (i == 300) {
                    return convToPlaylistMemberRawColumnName(str);
                }
                if (i == 1000 || i == 1100) {
                    return convToVideoMediaRawColumnName(str);
                }
                if (i != 1006) {
                    if (i != 1007) {
                        switch (i) {
                            case 0:
                                break;
                            case 1:
                            case 5:
                                break;
                            case 2:
                                return convToArtistsRawColumnName(str);
                            case 3:
                                break;
                            case 4:
                                return convToReleaseYearRawColumnName(str);
                            case 6:
                                return convToPlaylistRawColumnName(str);
                            default:
                                switch (i) {
                                    case 8:
                                        break;
                                    case 9:
                                        return convToArtistsRawColumnName(str);
                                    case 10:
                                        return convToPlaylistRawColumnName(str);
                                    default:
                                        switch (i) {
                                            case URI_TYPE_EXTRA_AUDIO_INFO /* 10000 */:
                                            case URI_TYPE_EXTRA_AUDIO_INFO_ID /* 10001 */:
                                                break;
                                            case URI_TYPE_EXTRA_ALBUM_YOMI /* 10002 */:
                                                return convToExtraAlbumYomiColumnName(str);
                                            case URI_TYPE_EXTRA_ARTIST_YOMI /* 10003 */:
                                                return convToExtraArtistYomiColumnName(str);
                                            case URI_TYPE_EXTRA_ARTIST_FACE_INFO_ID /* 10004 */:
                                                return convToExtraArtistFaceInfoColumnName(str);
                                            case URI_TYPE_EXTRA_SMFMF_INFO_ID /* 10005 */:
                                                return convToExtraSmfmfInfoColumnName(str);
                                            default:
                                                return null;
                                        }
                                        break;
                                }
                                break;
                        }
                    }
                    return convToGenreRawColumnName(str);
                }
            }
            return convToAlbumsRawColumnName(str);
        }
        return convToMediaRawColumnName(str);
    }

    public static String convToMediaRawColumnName(String str) {
        if (ExtensionColumns._ID.equals(str)) {
            return ExtensionColumns._ID;
        }
        if (ExtensionColumns.MIME_TYPE.equals(str)) {
            return ExtensionColumns.MIME_TYPE;
        }
        if (MediaExtraStore.AlbumYomiColumns.ALBUM_ID.equals(str)) {
            return MediaExtraStore.AlbumYomiColumns.ALBUM_ID;
        }
        String str2 = Constants.Intent.KEY_TITLE_OLD;
        if (!Constants.Intent.KEY_TITLE_OLD.equals(str)) {
            str2 = "artist";
            if (!"artist".equals(str)) {
                str2 = "artist_id";
                if (!"artist_id".equals(str)) {
                    String str3 = "album";
                    if (!"album".equals(str)) {
                        str3 = "year";
                        if (!"year".equals(str)) {
                            str3 = MediaPlayerHandler.BUNDLE_DURATION;
                            if (!MediaPlayerHandler.BUNDLE_DURATION.equals(str)) {
                                if ("_data".equals(str)) {
                                    return "filepath";
                                }
                                str3 = "track";
                                if (!"track".equals(str)) {
                                    str3 = ExtensionColumns.DATE_ADDED;
                                    if (!ExtensionColumns.DATE_ADDED.equals(str)) {
                                        str3 = "date_modified";
                                        if (!"date_modified".equals(str)) {
                                            if (TITLE_YOMI.equals(str)) {
                                                return "title_sortstr";
                                            }
                                            if (MediaExtraStore.AlbumYomiColumns.ALBUM_ID.equals(str)) {
                                                return "album_sortstr";
                                            }
                                            if ("artist_id".equals(str)) {
                                                return "artist_sortstr";
                                            }
                                            if (MediaExtraStore.SmfmfInfoColumns.VERSION.equals(str)) {
                                                return SMFMF_VERSIONS;
                                            }
                                            if (MediaExtraStore.AudioInfoColumns.CLEANUP_FLAG.equals(str)) {
                                                return MediaExtraStore.AudioInfoColumns.CLEANUP_FLAG;
                                            }
                                            if (MediaExtraStore.AudioInfoColumns.PUBLIC_ID.equals(str)) {
                                                return "cleanup_publicid";
                                            }
                                            if (MediaExtraStore.AudioInfoColumns.FINGERPRINT.equals(str)) {
                                                return MediaExtraStore.AudioInfoColumns.FINGERPRINT;
                                            }
                                            if (MediaExtraStore.ArtistFaceInfoColumns.POSITION_X.equals(str)) {
                                                return "artist_facex";
                                            }
                                            if (MediaExtraStore.ArtistFaceInfoColumns.POSITION_Y.equals(str)) {
                                                return "artist_facey";
                                            }
                                            if ("height".equals(str)) {
                                                return "artist_faceh";
                                            }
                                            if ("width".equals(str)) {
                                                return "artist_facew";
                                            }
                                            if ("audio_id".equals(str)) {
                                                return "reference_id";
                                            }
                                            return null;
                                        }
                                    }
                                }
                            }
                        }
                    }
                    return str3;
                }
            }
        }
        return str2;
    }

    private static String convToAlbumsRawColumnName(String str) {
        if (ExtensionColumns._ID.equals(str)) {
            return ExtensionColumns._ID;
        }
        if (ExtensionColumns._ID.equals(str)) {
            return MediaExtraStore.AlbumYomiColumns.ALBUM_ID;
        }
        if ("album".equals(str)) {
            return "album";
        }
        if ("artist".equals(str)) {
            return "album_rep_media_artist";
        }
        if ("numsongs".equals(str) || "numsongs_by_artist".equals(str)) {
            return "number_of_medias";
        }
        if ("album_art".equals(str)) {
            return "album_rep_media_coverart";
        }
        if (ALBUM_NAME.equals(str)) {
            return "album";
        }
        if (str != null && str.startsWith("replace(album")) {
            return "album";
        }
        if (ARTIST_ALBUM_YOMI.equals(str)) {
            return "album_sortstr";
        }
        return null;
    }

    private static String convToArtistsRawColumnName(String str) {
        if (ExtensionColumns._ID.equals(str)) {
            return ExtensionColumns._ID;
        }
        if ("artist".equals(str)) {
            return "artist";
        }
        String str2 = "_count";
        if (!"_count".equals(str)) {
            str2 = "number_of_albums";
            if (!"number_of_albums".equals(str)) {
                if ("number_of_tracks".equals(str)) {
                    return "number_of_medias";
                }
                if (ARTIST_NAME.equals(str)) {
                    return "artist";
                }
                if (str != null && str.startsWith("replace(artist")) {
                    return "artist";
                }
                if (ARTIST_ALBUM_YOMI.equals(str)) {
                    return "artist_sortstr";
                }
                return null;
            }
        }
        return str2;
    }

    private static String convToGenreRawColumnName(String str) {
        if ("name".equals(str)) {
            return "genre";
        }
        if (ExtensionColumns._ID.equals(str)) {
            return "genre_id";
        }
        return null;
    }

    private static String convToReleaseYearRawColumnName(String str) {
        if (ExtensionColumns._ID.equals(str)) {
            return ExtensionColumns._ID;
        }
        return null;
    }

    private static String convToPlaylistRawColumnName(String str) {
        if (ExtensionColumns._ID.equals(str) || ExtensionColumns._ID.equals(str)) {
            return ExtensionColumns._ID;
        }
        if ("name".equals(str)) {
            return Constants.Intent.KEY_TITLE_OLD;
        }
        return null;
    }

    private static String convToPlaylistMemberRawColumnName(String str) {
        if ("audio_id".equals(str)) {
            return "reference_id";
        }
        String str2 = ExtensionColumns._ID;
        if (!ExtensionColumns._ID.equals(str)) {
            if ("_data".equals(str)) {
                return "filepath";
            }
            str2 = Constants.Intent.KEY_TITLE_OLD;
            if (!Constants.Intent.KEY_TITLE_OLD.equals(str)) {
                str2 = "artist_id";
                if (!"artist_id".equals(str)) {
                    str2 = "artist";
                    if (!"artist".equals(str)) {
                        str2 = MediaExtraStore.AlbumYomiColumns.ALBUM_ID;
                        if (!MediaExtraStore.AlbumYomiColumns.ALBUM_ID.equals(str)) {
                            str2 = "album";
                            if (!"album".equals(str)) {
                                str2 = MediaPlayerHandler.BUNDLE_DURATION;
                                if (!MediaPlayerHandler.BUNDLE_DURATION.equals(str)) {
                                    if ("play_order".equals(str)) {
                                        return "child_index";
                                    }
                                    return null;
                                }
                            }
                        }
                    }
                }
            }
        }
        return str2;
    }

    private static String convToVideoMediaRawColumnName(String str) {
        if (ExtensionColumns._ID.equals(str)) {
            return ExtensionColumns._ID;
        }
        if ("_data".equals(str)) {
            return "filepath";
        }
        if (ExtensionColumns.SIZE.equals(str)) {
            return "size";
        }
        if (Constants.Intent.KEY_TITLE_OLD.equals(str) || ExtensionColumns.DISPLAY_NAME.equals(str)) {
            return Constants.Intent.KEY_TITLE_OLD;
        }
        if ("date_modified".equals(str)) {
            return "date_modified";
        }
        if (ExtensionColumns.MIME_TYPE.equals(str)) {
            return ExtensionColumns.MIME_TYPE;
        }
        if ("bookmark".equals(str)) {
            return "broadcasting_station";
        }
        if (MediaPlayerHandler.BUNDLE_DURATION.equals(str)) {
            return MediaPlayerHandler.BUNDLE_DURATION;
        }
        if ("audio_id".equals(str)) {
            return "reference_id";
        }
        return null;
    }

    public static String convToExtraAlbumYomiColumnName(String str) {
        if (MediaExtraStore.AlbumYomiColumns.ALBUM_YOMI.equals(str)) {
            return "album_sortstr";
        }
        if (MediaExtraStore.AlbumYomiColumns.ALBUM_ID.equals(str)) {
            return ExtensionColumns._ID;
        }
        return null;
    }

    public static String convToExtraArtistYomiColumnName(String str) {
        if (MediaExtraStore.ArtistYomiColumns.ARTIST_YOMI.equals(str)) {
            return "artist_sortstr";
        }
        if ("artist_id".equals(str)) {
            return ExtensionColumns._ID;
        }
        return null;
    }

    public static String convToExtraArtistFaceInfoColumnName(String str) {
        if (MediaExtraStore.ArtistFaceInfoColumns.POSITION_X.equals(str)) {
            return "artist_facex";
        }
        if (MediaExtraStore.ArtistFaceInfoColumns.POSITION_Y.equals(str)) {
            return "artist_facey";
        }
        if ("height".equals(str)) {
            return "artist_faceh";
        }
        if ("width".equals(str)) {
            return "artist_facew";
        }
        return null;
    }

    public static String convToExtraSmfmfInfoColumnName(String str) {
        if (MediaExtraStore.SmfmfInfoColumns.VERSION.equals(str)) {
            return SMFMF_VERSIONS;
        }
        return null;
    }

    public static ContentValues convToRawContentValuesMedia(ContentValues contentValues) {
        ContentValues contentValues2 = new ContentValues();
        for (String str : contentValues.keySet()) {
            String strConvToMediaRawColumnName = convToMediaRawColumnName(str);
            if (!strConvToMediaRawColumnName.equals("filepath")) {
                if (strConvToMediaRawColumnName.equals("year") || strConvToMediaRawColumnName.equals("track") || strConvToMediaRawColumnName.equals(MediaExtraStore.AudioInfoColumns.CLEANUP_FLAG)) {
                    contentValues2.put(strConvToMediaRawColumnName, Integer.valueOf(contentValues.getAsInteger(strConvToMediaRawColumnName).intValue()));
                } else if (strConvToMediaRawColumnName.equals("artist_id") || strConvToMediaRawColumnName.equals(MediaExtraStore.AlbumYomiColumns.ALBUM_ID) || strConvToMediaRawColumnName.equals("play_count")) {
                    contentValues2.put(strConvToMediaRawColumnName, Long.valueOf(contentValues.getAsLong(strConvToMediaRawColumnName).longValue()));
                } else {
                    contentValues2.put(strConvToMediaRawColumnName, contentValues.getAsString(str));
                }
            }
        }
        return contentValues2;
    }

    public static ContentValues convToRawContentValuesPlaylist(ContentValues contentValues) {
        ContentValues contentValues2 = new ContentValues();
        for (String str : contentValues.keySet()) {
            String strConvToPlaylistRawColumnName = convToPlaylistRawColumnName(str);
            if (ExtensionColumns._ID.equals(strConvToPlaylistRawColumnName) || ExtensionColumns._ID.equals(strConvToPlaylistRawColumnName)) {
                contentValues2.put(strConvToPlaylistRawColumnName, Integer.valueOf(contentValues.getAsInteger(strConvToPlaylistRawColumnName).intValue()));
            } else if (Constants.Intent.KEY_TITLE_OLD.equals(strConvToPlaylistRawColumnName)) {
                contentValues2.put(strConvToPlaylistRawColumnName, contentValues.getAsString(str));
            }
        }
        return contentValues2;
    }

    public static ContentValues convToRawContentValuesPlaylistMember(ContentValues contentValues) {
        ContentValues contentValues2 = new ContentValues();
        for (String str : contentValues.keySet()) {
            String strConvToPlaylistMemberRawColumnName = convToPlaylistMemberRawColumnName(str);
            if (!"filepath".equals(strConvToPlaylistMemberRawColumnName) && "child_index".equals(strConvToPlaylistMemberRawColumnName)) {
                contentValues2.put(strConvToPlaylistMemberRawColumnName, Long.valueOf(contentValues.getAsLong(str).longValue()));
            }
        }
        return contentValues2;
    }
}
