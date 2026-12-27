package com.sonyericsson.album.video.player.subtitle.model;

import com.sonyericsson.album.video.player.subtitle.model.TimedTextItem;

/* JADX INFO: loaded from: classes.dex */
public class Ref<T extends TimedTextItem> {
    private final Class<T> mClass;
    private final String mId;
    private T mRef = null;

    public Ref(String str, Class<T> cls) {
        this.mId = str;
        this.mClass = cls;
    }

    public String getId() {
        return this.mId;
    }

    public T find(TimedTextItem timedTextItem) {
        TimedTextItem timedTextItemFind;
        if (this.mRef == null && timedTextItem != null && (timedTextItemFind = timedTextItem.find(this.mId)) != null && this.mClass.isInstance(timedTextItemFind)) {
            this.mRef = this.mClass.cast(timedTextItem.find(this.mId));
        }
        return this.mRef;
    }
}
