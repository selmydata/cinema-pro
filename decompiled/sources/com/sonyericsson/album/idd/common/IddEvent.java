package com.sonyericsson.album.idd.common;

import com.google.protobuf.GeneratedMessageLite;

/* JADX INFO: loaded from: classes.dex */
public class IddEvent {
    private GeneratedMessageLite mData;
    private String mDump;

    public IddEvent(GeneratedMessageLite generatedMessageLite, String str) {
        this.mData = generatedMessageLite;
        this.mDump = str;
    }

    public GeneratedMessageLite getProbeEvent() {
        return this.mData;
    }

    public String getProbeDump() {
        return this.mDump;
    }
}
