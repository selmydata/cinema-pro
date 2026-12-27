package com.sonyericsson.album.video.player.subtitle.model;

/* JADX INFO: loaded from: classes.dex */
public class TimedTextItem {
    public final TimedTextItem parent;

    /* JADX INFO: renamed from: id */
    public String f140id = null;
    public String lang = null;
    public Space space = null;

    public enum Space {
        Default,
        Preserve
    }

    protected void dump(String str, int i) {
    }

    protected TimedTextItem(TimedTextItem timedTextItem) {
        this.parent = timedTextItem;
    }

    public String getLang() {
        String str = this.lang;
        if (str != null) {
            return str;
        }
        TimedTextItem timedTextItem = this.parent;
        if (timedTextItem != null) {
            return timedTextItem.getLang();
        }
        return "";
    }

    public Space getSpace() {
        Space space = this.space;
        if (space != null) {
            return space;
        }
        TimedTextItem timedTextItem = this.parent;
        if (timedTextItem != null) {
            return timedTextItem.getSpace();
        }
        return Space.Default;
    }

    public TimedTextItem getRoot() {
        TimedTextItem timedTextItem = this.parent;
        if (timedTextItem == null) {
            return this;
        }
        TimedTextItem timedTextItem2 = null;
        while (timedTextItem != null) {
            TimedTextItem timedTextItem3 = timedTextItem;
            timedTextItem = timedTextItem.parent;
            timedTextItem2 = timedTextItem3;
        }
        return timedTextItem2;
    }

    TimedTextItem find(String str) {
        if (str == null || !str.equals(this.f140id)) {
            return null;
        }
        return this;
    }

    public boolean acceptAscendant(Visitor visitor, boolean z) {
        TimedTextItem timedTextItem;
        boolean zAccept = !z ? accept(visitor) : false;
        if (!zAccept && (timedTextItem = this.parent) != null) {
            zAccept = timedTextItem.acceptAscendant(visitor, z);
        }
        return (zAccept || !z) ? zAccept : accept(visitor);
    }

    public boolean acceptDescendant(Visitor visitor) {
        return accept(visitor);
    }

    protected boolean accept(Visitor visitor) {
        return visitor.visit(this);
    }

    public TimedTextRoot.Profile getProfile() {
        return ((TimedTextRoot) getRoot()).profile;
    }

    public void dump() {
        dump(0);
    }

    protected void dump(int i) {
        dump("id=" + this.f140id + ",lang=" + this.lang + ",space=" + this.space, i);
    }

    protected String getIndentString(int i) {
        StringBuffer stringBuffer = new StringBuffer();
        for (int i2 = 0; i2 < i; i2++) {
            stringBuffer.append("  ");
        }
        return stringBuffer.toString();
    }
}
