package com.sonyericsson.album.video.player.subtitle.model;

import android.graphics.Typeface;

/* JADX INFO: loaded from: classes.dex */
public class Font {
    public String family;
    public String size;
    public Style style;
    public Weight weight;

    public enum Style {
        Normal,
        Italic,
        Oblique;

        public static Style get(String str) {
            if (str != null) {
                if (str.equals("normal")) {
                    return Normal;
                }
                if (str.equals("italic")) {
                    return Italic;
                }
                if (str.equals("oblique")) {
                    return Oblique;
                }
            }
            return Normal;
        }
    }

    public enum Weight {
        Normal,
        Bold;

        public static Weight get(String str) {
            if (str != null) {
                if (str.equals("normal")) {
                    return Normal;
                }
                if (str.equals("bold")) {
                    return Bold;
                }
            }
            return Normal;
        }
    }

    public Font() {
        this.family = null;
        this.size = null;
        this.style = null;
        this.weight = null;
    }

    public Font(Font font) {
        this.family = null;
        this.size = null;
        this.style = null;
        this.weight = null;
        if (font == null) {
            throw new IllegalArgumentException("Font must not be null.");
        }
        this.family = font.family;
        this.size = font.size;
        this.style = font.style;
        this.weight = font.weight;
    }

    public Typeface getTypeface() {
        String str = this.family;
        if (str == null || str.equals("default")) {
            return Typeface.MONOSPACE;
        }
        if (this.family.equals("monospace") || this.family.equals("monospaceSansSerif") || this.family.equals("monospaceSerif")) {
            return Typeface.MONOSPACE;
        }
        if (this.family.equals("sansSerif") || this.family.equals("proportionalSansSerif")) {
            return Typeface.SANS_SERIF;
        }
        if (this.family.equals("serif") || this.family.equals("proportionalSerif")) {
            return Typeface.SERIF;
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    public int getTypefaceStyle() {
        int i;
        if (this.style != null) {
            int i2 = C07961.f134xef87ccf2[this.style.ordinal()];
            i = 2;
            if (i2 != 1 && i2 != 2) {
                i = 0;
            }
        } else {
            i = 0;
        }
        return (this.weight == null || C07961.f135x76a7b57[this.weight.ordinal()] != 1) ? i : i | 1;
    }

    /* JADX INFO: renamed from: com.sonyericsson.album.video.player.subtitle.model.Font$1 */
    static /* synthetic */ class C07961 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonyericsson$album$video$player$subtitle$model$Font$Style */
        static final /* synthetic */ int[] f134xef87ccf2;

        /* JADX INFO: renamed from: $SwitchMap$com$sonyericsson$album$video$player$subtitle$model$Font$Weight */
        static final /* synthetic */ int[] f135x76a7b57;

        static {
            int[] iArr = new int[Weight.values().length];
            f135x76a7b57 = iArr;
            try {
                iArr[Weight.Bold.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f135x76a7b57[Weight.Normal.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            int[] iArr2 = new int[Style.values().length];
            f134xef87ccf2 = iArr2;
            try {
                iArr2[Style.Italic.ordinal()] = 1;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f134xef87ccf2[Style.Oblique.ordinal()] = 2;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f134xef87ccf2[Style.Normal.ordinal()] = 3;
            } catch (NoSuchFieldError unused5) {
            }
        }
    }

    public void setDefault() {
        this.family = "default";
        this.size = "1c";
        this.style = Style.Normal;
        this.weight = Weight.Normal;
    }

    public void merge(Font font) {
        String str = this.family;
        if (str != null) {
            font.family = str;
        }
        String str2 = this.size;
        if (str2 != null) {
            font.size = str2;
        }
        Style style = this.style;
        if (style != null) {
            font.style = style;
        }
        Weight weight = this.weight;
        if (weight != null) {
            font.weight = weight;
        }
    }
}
