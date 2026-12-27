package com.sonymobile.cinemapro.recorder.defaultrecorder;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.location.Location;
import android.media.MediaRecorder;
import android.net.Uri;
import android.os.Environment;
import android.os.ParcelFileDescriptor;
import android.provider.MediaStore;
import android.view.Surface;
import com.sonyericsson.cameracommon.storage.RequestFactory;
import com.sonymobile.android.media.MediaRecorderWrapper;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.PerfLog;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.cinemapro.recorder.AudioDeviceManager;
import com.sonymobile.cinemapro.recorder.RecorderInterface;
import com.sonymobile.cinemapro.recorder.RecorderParameters;
import com.sonymobile.providers.media.ExtensionColumns;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class DefaultRecorder implements RecorderInterface {
    private static final int DELAY_AUDIO_DURATION_IN_MILLIS = 0;
    private static final int MUTE_START_RECORD_SOUND_DURATION_IN_MILLIS = 0;
    private static final String TAG = "DefaultRecorder";
    private static final boolean TRACE = false;
    private RecorderInterface.RecordTrackListener mAudioTrackListener;
    private final Context mContext;
    private boolean mIsErrorOnStart;
    private boolean mIsMediaItemPending;
    private boolean mIsMicrophoneEnabled;
    private boolean mIsStarted;
    private long mLastProgressMillis;
    private RecorderInterface.OnErrorListener mOnErrorListener;
    private RecorderInterface.OnMaxReachedListener mOnMaxReachedListener;
    private String mOutputRelativePath;
    private final MediaRecorderWrapper mRecorder;
    private Surface mRecordingSurface;
    private StorageType mStorageType;
    private final int mVideoSource;
    private RecorderInterface.RecordTrackListener mVideoTrackListener;
    private ParcelFileDescriptor mDescriptor = null;
    private Uri mMediaUri = null;

    private static void trace(String str) {
        CamLog.m77d(str);
    }

    public DefaultRecorder(Context context, int i, boolean z, boolean z2) {
        this.mContext = context;
        this.mVideoSource = i;
        MediaRecorderWrapper mediaRecorderWrapper = new MediaRecorderWrapper(z);
        this.mRecorder = mediaRecorderWrapper;
        mediaRecorderWrapper.useIntelligentActive(z2);
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderInterface
    public void setInputSurface(Surface surface) {
        this.mRecordingSurface = surface;
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderInterface
    public void setListener(RecorderInterface.RecordTrackListener recordTrackListener, RecorderInterface.RecordTrackListener recordTrackListener2, RecorderInterface.OnErrorListener onErrorListener, RecorderInterface.OnMaxReachedListener onMaxReachedListener) {
        this.mAudioTrackListener = recordTrackListener;
        this.mVideoTrackListener = recordTrackListener2;
        this.mOnErrorListener = onErrorListener;
        this.mOnMaxReachedListener = onMaxReachedListener;
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderInterface
    public Surface getSurface() {
        if (this.mVideoSource != 2) {
            throw new UnsupportedOperationException("This method is not supported with Surface source");
        }
        return this.mRecorder.getSurface();
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderInterface
    public boolean prepare(RecorderParameters recorderParameters) {
        this.mRecorder.setOnErrorListener(new OnErrorListener(this.mOnErrorListener));
        this.mRecorder.setOnInfoListener(new OnInfoListener(this.mAudioTrackListener, this.mVideoTrackListener, this.mOnMaxReachedListener));
        this.mIsStarted = false;
        if (!setupParameters(recorderParameters)) {
            release();
            return false;
        }
        if (!prepareReceiveRecordingInfo()) {
            return false;
        }
        this.mRecorder.setInputSurface(this.mRecordingSurface);
        try {
            this.mRecorder.prepare();
            this.mOutputRelativePath = recorderParameters.videoSavingRequest().getRelativeFilePath();
            this.mStorageType = recorderParameters.videoSavingRequest().getStorageType();
            this.mLastProgressMillis = 0L;
            return true;
        } catch (IOException | IllegalStateException unused) {
            release();
            return false;
        }
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderInterface
    public void start() {
        try {
            this.mRecorder.start();
            this.mIsStarted = true;
        } catch (IllegalStateException unused) {
            this.mIsErrorOnStart = true;
        }
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderInterface
    public void stopAudioRecording() {
        this.mRecorder.stopAudioRecording();
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderInterface
    public void stop() {
        this.mRecorder.stop();
        closeFileDescriptor();
        releasePending();
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderInterface
    public void stopOnCameraError() {
        trace("stopOnCameraError() E");
        this.mRecorder.stopOnError();
        closeFileDescriptor();
        releasePending();
        trace("stopOnCameraError() X");
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderInterface
    public boolean isAsyncStopSupported() {
        return this.mRecorder.isAsyncStopSupported();
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderInterface
    public void stopAsync() {
        this.mRecorder.stopAsync();
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderInterface
    public void waitUntilStopCompleted() {
        this.mRecorder.waitUntilStopCompleted();
        closeFileDescriptor();
        releasePending();
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderInterface
    public void reset() {
        this.mRecorder.reset();
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderInterface
    public void release() {
        this.mRecorder.reset();
        this.mRecorder.release();
        releasePending();
        if (this.mIsErrorOnStart) {
            MediaUtils.deleteVideoFile(this.mContext, this.mStorageType, this.mOutputRelativePath);
            this.mIsErrorOnStart = false;
        } else {
            if (this.mIsStarted) {
                return;
            }
            MediaUtils.deleteVideoFile(this.mContext, this.mStorageType, this.mOutputRelativePath);
        }
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderInterface
    public void resume() {
        this.mRecorder.resume();
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderInterface
    public void pause() {
        this.mRecorder.pause();
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderInterface
    public boolean isErrorOnStart() {
        return this.mIsErrorOnStart;
    }

    private boolean prepareReceiveRecordingInfo() {
        try {
            this.mRecorder.requestProgressInfo(50);
            return true;
        } catch (UnsupportedOperationException unused) {
            return false;
        }
    }

    private boolean setupParameters(RecorderParameters recorderParameters) {
        if (recorderParameters.isMicrophoneEnabled()) {
            this.mRecorder.setAudioSource(AudioDeviceManager.getInstance().getAudioSource());
            this.mRecorder.setPreferredDevice(AudioDeviceManager.getInstance().getAudioDeviceInfo());
            this.mRecorder.setVideoSource(this.mVideoSource);
            this.mRecorder.setOutputFormat(recorderParameters.profile().getFileFormat());
            this.mRecorder.setAudioEncodingBitRate(recorderParameters.profile().getAudioBitRate());
            this.mRecorder.setAudioSamplingRate(recorderParameters.profile().getAudioSampleRate());
            this.mRecorder.setAudioChannels(recorderParameters.profile().getAudioChannels());
            this.mRecorder.setAudioEncoder(recorderParameters.profile().getAudioCodec());
            this.mIsMicrophoneEnabled = true;
        } else {
            this.mRecorder.setVideoSource(this.mVideoSource);
            this.mRecorder.setOutputFormat(recorderParameters.profile().getFileFormat());
            this.mIsMicrophoneEnabled = false;
        }
        this.mRecorder.setVideoFrameRate(recorderParameters.profile().getVideoFrameRate());
        if (recorderParameters.profile().getVideoFrameRate() != recorderParameters.profile().getVideoCaptureRate()) {
            this.mRecorder.setCaptureRate(recorderParameters.profile().getVideoCaptureRate());
        }
        this.mRecorder.setVideoSize(recorderParameters.profile().getVideoFrameWidth(), recorderParameters.profile().getVideoFrameHeight());
        this.mRecorder.setVideoEncodingBitRate(recorderParameters.profile().getVideoBitRate());
        this.mRecorder.setVideoBitRateMode(recorderParameters.profile().getVideoBitRateMode());
        this.mRecorder.setVideoEncoder(recorderParameters.profile().getVideoCodec());
        this.mRecorder.setVideoColorAspects(recorderParameters.dataSpace().standard, recorderParameters.dataSpace().transfer, recorderParameters.dataSpace().range);
        this.mRecorder.setVideoEncodingProfileLevel(recorderParameters.profile().getVideoEncodingProfile(), recorderParameters.profile().getVideoEncodingProfileLevel());
        if (recorderParameters.hasMaxDuration()) {
            try {
                this.mRecorder.setMaxDuration(recorderParameters.maxDuration());
            } catch (RuntimeException unused) {
            }
        }
        if (recorderParameters.hasMaxFileSize()) {
            try {
                this.mRecorder.setMaxFileSize(recorderParameters.maxFileSize());
            } catch (RuntimeException unused2) {
            }
        }
        if (recorderParameters.hasLocation()) {
            this.mRecorder.setLocation((float) recorderParameters.location().getLatitude(), (float) recorderParameters.location().getLongitude());
        }
        if (recorderParameters.hasOrientationHint()) {
            this.mRecorder.setOrientationHint(recorderParameters.orientationHint());
        }
        setupOutput(recorderParameters.videoSavingRequest());
        adjustAudioSettings();
        return true;
    }

    private boolean setupOutput(RequestFactory.VideoSavingRequestBuilder videoSavingRequestBuilder) {
        ContentResolver contentResolver = this.mContext.getContentResolver();
        try {
            Uri uriInsertVideoMedia = insertVideoMedia(contentResolver, videoSavingRequestBuilder);
            this.mMediaUri = uriInsertVideoMedia;
            if (uriInsertVideoMedia != null) {
                this.mIsMediaItemPending = true;
            }
            ParcelFileDescriptor parcelFileDescriptorOpenFileDescriptor = contentResolver.openFileDescriptor(uriInsertVideoMedia, "rw", null);
            this.mDescriptor = parcelFileDescriptorOpenFileDescriptor;
            if (parcelFileDescriptorOpenFileDescriptor == null) {
                CamLog.m79e("openFileDescriptor fd is null.");
                return false;
            }
            this.mRecorder.setOutputFile(parcelFileDescriptorOpenFileDescriptor.getFileDescriptor());
            return true;
        } catch (FileNotFoundException e) {
            CamLog.m78e("openFileDescriptor failed.", e);
            return false;
        }
    }

    private Uri insertVideoMedia(ContentResolver contentResolver, RequestFactory.VideoSavingRequestBuilder videoSavingRequestBuilder) {
        String volume = StorageUtil.getVolume(videoSavingRequestBuilder.getStorageType(), this.mContext);
        if (volume == null) {
            return null;
        }
        String relativeFilePath = videoSavingRequestBuilder.getRelativeFilePath();
        ContentValues contentValues = new ContentValues();
        String strSubstring = relativeFilePath.substring(relativeFilePath.indexOf(Environment.DIRECTORY_DCIM), relativeFilePath.lastIndexOf(File.separator) + 1);
        contentValues.put(ExtensionColumns.DISPLAY_NAME, relativeFilePath.substring(relativeFilePath.lastIndexOf(File.separator) + 1));
        contentValues.put(ExtensionColumns.MIME_TYPE, videoSavingRequestBuilder.getMimeType());
        contentValues.put(ExtensionColumns.RELATIVE_PATH, strSubstring);
        contentValues.put("is_pending", (Integer) 1);
        return contentResolver.insert(MediaStore.Video.Media.getContentUri(volume), contentValues);
    }

    private void releasePending() {
        if (this.mIsMediaItemPending) {
            MediaUtils.releasePending(this.mContext, this.mMediaUri);
            this.mIsMediaItemPending = false;
        }
    }

    private void closeFileDescriptor() {
        ParcelFileDescriptor parcelFileDescriptor = this.mDescriptor;
        if (parcelFileDescriptor != null) {
            try {
                parcelFileDescriptor.close();
            } catch (IOException e) {
                CamLog.m85w(e.getMessage());
            }
        }
    }

    private void adjustAudioSettings() {
        this.mRecorder.adjustAudioStartVolume(0);
        this.mRecorder.adjustAudioTimestamp(0L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String getNameForErrorCode(int i) {
        if (i == 1) {
            return "MEDIA_RECORDER_ERROR_UNKNOWN";
        }
        if (i == 100) {
            return "MEDIA_ERROR_SERVER_DIED";
        }
        return "unknown:" + i;
    }

    private class OnErrorListener implements MediaRecorder.OnErrorListener {
        private final RecorderInterface.OnErrorListener mListener;

        private OnErrorListener(RecorderInterface.OnErrorListener onErrorListener) {
            this.mListener = onErrorListener;
        }

        private void onError(com.sonymobile.android.media.MediaRecorder mediaRecorder, int i, int i2) {
            CamLog.m79e("onError() E what:" + DefaultRecorder.getNameForErrorCode(i) + " extra:" + i2);
            this.mListener.onError();
            if (i2 == 1000000) {
                DefaultRecorder.this.mIsErrorOnStart = true;
            }
            CamLog.m79e("onError() X");
        }

        @Override // android.media.MediaRecorder.OnErrorListener
        public void onError(MediaRecorder mediaRecorder, int i, int i2) {
            onError((com.sonymobile.android.media.MediaRecorder) null, i, i2);
        }
    }

    private class OnInfoListener implements MediaRecorder.OnInfoListener {
        private static final int MEDIA_RECORDER_INFO_KIND_MASK = 15;
        private static final int MEDIA_RECORDER_INFO_KIND_SHIFT = 28;
        private static final int MEDIA_RECORDER_INFO_KIND_VIDEO = 1;
        private static final int MEDIA_RECORDER_INFO_KIND_VIDEO_AUDIO = 2;
        private static final int MEDIA_RECORDER_INFO_MASK = 268435455;
        private final RecorderInterface.RecordTrackListener mAudioTrackListener;
        private boolean mIsAudioTrackStarted;
        private boolean mIsVideoTrackStarted;
        private final RecorderInterface.OnMaxReachedListener mOnMaxReachedListener;
        private final RecorderInterface.RecordTrackListener mVideoTrackListener;

        private OnInfoListener(RecorderInterface.RecordTrackListener recordTrackListener, RecorderInterface.RecordTrackListener recordTrackListener2, RecorderInterface.OnMaxReachedListener onMaxReachedListener) {
            this.mAudioTrackListener = recordTrackListener;
            this.mVideoTrackListener = recordTrackListener2;
            this.mOnMaxReachedListener = onMaxReachedListener;
            this.mIsAudioTrackStarted = false;
            this.mIsVideoTrackStarted = false;
        }

        private void onInfo(com.sonymobile.android.media.MediaRecorder mediaRecorder, int i, int i2) {
            int i3 = 268435455 & i;
            int i4 = (i >> 28) & 15;
            if (i3 == 800) {
                this.mOnMaxReachedListener.onMaxDurationReached();
                return;
            }
            if (i3 == 801) {
                this.mOnMaxReachedListener.onMaxFileSizeReached();
                return;
            }
            if (i3 == 1000) {
                onCompleted(i4);
            } else if (i3 == 1001) {
                onProgress(i2, i4);
            } else {
                if (i3 != 1010) {
                    return;
                }
                PerfLog.ON_RECORDING_STARTED.transit();
            }
        }

        @Override // android.media.MediaRecorder.OnInfoListener
        public void onInfo(MediaRecorder mediaRecorder, int i, int i2) {
            onInfo((com.sonymobile.android.media.MediaRecorder) null, i, i2);
        }

        private void onCompleted(int i) {
            if (DefaultRecorder.this.mIsMicrophoneEnabled && i == 2) {
                this.mAudioTrackListener.onCompleted();
            } else {
                if (DefaultRecorder.this.mIsMicrophoneEnabled || i != 1) {
                    return;
                }
                this.mVideoTrackListener.onCompleted();
            }
        }

        private void onProgress(int i, int i2) {
            if (!DefaultRecorder.this.mIsMicrophoneEnabled) {
                if (i2 == 1) {
                    if (!this.mIsVideoTrackStarted) {
                        this.mVideoTrackListener.onStarted();
                        this.mIsVideoTrackStarted = true;
                    }
                    DefaultRecorder.this.mLastProgressMillis += (long) i;
                    this.mVideoTrackListener.onProgress(DefaultRecorder.this.mLastProgressMillis);
                    return;
                }
                return;
            }
            if (i2 == 2) {
                if (!this.mIsAudioTrackStarted) {
                    this.mAudioTrackListener.onStarted();
                    this.mIsAudioTrackStarted = true;
                }
                DefaultRecorder.this.mLastProgressMillis += (long) i;
                this.mAudioTrackListener.onProgress(DefaultRecorder.this.mLastProgressMillis);
                return;
            }
            if (i2 != 1 || this.mIsVideoTrackStarted) {
                return;
            }
            this.mVideoTrackListener.onStarted();
            this.mIsVideoTrackStarted = true;
        }
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderInterface
    public void setLocation(Location location) {
        throw new UnsupportedOperationException("setLocation() is not supported.");
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderInterface
    public void setMaxDurationMillis(long j) {
        throw new UnsupportedOperationException("setMaxDurationMillis() is not supported.");
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderInterface
    public void setMaxFileSizeBytes(long j) {
        throw new UnsupportedOperationException("setMaxFileSizeBytes() is not supported.");
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderInterface
    public void setOrientationHint(int i) {
        throw new UnsupportedOperationException("setOrientationHint() is not supported.");
    }
}
