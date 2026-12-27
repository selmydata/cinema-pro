package com.sonymobile.cinemapro.common.util;

import android.content.Context;
import com.sonymobile.cinemapro.common.util.debug.DebugParameterUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import java.util.concurrent.CancellationException;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.FutureTask;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public class ThreadUtil {
    public static ExecutorService buildExecutor(Context context, String str) {
        return buildExecutor(context, str, 5);
    }

    public static ExecutorService buildExecutor(Context context, String str, int i) {
        return new ExceptionHandlingExecutor(context, 1, new NamedThreadFactory(str, i, false));
    }

    public static ScheduledExecutorService buildScheduledExecutor(String str) {
        return Executors.newSingleThreadScheduledExecutor(new NamedThreadFactory(str, 5, false));
    }

    public static ScheduledExecutorService buildScheduledExecutor(String str, int i) {
        return Executors.newSingleThreadScheduledExecutor(new NamedThreadFactory(str, i, false));
    }

    public static ExecutorService buildPoolExecutor(String str, int i) {
        return buildPoolExecutor(str, i, 5);
    }

    public static ExecutorService buildPoolExecutor(String str, int i, int i2) {
        return Executors.newFixedThreadPool(i, new NamedThreadFactory(str, i2, true));
    }

    private static class NamedThreadFactory implements ThreadFactory {
        private final boolean forPool;
        private int mPooledThreadCount = 0;
        private final String name;
        private final int priority;

        public NamedThreadFactory(String str, int i, boolean z) {
            this.name = str;
            this.priority = i;
            this.forPool = z;
        }

        @Override // java.util.concurrent.ThreadFactory
        public Thread newThread(Runnable runnable) {
            Thread thread = new Thread(runnable);
            if (!this.forPool) {
                thread.setName(this.name);
            } else {
                thread.setName(this.name + StorageUtil.COLON_CHAR + this.mPooledThreadCount);
                this.mPooledThreadCount++;
            }
            thread.setPriority(this.priority);
            return thread;
        }
    }

    private static final class ExceptionHandlingExecutor extends ThreadPoolExecutor {
        private final Context mApplicationContext;

        public ExceptionHandlingExecutor(Context context, int i, ThreadFactory threadFactory) {
            super(i, i, 0L, TimeUnit.MILLISECONDS, new LinkedBlockingQueue(), threadFactory);
            this.mApplicationContext = context;
        }

        @Override // java.util.concurrent.ThreadPoolExecutor, java.util.concurrent.Executor
        public void execute(Runnable runnable) {
            if (!(runnable instanceof Future)) {
                super.execute(new FutureTask(runnable, null));
            } else {
                super.execute(runnable);
            }
        }

        @Override // java.util.concurrent.ThreadPoolExecutor
        protected void afterExecute(Runnable runnable, Throwable th) {
            super.afterExecute(runnable, th);
            if (th == null && (runnable instanceof Future)) {
                try {
                    ((Future) runnable).get();
                } catch (InterruptedException unused) {
                    Thread.currentThread().interrupt();
                } catch (CancellationException e) {
                    CamLog.m81i("Cancellation detected:" + e.toString());
                } catch (ExecutionException e2) {
                    th = e2.getCause();
                }
            }
            if (th != null) {
                if (DebugParameterUtils.INSTANCE.isExecutorExceptionEnabled(this.mApplicationContext)) {
                    throw new RuntimeException(th);
                }
                CamLog.m78e("Exception detected: " + th.toString(), th);
            }
        }
    }
}
