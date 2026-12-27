package com.sonyericsson.album.video.player.controller;

import android.media.AudioAttributes;
import android.media.AudioFocusRequest;
import android.media.AudioManager;

/* JADX INFO: loaded from: classes.dex */
public class AudioFocusController {
    private AudioFocusRequest mAudioFocusRequest;
    private final AudioManager mAudioManager;
    private boolean mIsMute;
    private boolean mIsPlaying;
    private boolean mIsReleased;
    private final AudioManager.OnAudioFocusChangeListener mListener;

    public enum SetResult {
        SET_FAILED,
        SET_OK,
        SET_DELAYED
    }

    public AudioFocusController(AudioManager audioManager, AudioManager.OnAudioFocusChangeListener onAudioFocusChangeListener) {
        if (audioManager == null || onAudioFocusChangeListener == null) {
            throw new IllegalArgumentException("invalid parameters");
        }
        this.mAudioManager = audioManager;
        this.mListener = onAudioFocusChangeListener;
        this.mAudioFocusRequest = createAudioFocusRequest();
    }

    public SetResult setPlaying(boolean z) {
        SetResult setResult = SetResult.SET_FAILED;
        if (this.mIsReleased) {
            return setResult;
        }
        SetResult setResultHandleAudioFocus = handleAudioFocus(z, this.mIsMute);
        if (setResultHandleAudioFocus == SetResult.SET_OK) {
            this.mIsPlaying = z;
        }
        return setResultHandleAudioFocus;
    }

    public boolean setMute(boolean z) {
        if (this.mIsReleased || handleAudioFocus(this.mIsPlaying, z) != SetResult.SET_OK) {
            return false;
        }
        this.mIsMute = z;
        return true;
    }

    public void release() {
        if (this.mIsReleased) {
            return;
        }
        abandonAudioFocus();
        this.mIsReleased = true;
    }

    private SetResult handleAudioFocus(boolean z, boolean z2) {
        return (!z || z2) ? SetResult.SET_OK : forceAudioFocus();
    }

    private SetResult forceAudioFocus() {
        return forceAudioFocus(this.mAudioFocusRequest);
    }

    private SetResult forceAudioFocus(AudioFocusRequest audioFocusRequest) {
        int iRequestAudioFocus = this.mAudioManager.requestAudioFocus(audioFocusRequest);
        if (iRequestAudioFocus == 1) {
            return SetResult.SET_OK;
        }
        if (iRequestAudioFocus == 2) {
            return SetResult.SET_DELAYED;
        }
        return SetResult.SET_FAILED;
    }

    private void abandonAudioFocus() {
        this.mAudioManager.abandonAudioFocusRequest(this.mAudioFocusRequest);
    }

    private AudioFocusRequest createAudioFocusRequest() {
        return new AudioFocusRequest.Builder(1).setAudioAttributes(new AudioAttributes.Builder().setUsage(1).setContentType(3).build()).setOnAudioFocusChangeListener(this.mListener).setAcceptsDelayedFocusGain(true).build();
    }
}
