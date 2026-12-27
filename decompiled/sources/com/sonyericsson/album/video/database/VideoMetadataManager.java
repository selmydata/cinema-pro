package com.sonyericsson.album.video.database;

import android.content.Context;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import com.sonyericsson.album.video.metadata.common.VideoMetadata;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes.dex */
public class VideoMetadataManager implements IVideoMetadataListener {
    protected static final String BOOKMARK_PREFERENCE = "BookmarkPreference";
    protected static final String BOOKMARK_URI = "BookmarkUri";
    protected static final String BOOKMARK_VALUE = "BookmarkValue";
    private Uri mContentUri;
    private final Context mContext;
    private final ExecutorService mExecutor;
    private MediaGetTask mGetTask;
    private final LocalHandler mHandler;
    private final IVideoMetadataListener mListener;
    private final String mMimeType;

    public VideoMetadataManager(Context context, Uri uri, String str, IVideoMetadataListener iVideoMetadataListener) {
        if (context == null || uri == null || iVideoMetadataListener == null) {
            throw new IllegalArgumentException("parameters must not be null");
        }
        this.mContext = context;
        this.mContentUri = uri;
        this.mMimeType = str;
        this.mListener = iVideoMetadataListener;
        this.mHandler = null;
        this.mExecutor = Executors.newSingleThreadExecutor();
    }

    public VideoMetadataManager(Context context, Uri uri, String str, IVideoMetadataListener iVideoMetadataListener, Looper looper) {
        if (context == null || uri == null || iVideoMetadataListener == null || looper == null) {
            throw new IllegalArgumentException("parameters must not be null");
        }
        this.mContext = context;
        this.mContentUri = uri;
        this.mMimeType = str;
        this.mListener = null;
        this.mHandler = new LocalHandler(looper, iVideoMetadataListener);
        this.mExecutor = Executors.newSingleThreadExecutor();
    }

    public void shutdown() {
        this.mExecutor.shutdown();
    }

    public void setContentUri(Uri uri) {
        this.mContentUri = uri;
    }

    public void getMediaDataAsync() {
        MediaGetTask mediaGetTask = this.mGetTask;
        if (mediaGetTask != null && !mediaGetTask.isDone()) {
            this.mGetTask.cancel(true);
        }
        MediaGetTask mediaGetTaskCreateMediaGetTask = createMediaGetTask(this.mContext, this.mContentUri, this);
        this.mGetTask = mediaGetTaskCreateMediaGetTask;
        this.mExecutor.execute(mediaGetTaskCreateMediaGetTask);
    }

    @Override // com.sonyericsson.album.video.database.IVideoMetadataListener
    public void onVideoMetadataCreated(VideoMetadata videoMetadata) {
        LocalHandler localHandler = this.mHandler;
        if (localHandler != null) {
            localHandler.sendVideoMetadataCreated(videoMetadata);
        } else {
            this.mListener.onVideoMetadataCreated(videoMetadata);
        }
    }

    @Override // com.sonyericsson.album.video.database.IVideoMetadataListener
    public void onVideoMetadataSet(boolean z) {
        LocalHandler localHandler = this.mHandler;
        if (localHandler != null) {
            localHandler.sendVideoMetadataSet(z);
        } else {
            this.mListener.onVideoMetadataSet(z);
        }
    }

    private MediaGetTask createMediaGetTask(Context context, Uri uri, IVideoMetadataListener iVideoMetadataListener) {
        return new MediaGetTask(new ExternalDataGetCallable(context, uri), iVideoMetadataListener);
    }

    private static class LocalHandler extends Handler {
        private static final int MSG_VIDEO_METADATA_CREATED = 0;
        private static final int MSG_VIDEO_METADATA_SET = 1;
        private final IVideoMetadataListener mListener;

        private LocalHandler(Looper looper, IVideoMetadataListener iVideoMetadataListener) {
            super(looper);
            this.mListener = iVideoMetadataListener;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void sendVideoMetadataCreated(VideoMetadata videoMetadata) {
            Message messageObtainMessage = obtainMessage();
            messageObtainMessage.what = 0;
            messageObtainMessage.obj = videoMetadata;
            sendMessage(messageObtainMessage);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void sendVideoMetadataSet(boolean z) {
            Message messageObtainMessage = obtainMessage();
            messageObtainMessage.what = 1;
            messageObtainMessage.obj = Boolean.valueOf(z);
            sendMessage(messageObtainMessage);
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            super.handleMessage(message);
            if (message.what == 0) {
                this.mListener.onVideoMetadataCreated((VideoMetadata) message.obj);
            } else if (message.what == 1) {
                this.mListener.onVideoMetadataSet(((Boolean) message.obj).booleanValue());
            }
        }
    }
}
