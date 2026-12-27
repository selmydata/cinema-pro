package com.sonyericsson.album.video.player.subtitle.model;

import com.sonyericsson.album.video.player.subtitle.util.ColorUtil;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValueHolder;

/* JADX INFO: loaded from: classes.dex */
public class Style extends TimedTextItem {
    public String bgImageHorizontal;
    public Integer bgImageIndex;
    public String bgImageVertical;
    public DisplayAlign displayAlign;
    public Boolean isDisplayed;
    public Boolean isForcedDisplayMode;
    public Boolean isOverflowHidden;
    public Boolean isShownBgWhenActive;
    public Boolean isVisible;
    public Boolean isWrapped;
    public String lineHeight;
    private final RenderParams mRenderParam;
    public final ParsedPadding padding;
    public final ParsedRect rect;
    public Ref<Style> style;
    public TextAlign textAlign;

    public static class RenderParams {
        private Integer mBgColor;
        private Integer mFgColor;
        private Font mFont;
        private float mFontSize;
        private Float mOpacity;
        private Integer mTextDecoration;
        private Integer mTextOutlineColor;
        private String mTextOutlineThickness;

        public RenderParams() {
            this.mFontSize = 0.0f;
            this.mFont = new Font();
        }

        public RenderParams(RenderParams renderParams) {
            this.mFontSize = 0.0f;
            set(renderParams);
        }

        void set(RenderParams renderParams) {
            if (renderParams == null) {
                throw new IllegalArgumentException("RenderParams must not be null.");
            }
            this.mFgColor = renderParams.mFgColor;
            this.mBgColor = renderParams.mBgColor;
            this.mTextOutlineColor = renderParams.mTextOutlineColor;
            this.mOpacity = renderParams.mOpacity;
            this.mTextOutlineThickness = renderParams.mTextOutlineThickness;
            this.mFontSize = renderParams.mFontSize;
            this.mFont = new Font(renderParams.mFont);
            this.mTextDecoration = renderParams.mTextDecoration;
        }

        public void setFgColor(Integer num) {
            this.mFgColor = num;
        }

        public Integer getFgColor() {
            return this.mFgColor;
        }

        public void setBgColor(Integer num) {
            this.mBgColor = num;
        }

        public Integer getBgColor() {
            return this.mBgColor;
        }

        public void setTextOutlineColor(Integer num) {
            this.mTextOutlineColor = num;
        }

        public Integer getTextOutlineColor() {
            Integer num = this.mTextOutlineColor;
            return num != null ? num : getFgColor();
        }

        public void setOpacity(Float f) {
            this.mOpacity = f;
        }

        public Float getOpacity() {
            return this.mOpacity;
        }

        public void setTextOutlineThickness(String str) {
            this.mTextOutlineThickness = str;
        }

        public String getTextOutlineThickness() {
            return this.mTextOutlineThickness;
        }

        public void setFontSize(float f) {
            this.mFontSize = f;
        }

        public float getFontSize() {
            return this.mFontSize;
        }

        public void setFont(Font font) {
            if (font == null) {
                throw new IllegalArgumentException("Font must not be null.");
            }
            this.mFont = font;
        }

        public Font getFont() {
            return this.mFont;
        }

        public void setTextDecoration(Integer num) {
            this.mTextDecoration = num;
        }

        public Integer getTextDecoration() {
            return this.mTextDecoration;
        }
    }

    public Style(TimedTextItem timedTextItem) {
        super(timedTextItem);
        this.bgImageIndex = null;
        this.bgImageHorizontal = null;
        this.bgImageVertical = null;
        this.rect = new ParsedRect();
        this.padding = new ParsedPadding();
        this.lineHeight = null;
        this.displayAlign = null;
        this.textAlign = null;
        this.isWrapped = null;
        this.isOverflowHidden = null;
        this.style = null;
        this.isDisplayed = null;
        this.isVisible = null;
        this.isShownBgWhenActive = null;
        this.isForcedDisplayMode = null;
        this.mRenderParam = new RenderParams();
    }

    public void setRenderParamSnapshot(RenderParams renderParams) {
        this.mRenderParam.set(renderParams);
    }

    public RenderParams getRenderParamSnapshot() {
        return new RenderParams(this.mRenderParam);
    }

    public void setFgColor(Integer num) {
        this.mRenderParam.setFgColor(num);
    }

    public Integer getFgColor() {
        return this.mRenderParam.getFgColor();
    }

    public void setBgColor(Integer num) {
        this.mRenderParam.setBgColor(num);
    }

    public Integer getBgColor() {
        return this.mRenderParam.getBgColor();
    }

    public void setTextOutlineColor(Integer num) {
        this.mRenderParam.setTextOutlineColor(num);
    }

    public Integer getTextOutlineColor() {
        return this.mRenderParam.getTextOutlineColor();
    }

    public void setOpacity(Float f) {
        this.mRenderParam.setOpacity(f);
    }

    public Float getOpacity() {
        return this.mRenderParam.getOpacity();
    }

    public void setTextOutlineThickness(String str) {
        this.mRenderParam.setTextOutlineThickness(str);
    }

    public String getTextOutlineThickness() {
        return this.mRenderParam.getTextOutlineThickness();
    }

    public void setFontSize(float f) {
        this.mRenderParam.setFontSize(f);
    }

    public void setTextDecoration(Integer num) {
        this.mRenderParam.setTextDecoration(num);
    }

    public Integer getTextDecoration() {
        return this.mRenderParam.getTextDecoration();
    }

    public void setFont(Font font) {
        this.mRenderParam.setFont(font);
    }

    public Font getFont() {
        return this.mRenderParam.getFont();
    }

    public int getBgImageIndex() {
        Integer num = this.bgImageIndex;
        if (num != null) {
            return num.intValue();
        }
        return 0;
    }

    public boolean isWrapped() {
        return !Boolean.FALSE.equals(this.isWrapped);
    }

    public boolean isOverflowHidden() {
        return !Boolean.FALSE.equals(this.isOverflowHidden);
    }

    public boolean isDisplayed() {
        return !Boolean.FALSE.equals(this.isDisplayed);
    }

    public boolean isVisible() {
        return !Boolean.FALSE.equals(this.isVisible);
    }

    public boolean isShownBgWhenActive() {
        return Boolean.TRUE.equals(this.isShownBgWhenActive);
    }

    public boolean isForcedDisplayMode() {
        return Boolean.TRUE.equals(this.isForcedDisplayMode);
    }

    public void setDefault() {
        setFgColor(Integer.valueOf(ColorUtil.get("white")));
        setBgColor(Integer.valueOf(ColorUtil.get("transparent")));
        this.bgImageIndex = null;
        this.bgImageHorizontal = "50%";
        this.bgImageVertical = "50%";
        this.rect.setDefault();
        this.padding.setDefault();
        getFont().setDefault();
        this.lineHeight = null;
        this.displayAlign = DisplayAlign.Before;
        this.textAlign = TextAlign.Start;
        this.isWrapped = Boolean.TRUE;
        this.isOverflowHidden = Boolean.TRUE;
        setTextDecoration(0);
        setTextOutlineColor(null);
        setTextOutlineThickness(null);
        this.mRenderParam.setOpacity(Float.valueOf(1.0f));
        this.style = null;
        this.isDisplayed = Boolean.TRUE;
        this.isVisible = Boolean.TRUE;
        this.isShownBgWhenActive = Boolean.FALSE;
        this.isForcedDisplayMode = Boolean.FALSE;
    }

    public void merge(Style style, boolean z) {
        Style style2;
        Ref<Style> ref = this.style;
        if (ref != null && !ref.getId().equals(this.f140id) && (style2 = (Style) this.style.find(getRoot())) != null) {
            style2.merge(style, z);
        }
        this.rect.merge(style.rect);
        this.padding.merge(style.padding);
        DisplayAlign displayAlign = this.displayAlign;
        if (displayAlign != null) {
            style.displayAlign = displayAlign;
        }
        if (getOpacity() != null) {
            style.setOpacity(getOpacity());
        }
        Boolean bool = this.isDisplayed;
        if (bool != null) {
            style.isDisplayed = bool;
        }
        Boolean bool2 = this.isVisible;
        if (bool2 != null) {
            style.isVisible = bool2;
        }
        if (!z) {
            if (getBgColor() != null) {
                style.setBgColor(getBgColor());
            }
            Integer num = this.bgImageIndex;
            if (num != null) {
                style.bgImageIndex = num;
            }
            String str = this.bgImageHorizontal;
            if (str != null) {
                style.bgImageHorizontal = str;
            }
            String str2 = this.bgImageVertical;
            if (str2 != null) {
                style.bgImageVertical = str2;
            }
            Boolean bool3 = this.isShownBgWhenActive;
            if (bool3 != null) {
                style.isShownBgWhenActive = bool3;
            }
        }
        if (getFgColor() != null) {
            style.setFgColor(getFgColor());
        }
        getFont().merge(style.getFont());
        String str3 = this.lineHeight;
        if (str3 != null) {
            style.lineHeight = str3;
        }
        TextAlign textAlign = this.textAlign;
        if (textAlign != null) {
            style.textAlign = textAlign;
        }
        if (getTextDecoration() != null) {
            style.setTextDecoration(Integer.valueOf(TextDecoration.merge(style.getTextDecoration(), getTextDecoration())));
        }
        if (getTextOutlineColor() != null) {
            style.setTextOutlineColor(getTextOutlineColor());
        }
        if (getTextOutlineThickness() != null) {
            style.setTextOutlineThickness(getTextOutlineThickness());
        }
        Boolean bool4 = this.isWrapped;
        if (bool4 != null) {
            style.isWrapped = bool4;
        }
        Boolean bool5 = this.isOverflowHidden;
        if (bool5 != null) {
            style.isOverflowHidden = bool5;
        }
        Boolean bool6 = this.isForcedDisplayMode;
        if (bool6 != null) {
            style.isForcedDisplayMode = bool6;
        }
    }

    @Override // com.sonyericsson.album.video.player.subtitle.model.TimedTextItem
    protected void dump(int i) {
        dump("style", i);
        int i2 = i + 1;
        super.dump(i2);
        dump("bgColor=" + (getBgColor() != null ? Integer.toHexString(getBgColor().intValue()) : "null"), i2);
        dump("bgImageIndex=" + this.bgImageIndex, i2);
        dump("bgImageHorizontal=" + this.bgImageHorizontal, i2);
        dump("bgImageVertical=" + this.bgImageVertical, i2);
        dump("fgColor=" + (getFgColor() != null ? Integer.toHexString(getFgColor().intValue()) : "null"), i2);
        dump("opacity=" + getOpacity(), i2);
        dump("rect=(" + this.rect.f138x + "," + this.rect.f139y + UserSettingValueHolder.DELIMITER + this.rect.f137w + "," + this.rect.f136h + ")", i2);
        dump("padding.before=" + this.padding.before, i2);
        dump("padding.after=" + this.padding.after, i2);
        dump("padding.start=" + this.padding.start, i2);
        dump("padding.end=" + this.padding.end, i2);
        dump("fontFamily=" + getFont().family, i2);
        dump("fontSize=" + getFont().size, i2);
        dump("fontStyle=" + getFont().style, i2);
        dump("fontWeight=" + getFont().weight, i2);
        dump("lineHeight=" + this.lineHeight, i2);
        dump("displayAlign=" + this.displayAlign, i2);
        dump("textAlign=" + this.textAlign, i2);
        dump("isWrapped=" + this.isWrapped, i2);
        dump("isOverflowHidden=" + this.isOverflowHidden, i2);
        dump("textDecoration=" + (getTextDecoration() != null ? Integer.toHexString(getTextDecoration().intValue()) : "null"), i2);
        dump("textOutlineColor=" + getTextOutlineColor(), i2);
        dump("textOutlineThickness=" + getTextOutlineThickness(), i2);
        StringBuilder sb = new StringBuilder("style=");
        Ref<Style> ref = this.style;
        dump(sb.append(ref != null ? ref.getId() : "null").toString(), i2);
        dump("isDisplayed=" + this.isDisplayed, i2);
        dump("isVisible=" + this.isVisible, i2);
        dump("isShownBgWhenActive=" + this.isShownBgWhenActive, i2);
        dump("isForcedDisplayMode=" + this.isForcedDisplayMode, i2);
    }
}
