package com.sonyericsson.album.video.player.subtitle.model;

/* JADX INFO: loaded from: classes.dex */
public class ContentText extends TimedTextContent {
    public final String text;

    public ContentText(TimedTextContents timedTextContents, String str) {
        super(timedTextContents);
        this.text = str;
    }

    public boolean hasCharacter() {
        String str = this.text;
        if (str == null || str.length() == 0) {
            return false;
        }
        if (getSpace() == TimedTextItem.Space.Preserve) {
            return true;
        }
        String strReplaceAll = this.text.replaceAll("[\n| ]+", " ");
        return (strReplaceAll.length() == 1 && strReplaceAll.charAt(0) == ' ') ? false : true;
    }

    @Override // com.sonyericsson.album.video.player.subtitle.model.TimedTextItem
    protected boolean accept(Visitor visitor) {
        return visitor.visit(this);
    }

    @Override // com.sonyericsson.album.video.player.subtitle.model.TimingItem, com.sonyericsson.album.video.player.subtitle.model.TimedTextItem
    protected void dump(int i) {
        dump("text=" + this.text, i);
        super.dump(i + 1);
    }
}
