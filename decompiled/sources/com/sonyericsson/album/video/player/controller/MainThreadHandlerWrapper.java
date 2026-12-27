package com.sonyericsson.album.video.player.controller;

import android.os.Bundle;
import android.os.Handler;
import android.os.Message;

/* JADX INFO: loaded from: classes.dex */
class MainThreadHandlerWrapper {
    private boolean mIsError;
    private final Handler mMainThreadHandler;

    MainThreadHandlerWrapper(Handler handler) {
        this.mMainThreadHandler = handler;
    }

    void sendErrorMessage(int i, Bundle bundle) {
        Message messageObtainMessage = this.mMainThreadHandler.obtainMessage(i);
        messageObtainMessage.setData(bundle);
        messageObtainMessage.sendToTarget();
        this.mIsError = true;
    }

    void removeMessages(int i) {
        this.mMainThreadHandler.removeMessages(i);
    }

    void sendEmptyMessage(int i) {
        if (this.mIsError) {
            return;
        }
        this.mMainThreadHandler.sendEmptyMessage(i);
    }

    void sendMessageWithObject(int i, Object obj) {
        if (this.mIsError) {
            return;
        }
        this.mMainThreadHandler.obtainMessage(i, obj).sendToTarget();
    }

    void sendMessageWithBundle(int i, Bundle bundle) {
        if (this.mIsError) {
            return;
        }
        Message messageObtainMessage = this.mMainThreadHandler.obtainMessage(i);
        messageObtainMessage.setData(bundle);
        messageObtainMessage.sendToTarget();
    }

    void sendMessageWithArgs(int i, int i2, int i3) {
        if (this.mIsError) {
            return;
        }
        Message messageObtainMessage = this.mMainThreadHandler.obtainMessage(i);
        messageObtainMessage.arg1 = i2;
        messageObtainMessage.arg2 = i3;
        messageObtainMessage.sendToTarget();
    }
}
