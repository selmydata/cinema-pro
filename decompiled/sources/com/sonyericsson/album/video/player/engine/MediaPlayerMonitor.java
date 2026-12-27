package com.sonyericsson.album.video.player.engine;

import com.sonyericsson.album.video.common.Constants;

/* JADX INFO: loaded from: classes.dex */
public final class MediaPlayerMonitor {
    private long mLockId = 0;
    private boolean mIsAvailable = true;
    private long mTimeout = Constants.DEFAULT_TIMEOUT;

    public final synchronized boolean acquireLock(long j) {
        if (this.mLockId == j) {
            if (!this.mIsAvailable) {
                try {
                    wait(this.mTimeout);
                } catch (InterruptedException unused) {
                    Thread.interrupted();
                }
            }
            if (this.mLockId == j && this.mIsAvailable) {
                this.mIsAvailable = false;
                return true;
            }
        }
        return false;
    }

    public final synchronized boolean releaseLock(long j) {
        if (this.mLockId != j) {
            return false;
        }
        this.mIsAvailable = true;
        notifyAll();
        return true;
    }

    public final synchronized long getLockId() {
        return this.mLockId;
    }

    public synchronized void invalidateLock() {
        this.mLockId++;
        this.mIsAvailable = true;
    }

    public synchronized long invalidateAndAcquireLock() {
        long j;
        j = this.mLockId + 1;
        this.mLockId = j;
        this.mIsAvailable = false;
        return j;
    }

    public synchronized void setTimeout(long j) {
        this.mTimeout = j;
    }
}
