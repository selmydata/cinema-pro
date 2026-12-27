package com.sonyericsson.album.video.player.controller;

import android.content.Context;
import android.content.SharedPreferences;
import android.net.Uri;
import com.sonyericsson.album.video.common.Constants;
import com.sonyericsson.album.video.metadata.common.StreamMetadata;
import com.sonyericsson.album.video.player.engine.IMediaPlayerEngine;
import com.sonyericsson.album.video.player.engine.TrackSelectionCallback;
import com.sonyericsson.mediaproxy.player.IPlayer;
import com.sonyericsson.mediaproxy.player.SelectedTrack;
import com.sonyericsson.mediaproxy.player.TrackInfo;
import com.sonyericsson.mediaproxy.player.common.TrackSelectionUtil;

/* JADX INFO: loaded from: classes.dex */
class TrackSelectionManager extends SettingManager {
    static final String AUDIO_TRACK_INDEX_PREFS = "audio_index_prefs";
    static final String AUDIO_TRACK_LANG_PREFS = "audio_stream_language_prefs";
    static final String SUBTITLE_TRACK_INDEX_PREFS = "subtitle_index_prefs";
    static final String SUBTITLE_TRACK_LANG_PREFS = "subtitle_stream_language_prefs";
    static final String TRACK_URI_PREFS = "track_uri_prefs";
    private int mAudioTrack;
    private final TrackSelectionCallback mCallback;
    private final Uri mContentUri;
    private final SubtitleTrackChangeListener mListener;
    private final IMediaPlayerEngine mMediaPlayerEngine;
    private int mSubtitleTrack;

    interface SubtitleTrackChangeListener {
        void onSubtitleChange();

        void onSubtitleForceDisplayChange();
    }

    static TrackSelectionManager create(Context context, IMediaPlayerEngine iMediaPlayerEngine, Uri uri, PositionMonitor positionMonitor, SubtitleTrackChangeListener subtitleTrackChangeListener) {
        return new TrackSelectionManager(context, iMediaPlayerEngine, uri, subtitleTrackChangeListener);
    }

    TrackSelectionManager(Context context, IMediaPlayerEngine iMediaPlayerEngine, Uri uri, SubtitleTrackChangeListener subtitleTrackChangeListener) {
        super(context);
        this.mAudioTrack = -1;
        this.mSubtitleTrack = -1;
        this.mCallback = new TrackSelectionCallback() { // from class: com.sonyericsson.album.video.player.controller.TrackSelectionManager.1
            @Override // com.sonyericsson.album.video.player.engine.TrackSelectionCallback
            public void onTrackSelected(SelectedTrack[] selectedTrackArr, TrackInfo[] trackInfoArr) {
                for (SelectedTrack selectedTrack : selectedTrackArr) {
                    int index = selectedTrack.getIndex();
                    if (index != -1 && trackInfoArr != null && trackInfoArr.length > index) {
                        TrackSelectionManager.this.setSelectedTrackIndex(TrackSelectionUtil.getStreamType(trackInfoArr[index].getTrackType()), TrackSelectionManager.getStreamIndex(trackInfoArr, index));
                    }
                }
            }
        };
        if (iMediaPlayerEngine == null) {
            throw new IllegalArgumentException("mediaPlayerEngine cannot be null.");
        }
        if (uri == null) {
            throw new IllegalArgumentException("uri cannot be null.");
        }
        if (subtitleTrackChangeListener == null) {
            throw new IllegalArgumentException("listener cannot be null.");
        }
        this.mMediaPlayerEngine = iMediaPlayerEngine;
        this.mContentUri = uri;
        this.mListener = subtitleTrackChangeListener;
    }

    void prepareMediaPlayerEngine() {
        clear();
        this.mMediaPlayerEngine.prepare(getSavedAudioTrack(), getSavedSubtitleTrack(), this.mCallback);
    }

    void prepareAsyncMediaPlayerEngine() {
        clear();
        this.mMediaPlayerEngine.prepareAsync(getSavedAudioTrack(), getSavedSubtitleTrack(), this.mCallback);
    }

    boolean isSubtitleEnabled() {
        return this.mSubtitleTrack != -1;
    }

    boolean isTrackExist(IPlayer.StreamType streamType) {
        if (streamType == null) {
            throw new IllegalArgumentException("streamType cannot be null.");
        }
        for (TrackInfo trackInfo : getTrackInfo()) {
            if (streamType == TrackSelectionUtil.getStreamType(trackInfo.getTrackType())) {
                return true;
            }
        }
        return false;
    }

    void storeTrack(IPlayer.StreamType streamType, int i) {
        if (streamType == null) {
            throw new IllegalArgumentException("streamType cannot be null.");
        }
        storeTrack(streamType, i, getTrackInfo());
    }

    TrackInfo[] getTrackInfo() {
        return this.mMediaPlayerEngine.getTrackInfo();
    }

    void getSelectedTrack(StreamMetadata.Builder builder) {
        if (builder == null) {
            throw new IllegalArgumentException("builder cannot be null.");
        }
        TrackInfo[] trackInfo = getTrackInfo();
        String[] trackLanguages = getTrackLanguages(trackInfo, IPlayer.StreamType.Audio);
        int selectedTrackIndex = getSelectedTrackIndex(IPlayer.StreamType.Audio);
        builder.setSelectedAudioTrack(trackLanguages, selectedTrackIndex);
        storeTrack(IPlayer.StreamType.Audio, selectedTrackIndex, trackInfo);
        String[] trackLanguages2 = getTrackLanguages(trackInfo, IPlayer.StreamType.Subtitle);
        int selectedTrackIndex2 = getSelectedTrackIndex(IPlayer.StreamType.Subtitle);
        builder.setSelectedSubtitleTrack(trackLanguages2, selectedTrackIndex2);
        storeTrack(IPlayer.StreamType.Subtitle, selectedTrackIndex2, trackInfo);
    }

    /* JADX INFO: renamed from: com.sonyericsson.album.video.player.controller.TrackSelectionManager$2 */
    static /* synthetic */ class C07782 {
        static final /* synthetic */ int[] $SwitchMap$com$sonyericsson$mediaproxy$player$IPlayer$StreamType;

        static {
            int[] iArr = new int[IPlayer.StreamType.values().length];
            $SwitchMap$com$sonyericsson$mediaproxy$player$IPlayer$StreamType = iArr;
            try {
                iArr[IPlayer.StreamType.Subtitle.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$IPlayer$StreamType[IPlayer.StreamType.Audio.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    int getSelectedTrackIndex(IPlayer.StreamType streamType) {
        if (streamType == null) {
            throw new IllegalArgumentException("streamType cannot be null.");
        }
        int i = C07782.$SwitchMap$com$sonyericsson$mediaproxy$player$IPlayer$StreamType[streamType.ordinal()];
        if (i == 1) {
            return this.mSubtitleTrack;
        }
        if (i != 2) {
            return 0;
        }
        return this.mAudioTrack;
    }

    void selectTrack(IPlayer.StreamType streamType, int i) {
        int trackInfoIndex;
        if (streamType == null) {
            throw new IllegalArgumentException("streamType cannot be null.");
        }
        if (streamType == IPlayer.StreamType.Subtitle) {
            this.mListener.onSubtitleChange();
        }
        TrackInfo[] trackInfo = getTrackInfo();
        if (getNumOfTrack(trackInfo, streamType) == 0) {
            return;
        }
        int trackInfoIndex2 = getTrackInfoIndex(trackInfo, streamType, i);
        if (trackInfoIndex2 == -1) {
            if (streamType == IPlayer.StreamType.Subtitle) {
                int trackInfoIndex3 = getTrackInfoIndex(trackInfo, streamType, getSelectedTrackIndex(streamType));
                if (trackInfoIndex3 != -1) {
                    this.mMediaPlayerEngine.deselectTrack(trackInfoIndex3);
                }
                setSelectedTrackIndex(streamType, -1);
                return;
            }
            return;
        }
        if (streamType == IPlayer.StreamType.Subtitle && (trackInfoIndex = getTrackInfoIndex(trackInfo, streamType, getSelectedTrackIndex(streamType))) != -1 && trackInfoIndex2 != trackInfoIndex) {
            this.mMediaPlayerEngine.deselectTrack(trackInfoIndex);
        }
        this.mMediaPlayerEngine.selectTrack(trackInfoIndex2);
        setSelectedTrackIndex(streamType, i);
    }

    static int getNumOfTrack(TrackInfo[] trackInfoArr, IPlayer.StreamType streamType) {
        if (trackInfoArr == null || streamType == null) {
            throw new IllegalArgumentException("parameters cannot be null.");
        }
        int i = 0;
        for (TrackInfo trackInfo : trackInfoArr) {
            if (streamType == TrackSelectionUtil.getStreamType(trackInfo.getTrackType())) {
                i++;
            }
        }
        return i;
    }

    static int getTrackInfoIndex(TrackInfo[] trackInfoArr, IPlayer.StreamType streamType, int i) {
        if (trackInfoArr == null || streamType == null) {
            throw new IllegalArgumentException("parameters cannot be null.");
        }
        if (i == -1) {
            return -1;
        }
        int i2 = 0;
        for (int i3 = 0; i3 < trackInfoArr.length; i3++) {
            if (streamType == TrackSelectionUtil.getStreamType(trackInfoArr[i3].getTrackType())) {
                if (i2 == i) {
                    return i3;
                }
                i2++;
            }
        }
        return -1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int getStreamIndex(TrackInfo[] trackInfoArr, int i) {
        if (i == -1) {
            return -1;
        }
        IPlayer.StreamType streamType = TrackSelectionUtil.getStreamType(trackInfoArr[i].getTrackType());
        int i2 = 0;
        for (int i3 = 0; i3 < i; i3++) {
            if (streamType == TrackSelectionUtil.getStreamType(trackInfoArr[i3].getTrackType())) {
                i2++;
            }
        }
        return i2;
    }

    private static String[] getTrackLanguages(TrackInfo[] trackInfoArr, IPlayer.StreamType streamType) {
        int numOfTrack = getNumOfTrack(trackInfoArr, streamType);
        if (numOfTrack == 0) {
            return Constants.EMPTY_STRING_ARRAY;
        }
        String[] strArr = new String[numOfTrack];
        int i = 0;
        for (TrackInfo trackInfo : trackInfoArr) {
            if (streamType == TrackSelectionUtil.getStreamType(trackInfo.getTrackType())) {
                strArr[i] = trackInfo.getLanguage();
                i++;
            }
        }
        return strArr;
    }

    int[] getTrackTypes(TrackInfo[] trackInfoArr, IPlayer.StreamType streamType) {
        int numOfTrack = getNumOfTrack(trackInfoArr, streamType);
        if (numOfTrack == 0) {
            return Constants.EMPTY_INT_ARRAY;
        }
        int[] iArr = new int[numOfTrack];
        int i = 0;
        for (TrackInfo trackInfo : trackInfoArr) {
            if (streamType == TrackSelectionUtil.getStreamType(trackInfo.getTrackType())) {
                iArr[i] = trackInfo.getTrackType();
                i++;
            }
        }
        return iArr;
    }

    String[] getTrackMimeTypes(TrackInfo[] trackInfoArr, IPlayer.StreamType streamType) {
        int numOfTrack = getNumOfTrack(trackInfoArr, streamType);
        if (numOfTrack == 0) {
            return Constants.EMPTY_STRING_ARRAY;
        }
        String[] strArr = new String[numOfTrack];
        int i = 0;
        for (TrackInfo trackInfo : trackInfoArr) {
            if (streamType == TrackSelectionUtil.getStreamType(trackInfo.getTrackType())) {
                strArr[i] = trackInfo.getMimeType();
                i++;
            }
        }
        return strArr;
    }

    protected void setSelectedTrackIndex(IPlayer.StreamType streamType, int i) {
        int i2 = C07782.$SwitchMap$com$sonyericsson$mediaproxy$player$IPlayer$StreamType[streamType.ordinal()];
        if (i2 == 1) {
            this.mSubtitleTrack = i;
        } else {
            if (i2 != 2) {
                return;
            }
            this.mAudioTrack = i;
        }
    }

    private void storeTrack(IPlayer.StreamType streamType, int i, TrackInfo[] trackInfoArr) {
        int length = trackInfoArr.length;
        int i2 = -1;
        for (int i3 = 0; i3 < length; i3++) {
            TrackInfo trackInfo = trackInfoArr[i3];
            if (streamType == TrackSelectionUtil.getStreamType(trackInfo.getTrackType())) {
                i2++;
                if (i2 == 0 && i == -1) {
                    saveTrack(streamType, -1, "OFF");
                    return;
                } else if (i2 == i) {
                    saveTrack(streamType, i3, trackInfo.getLanguage());
                    return;
                }
            }
        }
    }

    SelectedTrack getSavedAudioTrack() {
        return getSavedTrack(AUDIO_TRACK_INDEX_PREFS, AUDIO_TRACK_LANG_PREFS);
    }

    SelectedTrack getSavedSubtitleTrack() {
        return getSavedTrack(SUBTITLE_TRACK_INDEX_PREFS, SUBTITLE_TRACK_LANG_PREFS);
    }

    private SelectedTrack getSavedTrack(String str, String str2) {
        SharedPreferences sharedPreference = getSharedPreference();
        String string = sharedPreference.getString(TRACK_URI_PREFS, null);
        if (string == null) {
            return new SelectedTrack(sharedPreference.getString(str2, null));
        }
        if (this.mContentUri.getPath().equals(Uri.parse(string).getPath())) {
            return new SelectedTrack(sharedPreference.getInt(str, -1));
        }
        return new SelectedTrack(sharedPreference.getString(str2, null));
    }

    private void saveTrack(IPlayer.StreamType streamType, int i, String str) {
        SharedPreferences.Editor editorEdit = getSharedPreference().edit();
        int i2 = C07782.$SwitchMap$com$sonyericsson$mediaproxy$player$IPlayer$StreamType[streamType.ordinal()];
        if (i2 == 1) {
            editorEdit.putString(TRACK_URI_PREFS, this.mContentUri.getPath());
            editorEdit.putInt(SUBTITLE_TRACK_INDEX_PREFS, i);
            editorEdit.putString(SUBTITLE_TRACK_LANG_PREFS, str);
        } else if (i2 == 2) {
            editorEdit.putString(TRACK_URI_PREFS, this.mContentUri.getPath());
            editorEdit.putInt(AUDIO_TRACK_INDEX_PREFS, i);
            editorEdit.putString(AUDIO_TRACK_LANG_PREFS, str);
        }
        editorEdit.apply();
    }

    void clear() {
        this.mAudioTrack = -1;
        this.mSubtitleTrack = -1;
    }
}
