package com.sonyericsson.album.video.player.subtitle.model;

/* JADX INFO: loaded from: classes.dex */
public class ParsedRect {

    /* JADX INFO: renamed from: x */
    public String f138x = null;

    /* JADX INFO: renamed from: y */
    public String f139y = null;

    /* JADX INFO: renamed from: w */
    public String f137w = null;

    /* JADX INFO: renamed from: h */
    public String f136h = null;

    public boolean hasRect() {
        return (this.f138x == null && this.f139y == null && this.f137w == null && this.f136h == null) ? false : true;
    }

    public void setDefault() {
        this.f138x = null;
        this.f139y = null;
        this.f137w = null;
        this.f136h = null;
    }

    public void merge(ParsedRect parsedRect) {
        String str = this.f138x;
        if (str != null) {
            parsedRect.f138x = str;
        }
        String str2 = this.f139y;
        if (str2 != null) {
            parsedRect.f139y = str2;
        }
        String str3 = this.f137w;
        if (str3 != null) {
            parsedRect.f137w = str3;
        }
        String str4 = this.f136h;
        if (str4 != null) {
            parsedRect.f136h = str4;
        }
    }
}
