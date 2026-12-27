package com.sonyericsson.album.video.player.subtitle.model;

/* JADX INFO: loaded from: classes.dex */
public abstract class DefaultVisitor implements Visitor {
    @Override // com.sonyericsson.album.video.player.subtitle.model.Visitor
    public boolean visit(C0795Br c0795Br) {
        return false;
    }

    @Override // com.sonyericsson.album.video.player.subtitle.model.Visitor
    public boolean visit(ContentText contentText) {
        return false;
    }

    @Override // com.sonyericsson.album.video.player.subtitle.model.Visitor
    public boolean visit(TimedTextContents timedTextContents) {
        return false;
    }

    @Override // com.sonyericsson.album.video.player.subtitle.model.Visitor
    public boolean visit(TimedTextItem timedTextItem) {
        return false;
    }
}
