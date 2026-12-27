package com.sonymobile.android.media;

import android.hardware.Camera;
import android.media.AudioDeviceInfo;
import android.media.CamcorderProfile;
import android.view.Surface;
import java.io.FileDescriptor;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class MediaRecorderWrapper {
    private static final boolean DBG = false;
    private static final String TAG = "MediaRecorderWrapper";
    private MediaRecorder mNewRecorder;
    private android.media.MediaRecorder mOldRecorder;
    private final boolean mUseNew;

    public void setDebugMode(boolean z) {
    }

    public MediaRecorderWrapper() {
        this(false);
    }

    public MediaRecorderWrapper(boolean z) {
        this.mUseNew = z;
        if (z) {
            this.mNewRecorder = new MediaRecorder();
        } else {
            this.mOldRecorder = new android.media.MediaRecorder();
        }
    }

    public void stopAudioRecording() {
        if (this.mUseNew) {
            this.mNewRecorder.stopAudioRecording();
        }
    }

    public void setCamera(Camera camera) throws UnsupportedOperationException {
        if (this.mUseNew) {
            throw new UnsupportedOperationException("unsupported");
        }
        this.mOldRecorder.setCamera(camera);
    }

    public Surface getSurface() {
        if (this.mUseNew) {
            return this.mNewRecorder.getSurface();
        }
        return this.mOldRecorder.getSurface();
    }

    public void setInputSurface(Surface surface) {
        if (this.mUseNew) {
            this.mNewRecorder.setInputSurface(surface);
        } else {
            this.mOldRecorder.setInputSurface(surface);
        }
    }

    public void setPreviewDisplay(Surface surface) throws UnsupportedOperationException {
        if (this.mUseNew) {
            throw new UnsupportedOperationException("setPreviewDisplay unsupported");
        }
        this.mOldRecorder.setPreviewDisplay(surface);
    }

    public void setAudioSource(int i) {
        if (this.mUseNew) {
            this.mNewRecorder.setAudioSource(i);
        } else {
            this.mOldRecorder.setAudioSource(i);
        }
    }

    public void setPreferredDevice(AudioDeviceInfo audioDeviceInfo) {
        if (this.mUseNew) {
            this.mNewRecorder.setPreferredDevice(audioDeviceInfo);
        } else {
            this.mOldRecorder.setPreferredDevice(audioDeviceInfo);
        }
    }

    public static final int getAudioSourceMax() {
        return android.media.MediaRecorder.getAudioSourceMax();
    }

    public void setVideoSource(int i) {
        if (this.mUseNew) {
            this.mNewRecorder.setVideoSource(i);
        } else {
            this.mOldRecorder.setVideoSource(i);
        }
    }

    public void setProfile(CamcorderProfile camcorderProfile) {
        if (this.mUseNew) {
            this.mNewRecorder.setProfile(camcorderProfile);
        } else {
            this.mOldRecorder.setProfile(camcorderProfile);
        }
    }

    public void setCaptureRate(double d) {
        if (this.mUseNew) {
            this.mNewRecorder.setCaptureRate(d);
        } else {
            this.mOldRecorder.setCaptureRate(d);
        }
    }

    public void setOrientationHint(int i) {
        if (this.mUseNew) {
            this.mNewRecorder.setOrientationHint(i);
        } else {
            this.mOldRecorder.setOrientationHint(i);
        }
    }

    public void setLocation(float f, float f2) {
        if (this.mUseNew) {
            this.mNewRecorder.setLocation(f, f2);
        } else {
            this.mOldRecorder.setLocation(f, f2);
        }
    }

    public void setOutputFormat(int i) {
        if (this.mUseNew) {
            this.mNewRecorder.setOutputFormat(i);
        } else {
            this.mOldRecorder.setOutputFormat(i);
        }
    }

    public void setVideoSize(int i, int i2) {
        if (this.mUseNew) {
            this.mNewRecorder.setVideoSize(i, i2);
        } else {
            this.mOldRecorder.setVideoSize(i, i2);
        }
    }

    public void setVideoFrameRate(int i) {
        if (this.mUseNew) {
            this.mNewRecorder.setVideoFrameRate(i);
        } else {
            this.mOldRecorder.setVideoFrameRate(i);
        }
    }

    public void setVideoEncodingProfileLevel(int i, int i2) {
        if (this.mUseNew) {
            this.mNewRecorder.setVideoEncodingProfileLevel(i, i2);
        } else {
            this.mOldRecorder.setVideoEncodingProfileLevel(i, i2);
        }
    }

    public void setVideoBitRateMode(int i) throws UnsupportedOperationException {
        if (this.mUseNew) {
            this.mNewRecorder.setVideoBitRateMode(i);
        }
    }

    public void setVideoColorAspects(int i, int i2, int i3) throws UnsupportedOperationException {
        if (this.mUseNew) {
            this.mNewRecorder.setVideoColorAspects(i, i2, i3);
        }
    }

    public void setMaxDuration(int i) {
        if (this.mUseNew) {
            this.mNewRecorder.setMaxDuration(i);
        } else {
            this.mOldRecorder.setMaxDuration(i);
        }
    }

    public void setMaxFileSize(long j) {
        if (this.mUseNew) {
            this.mNewRecorder.setMaxFileSize(j);
        } else {
            this.mOldRecorder.setMaxFileSize(j);
        }
    }

    public void setAudioEncoder(int i) {
        if (this.mUseNew) {
            this.mNewRecorder.setAudioEncoder(i);
        } else {
            this.mOldRecorder.setAudioEncoder(i);
        }
    }

    public void setVideoEncoder(int i) {
        if (this.mUseNew) {
            this.mNewRecorder.setVideoEncoder(i);
        } else {
            this.mOldRecorder.setVideoEncoder(i);
        }
    }

    public void setAudioSamplingRate(int i) {
        if (this.mUseNew) {
            this.mNewRecorder.setAudioSamplingRate(i);
        } else {
            this.mOldRecorder.setAudioSamplingRate(i);
        }
    }

    public void setAudioChannels(int i) {
        if (this.mUseNew) {
            this.mNewRecorder.setAudioChannels(i);
        } else {
            this.mOldRecorder.setAudioChannels(i);
        }
    }

    public void setAudioEncodingBitRate(int i) {
        if (this.mUseNew) {
            this.mNewRecorder.setAudioEncodingBitRate(i);
        } else {
            this.mOldRecorder.setAudioEncodingBitRate(i);
        }
    }

    public void setVideoEncodingBitRate(int i) {
        if (this.mUseNew) {
            this.mNewRecorder.setVideoEncodingBitRate(i);
        } else {
            this.mOldRecorder.setVideoEncodingBitRate(i);
        }
    }

    public void setOutputFile(FileDescriptor fileDescriptor) {
        if (this.mUseNew) {
            this.mNewRecorder.setOutputFile(fileDescriptor);
        } else {
            this.mOldRecorder.setOutputFile(fileDescriptor);
        }
    }

    public void prepare() throws IOException {
        if (this.mUseNew) {
            this.mNewRecorder.prepare();
        } else {
            this.mOldRecorder.prepare();
        }
    }

    public void start() {
        if (this.mUseNew) {
            this.mNewRecorder.start();
        } else {
            this.mOldRecorder.start();
        }
    }

    public void stop() {
        if (this.mUseNew) {
            this.mNewRecorder.stop();
        } else {
            this.mOldRecorder.stop();
        }
    }

    public void stopOnError() {
        if (this.mUseNew) {
            this.mNewRecorder.stopOnError();
        } else {
            this.mOldRecorder.stop();
        }
    }

    public boolean isAsyncStopSupported() {
        return this.mUseNew;
    }

    public void stopAsync() {
        if (isAsyncStopSupported()) {
            this.mNewRecorder.stopAsync();
        }
    }

    public void waitUntilStopCompleted() {
        if (isAsyncStopSupported()) {
            this.mNewRecorder.waitUntilStopCompleted();
        }
    }

    public boolean pause() {
        if (this.mUseNew) {
            this.mNewRecorder.pause();
            return true;
        }
        this.mOldRecorder.pause();
        return true;
    }

    public boolean resume() {
        if (this.mUseNew) {
            this.mNewRecorder.resume();
            return true;
        }
        this.mOldRecorder.resume();
        return true;
    }

    public void reset() {
        if (this.mUseNew) {
            this.mNewRecorder.reset();
        } else {
            this.mOldRecorder.reset();
        }
    }

    public void release() {
        if (this.mUseNew) {
            this.mNewRecorder.release();
        } else {
            this.mOldRecorder.release();
        }
    }

    public int getMaxAmplitude() throws UnsupportedOperationException {
        if (this.mUseNew) {
            throw new UnsupportedOperationException(" getMaxAmplitude unsupported");
        }
        return this.mOldRecorder.getMaxAmplitude();
    }

    public void setOnErrorListener(android.media.MediaRecorder.OnErrorListener onErrorListener) {
        if (this.mUseNew) {
            this.mNewRecorder.setOnErrorListener(onErrorListener);
        } else {
            this.mOldRecorder.setOnErrorListener(onErrorListener);
        }
    }

    public void setOnInfoListener(android.media.MediaRecorder.OnInfoListener onInfoListener) {
        if (this.mUseNew) {
            this.mNewRecorder.setOnInfoListener(onInfoListener);
        } else {
            this.mOldRecorder.setOnInfoListener(onInfoListener);
        }
    }

    public boolean requestProgressInfo(int i) {
        if (!this.mUseNew) {
            return false;
        }
        this.mNewRecorder.requestProgressInfo(i);
        return true;
    }

    public void useIntelligentActive(boolean z) {
        if (this.mUseNew) {
            this.mNewRecorder.useIntelligentActive(z);
        }
    }

    public void adjustAudioTimestamp(long j) {
        if (this.mUseNew) {
            this.mNewRecorder.adjustAudioTimestamp(j);
        }
    }

    public void adjustAudioStartVolume(int i) {
        if (this.mUseNew) {
            this.mNewRecorder.adjustAudioStartVolume(i);
        }
    }
}
