package com.sonymobile.cinemapro.common.util;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public class BackgroundWorker {
    private static final int SHUTDOWN_TIMEOUT_MILLISECONDS = 2000;
    private static final String THREAD_NAME = "BgWorker";
    private final ExecutorService mExecutor;
    private final Handler mHandler;
    private Looper mLooper = null;

    public BackgroundWorker(Context context, String str) {
        final CountDownLatch countDownLatch = new CountDownLatch(1);
        ExecutorService executorServiceBuildExecutor = ThreadUtil.buildExecutor(context.getApplicationContext(), TextUtils.isEmpty(str) ? THREAD_NAME : str);
        this.mExecutor = executorServiceBuildExecutor;
        executorServiceBuildExecutor.execute(new Runnable() { // from class: com.sonymobile.cinemapro.common.util.BackgroundWorker.1
            @Override // java.lang.Runnable
            public void run() {
                Looper.prepare();
                BackgroundWorker.this.mLooper = Looper.myLooper();
                countDownLatch.countDown();
                Looper.loop();
            }
        });
        try {
            countDownLatch.await();
        } catch (InterruptedException unused) {
        }
        this.mHandler = new Handler(this.mLooper);
    }

    public Handler getHandler() {
        return this.mHandler;
    }

    public void quit() throws InterruptedException {
        this.mLooper.quitSafely();
        this.mExecutor.shutdown();
        this.mExecutor.awaitTermination(2000L, TimeUnit.MILLISECONDS);
    }
}
