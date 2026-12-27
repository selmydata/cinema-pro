package com.sonyericsson.album.video.player.subtitle.model;

/* JADX INFO: loaded from: classes.dex */
public interface Visitor {
    boolean visit(C0795Br c0795Br);

    boolean visit(ContentText contentText);

    boolean visit(TimedTextContents timedTextContents);

    boolean visit(TimedTextItem timedTextItem);
}
