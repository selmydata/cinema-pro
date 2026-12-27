package com.sonyericsson.album.video.player.service;

import android.os.Bundle;
import android.os.IBinder;
import android.os.RemoteException;
import com.sonyericsson.album.video.metadata.common.StreamMetadata;
import com.sonyericsson.album.video.metadata.common.VideoMetadata;

/* JADX INFO: loaded from: classes.dex */
public class VideoPlayerControllerListenerWrapper implements VideoPlayerControllerListener {
    @Override // android.os.IInterface
    public IBinder asBinder() {
        return null;
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onBuffering() {
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onDurationChange(int i) {
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onFlashCompleted(int i, boolean z) throws RemoteException {
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onInfo(int i, int i2) {
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onLoadingVideo() {
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onMediaPlaybackControlAction(int i) throws RemoteException {
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onMetadataUpdated(VideoMetadata videoMetadata) {
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onPlayableRangeUpdated(int i) {
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onPlaybackError(Bundle bundle) {
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onPlaybackFinished() {
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onPlaybackPaused() {
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onPlaybackReady(VideoMetadata videoMetadata, boolean z, boolean z2, int i, int i2) {
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onPlaybackStarted() {
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onProgressUpdated(int i) {
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onRelease() {
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onRequestStreamMetadataCompleted(StreamMetadata streamMetadata) {
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onRequestVideoSize(int i, int i2) {
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onStartWinding(float f, boolean z) {
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onStopSeek(int i) {
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onStopWinding() {
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onTrackChangeStarted() {
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onTrackChanged(VideoMetadata videoMetadata) {
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onVideoSizeChanged(int i, int i2) {
    }

    @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
    public void onWinding() {
    }
}
