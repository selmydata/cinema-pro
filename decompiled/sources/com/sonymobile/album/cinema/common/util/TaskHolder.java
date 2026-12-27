package com.sonymobile.album.cinema.common.util;

import java.util.ArrayDeque;

/* JADX INFO: loaded from: classes.dex */
public class TaskHolder {
    private final ArrayDeque<Runnable> mTask = new ArrayDeque<>();

    public void add(Runnable runnable) {
        this.mTask.offer(runnable);
    }

    public void clear() {
        this.mTask.clear();
    }

    public void executeAll() {
        while (!this.mTask.isEmpty()) {
            Runnable runnablePoll = this.mTask.poll();
            if (runnablePoll != null) {
                runnablePoll.run();
            }
        }
    }
}
