package com.sonymobile.album.cinema.common.app;

import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.RejectedExecutionHandler;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes.dex */
public class LazyLoaderManager {
    private static final ThreadFactory sThreadFactory = new ThreadFactory() { // from class: com.sonymobile.album.cinema.common.app.LazyLoaderManager.1
        private final AtomicInteger mCount = new AtomicInteger(1);

        @Override // java.util.concurrent.ThreadFactory
        public Thread newThread(Runnable runnable) {
            return new Thread(runnable, "LazyLoaderManager #" + this.mCount.getAndIncrement());
        }
    };
    private ThreadPoolExecutor mExecutor;
    private boolean mPaused;
    private final LinkedBlockingQueue<Runnable> mPendingTasks;

    public static class Config {
        public int capacity;
        public int corePoolSize;
        public long keepAlive;
        public int maximumPoolSize;
        public RejectedExecutionHandler rejectionPolicy;
    }

    public interface LazyLoaderCallbacks<R> {
        void onLoadCanceled();

        void onLoadCompleted(LazyLoader lazyLoader, R r);
    }

    public LazyLoaderManager(Config config) {
        this.mExecutor = newExecutor(config);
        this.mPendingTasks = new LinkedBlockingQueue<>(config.capacity);
    }

    public <R> void submit(String str, LazyLoader<R> lazyLoader, LazyLoaderCallbacks<R> lazyLoaderCallbacks) {
        if (this.mExecutor.isShutdown()) {
            throw new IllegalStateException();
        }
        lazyLoader.setTag(str);
        lazyLoader.registerListener(new LazyLoaderListener(this, lazyLoaderCallbacks));
        if (!this.mPaused) {
            this.mExecutor.remove(lazyLoader);
            lazyLoader.startLoading(this.mExecutor);
        } else {
            this.mPendingTasks.remove(lazyLoader);
            if (this.mPendingTasks.remainingCapacity() <= 0) {
                this.mPendingTasks.poll();
            }
            this.mPendingTasks.offer(lazyLoader);
        }
    }

    public void pause() {
        this.mPaused = true;
        this.mExecutor.getQueue().drainTo(this.mPendingTasks);
    }

    public void resume() {
        while (!this.mPendingTasks.isEmpty()) {
            this.mExecutor.execute(this.mPendingTasks.poll());
        }
        this.mPaused = false;
    }

    public void shutdown() {
        this.mPendingTasks.clear();
        this.mExecutor.shutdownNow();
    }

    private static ThreadPoolExecutor newExecutor(Config config) {
        return new ThreadPoolExecutor(config.corePoolSize, config.maximumPoolSize, config.keepAlive, TimeUnit.MILLISECONDS, new LinkedBlockingQueue(config.capacity), sThreadFactory, config.rejectionPolicy);
    }

    public static final class Factory {
        private Factory() {
        }

        public static LazyLoaderManager newLoaderManager(int i, int i2) {
            Config config = new Config();
            config.corePoolSize = 3;
            config.maximumPoolSize = i2;
            config.keepAlive = 5000L;
            config.capacity = i;
            config.rejectionPolicy = new ThreadPoolExecutor.DiscardOldestPolicy();
            return new LazyLoaderManager(config);
        }

        public static LazyLoaderManager newLoaderManager() {
            Config config = new Config();
            config.corePoolSize = 3;
            config.maximumPoolSize = 3;
            config.keepAlive = 5000L;
            config.capacity = 10;
            config.rejectionPolicy = new ThreadPoolExecutor.DiscardOldestPolicy();
            return new LazyLoaderManager(config);
        }
    }

    private static class LazyLoaderListener<R> implements LazyLoader.Listener<R> {
        private LazyLoaderCallbacks<R> mClient;
        private LazyLoaderManager mManager;

        public LazyLoaderListener(LazyLoaderManager lazyLoaderManager, LazyLoaderCallbacks<R> lazyLoaderCallbacks) {
            this.mManager = lazyLoaderManager;
            this.mClient = lazyLoaderCallbacks;
        }

        @Override // com.sonymobile.album.cinema.common.app.LazyLoader.Listener
        public void onLoadCompleted(LazyLoader lazyLoader, R r) {
            lazyLoader.unregisterListener();
            this.mClient.onLoadCompleted(lazyLoader, r);
        }

        @Override // com.sonymobile.album.cinema.common.app.LazyLoader.Listener
        public void onLoadCanceled(LazyLoader<R> lazyLoader) {
            lazyLoader.unregisterListener();
            this.mManager.mExecutor.remove(lazyLoader);
            this.mManager.mPendingTasks.remove(lazyLoader);
            this.mClient.onLoadCanceled();
        }
    }
}
