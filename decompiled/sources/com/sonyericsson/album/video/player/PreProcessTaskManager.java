package com.sonyericsson.album.video.player;

import android.os.Bundle;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class PreProcessTaskManager {
    private PreProcessTaskCallback mCallback;
    private int mCurrentTask;
    private boolean mIsRunning;
    private boolean mWasCanceled;
    private final List<IPreProcessTask> mTasks = new ArrayList();
    private final PreProcessTaskCallback mIntermediateCallback = new PreProcessTaskCallback() { // from class: com.sonyericsson.album.video.player.PreProcessTaskManager.1
        @Override // com.sonyericsson.album.video.player.PreProcessTaskManager.PreProcessTaskCallback
        public void done(boolean z) {
            if (!z) {
                if (PreProcessTaskManager.this.mCallback != null) {
                    PreProcessTaskManager.this.mCallback.done(z);
                }
                PreProcessTaskManager.this.mIsRunning = false;
                return;
            }
            PreProcessTaskManager.this.mCurrentTask++;
            if (PreProcessTaskManager.this.mCurrentTask >= PreProcessTaskManager.this.mTasks.size()) {
                if (PreProcessTaskManager.this.mCallback != null) {
                    PreProcessTaskManager.this.mCallback.done(z);
                }
                PreProcessTaskManager.this.mIsRunning = false;
                return;
            }
            PreProcessTaskManager.this.doTask();
        }
    };

    public interface PreProcessTaskCallback {
        void done(boolean z);
    }

    PreProcessTaskManager() {
    }

    void add(IPreProcessTask iPreProcessTask) {
        if (iPreProcessTask != null) {
            this.mTasks.add(iPreProcessTask);
        }
    }

    void cancel() {
        if (this.mIsRunning) {
            this.mWasCanceled = true;
        }
        this.mIsRunning = false;
        int i = this.mCurrentTask;
        if (i < 0 || i >= this.mTasks.size()) {
            return;
        }
        this.mTasks.get(this.mCurrentTask).cancel();
    }

    void start(PreProcessTaskCallback preProcessTaskCallback) {
        this.mCallback = preProcessTaskCallback;
        this.mCurrentTask = 0;
        this.mWasCanceled = false;
        if (this.mTasks.size() == 0) {
            PreProcessTaskCallback preProcessTaskCallback2 = this.mCallback;
            if (preProcessTaskCallback2 != null) {
                preProcessTaskCallback2.done(true);
            }
            this.mIsRunning = false;
            return;
        }
        this.mIsRunning = doTask();
    }

    boolean wasCanceled() {
        return this.mWasCanceled;
    }

    void clear() {
        cancel();
        this.mWasCanceled = false;
        this.mTasks.clear();
        this.mCurrentTask = 0;
    }

    void saveState(Bundle bundle) {
        Iterator<IPreProcessTask> it = this.mTasks.iterator();
        while (it.hasNext()) {
            it.next().saveState(bundle);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean doTask() {
        int i = this.mCurrentTask;
        if (i < 0 || i >= this.mTasks.size()) {
            return false;
        }
        this.mTasks.get(this.mCurrentTask).preProcess(this.mIntermediateCallback);
        return true;
    }
}
