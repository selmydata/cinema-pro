package com.sonymobile.album.cinema.common.app;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import java.util.Objects;
import java.util.concurrent.Callable;
import java.util.concurrent.CancellationException;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.Executor;
import java.util.concurrent.FutureTask;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public abstract class LazyLoader<R> implements Runnable {
    private static final Handler sHandler = new Handler(Looper.getMainLooper());
    private final Context mContext;
    private Listener<R> mOnLoadCompleteListener;
    private String mTag;
    private final AtomicBoolean mExecuted = new AtomicBoolean();
    private final AtomicBoolean mCancelled = new AtomicBoolean();
    private final FutureTask<R> mTask = new Task();

    interface Listener<R> {
        void onLoadCanceled(LazyLoader<R> lazyLoader);

        void onLoadCompleted(LazyLoader lazyLoader, R r);
    }

    protected abstract R doInBackground();

    protected void onCancelled() {
    }

    protected void onComplete(R r) {
    }

    protected void onStart() {
    }

    public LazyLoader(Context context) {
        this.mContext = context.getApplicationContext();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public R onDoInBackground() {
        if (isCancelled()) {
            return null;
        }
        return doInBackground();
    }

    public Context getContext() {
        return this.mContext;
    }

    void setTag(String str) {
        this.mTag = str;
    }

    public String getTag() {
        return this.mTag;
    }

    void registerListener(Listener<R> listener) {
        if (this.mOnLoadCompleteListener != null) {
            throw new IllegalStateException();
        }
        this.mOnLoadCompleteListener = listener;
    }

    void unregisterListener() {
        this.mOnLoadCompleteListener = null;
    }

    public final boolean isCancelled() {
        return this.mCancelled.get();
    }

    public final boolean cancelLoading(boolean z) {
        this.mCancelled.set(true);
        notifyCanceled();
        return this.mTask.cancel(z);
    }

    public final void startLoading(Executor executor) {
        Objects.requireNonNull(executor);
        if (this.mExecuted.get()) {
            throw new IllegalStateException();
        }
        this.mExecuted.set(true);
        onStart();
        executor.execute(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void postResult(final R r) {
        sHandler.post(new Runnable() { // from class: com.sonymobile.album.cinema.common.app.LazyLoader.1
            @Override // java.lang.Runnable
            public void run() {
                LazyLoader.this.finish(r);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void finish(R r) {
        if (isCancelled()) {
            onCancelled();
            notifyCanceled();
        } else {
            onComplete(r);
            notifyCompleted(r);
        }
    }

    private void notifyCompleted(R r) {
        Listener<R> listener = this.mOnLoadCompleteListener;
        if (listener != null) {
            listener.onLoadCompleted(this, r);
        }
    }

    private void notifyCanceled() {
        Listener<R> listener = this.mOnLoadCompleteListener;
        if (listener != null) {
            listener.onLoadCanceled(this);
        }
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.mTask.run();
    }

    public final boolean equals(Object obj) {
        return (obj instanceof LazyLoader) && Objects.equals(this.mTag, ((LazyLoader) obj).mTag);
    }

    public final int hashCode() {
        return Objects.hashCode(this.mTag);
    }

    private class Task extends FutureTask<R> {
        public Task() {
            super(new Callable<R>() { // from class: com.sonymobile.album.cinema.common.app.LazyLoader.Task.1
                @Override // java.util.concurrent.Callable
                public R call() {
                    return (R) lazyLoader.onDoInBackground();
                }
            });
        }

        @Override // java.util.concurrent.FutureTask
        protected void done() {
            try {
                LazyLoader.this.postResult(get());
            } catch (InterruptedException | CancellationException unused) {
                LazyLoader.this.mCancelled.set(true);
                LazyLoader.this.postResult(null);
            } catch (ExecutionException e) {
                throw new RuntimeException(e);
            }
        }
    }
}
