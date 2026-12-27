package com.sonyericsson.album.video.database;

import com.sonyericsson.album.video.common.Logger;
import com.sonyericsson.album.video.metadata.common.VideoMetadata;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.FutureTask;
import java.util.concurrent.RejectedExecutionException;

/* JADX INFO: loaded from: classes.dex */
public class MediaGetTask extends FutureTask<VideoMetadata> {
    private IVideoMetadataListener mTaskListener;

    public MediaGetTask(Callable<VideoMetadata> callable, IVideoMetadataListener iVideoMetadataListener) {
        super(callable);
        this.mTaskListener = iVideoMetadataListener;
    }

    @Override // java.util.concurrent.FutureTask
    protected void done() {
        if (isCancelled()) {
            return;
        }
        try {
            this.mTaskListener.onVideoMetadataCreated(get());
        } catch (InterruptedException e) {
            Logger.m66e(e.getMessage());
        } catch (ExecutionException e2) {
            Logger.m66e(e2.getMessage());
        } catch (RejectedExecutionException e3) {
            Logger.m66e(e3.getMessage());
        }
    }
}
