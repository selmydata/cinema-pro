package com.sonyericsson.idd.api;

/* JADX INFO: loaded from: classes.dex */
public interface IddFileUploadListener {
    void onCompleted(String str);

    void onError(String str, int i);

    void onFileUploadManagerCreated(IddFileUploadManager iddFileUploadManager);

    void onStatusUpdated(String str, int i, int i2);
}
