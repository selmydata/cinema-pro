package com.sonyericsson.album.video.player;

import android.os.Bundle;

/* JADX INFO: loaded from: classes.dex */
public interface IPreProcessTask {
    void cancel();

    void preProcess(PreProcessTaskManager.PreProcessTaskCallback preProcessTaskCallback);

    void saveState(Bundle bundle);
}
