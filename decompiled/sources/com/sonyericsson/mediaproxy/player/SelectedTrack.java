package com.sonyericsson.mediaproxy.player;

import kotlin.text.Typography;

/* JADX INFO: loaded from: classes.dex */
public class SelectedTrack {
    public static final SelectedTrack[] UNSELECTED = new SelectedTrack[0];
    private final int mIndex;
    private final String mLanguage;
    private final Type mType;

    public enum Type {
        INDEX,
        LANGUAGE
    }

    public SelectedTrack(int i) {
        this.mType = Type.INDEX;
        this.mIndex = i;
        this.mLanguage = null;
    }

    public SelectedTrack(String str) {
        this.mType = Type.LANGUAGE;
        this.mIndex = -1;
        this.mLanguage = str;
    }

    public Type getType() {
        return this.mType;
    }

    public int getIndex() {
        return this.mIndex;
    }

    public String getLanguage() {
        return this.mLanguage;
    }

    /* JADX INFO: renamed from: com.sonyericsson.mediaproxy.player.SelectedTrack$1 */
    static /* synthetic */ class C08611 {
        static final /* synthetic */ int[] $SwitchMap$com$sonyericsson$mediaproxy$player$SelectedTrack$Type;

        static {
            int[] iArr = new int[Type.values().length];
            $SwitchMap$com$sonyericsson$mediaproxy$player$SelectedTrack$Type = iArr;
            try {
                iArr[Type.INDEX.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$SelectedTrack$Type[Type.LANGUAGE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        int i = C08611.$SwitchMap$com$sonyericsson$mediaproxy$player$SelectedTrack$Type[this.mType.ordinal()];
        if (i == 1) {
            sb.append(this.mIndex);
        } else if (i == 2) {
            if (this.mLanguage == null) {
                sb.append("null");
            } else {
                sb.append(Typography.quote).append(this.mLanguage).append(Typography.quote);
            }
        }
        return sb.toString();
    }
}
