package com.sonyericsson.album.video.player.subtitle;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import com.sonyericsson.album.video.common.SubtitleConstants;
import com.sonyericsson.album.video.player.subtitle.model.ParsedRect;
import com.sonyericsson.album.video.player.subtitle.model.Style;
import com.sonyericsson.album.video.player.subtitle.model.TextDecoration;
import com.sonyericsson.album.video.player.subtitle.model.TimedTextItem;
import com.sonyericsson.album.video.player.subtitle.util.ColorUtil;
import com.sonyericsson.album.video.player.subtitle.util.FormatUtil;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValueHolder;

/* JADX INFO: loaded from: classes.dex */
class RendererUtil {
    private static final int ALPHA_BIT_SHIFT = 24;
    private static final int ALPHA_MASK = -16777216;
    private static final int RGB_MASK = 16777215;
    private static final float THICKNESS_THRESHOLD = 0.001f;

    public static class Size {

        /* JADX INFO: renamed from: w */
        public float f131w = 0.0f;

        /* JADX INFO: renamed from: h */
        public float f130h = 0.0f;
    }

    public static float calcFontSize(int i, int i2, int i3, int i4, int i5) {
        if (i3 == 0 || i5 == 0) {
            return 0.0f;
        }
        return i * i4 < i2 * i3 ? (i4 * i) / (i3 * i5) : i2 / i5;
    }

    public static RectF drawRect(Canvas canvas, float f, float f2, float f3, float f4, Paint paint) {
        RectF rectF = new RectF(f, f2, f3 + f, f4 + f2);
        canvas.drawRect(rectF, paint);
        return rectF;
    }

    public static Size drawText(Canvas canvas, RenderItem renderItem, TextRenderer textRenderer, RendererInfoGetter rendererInfoGetter, Paint paint) {
        if (canvas == null || renderItem == null || textRenderer == null || rendererInfoGetter == null || paint == null) {
            throw new IllegalArgumentException("Parameters cannot be null!");
        }
        drawColorText(canvas, renderItem, textRenderer, rendererInfoGetter, paint);
        Size size = new Size();
        getTextSize(renderItem.getText(), paint, size);
        return size;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x004e  */
    /* JADX WARN: Code duplicated, block: B:31:0x0098  */
    private static void drawColorText(Canvas canvas, RenderItem renderItem, TextRenderer textRenderer, RendererInfoGetter rendererInfoGetter, Paint paint) {
        int i;
        int i2;
        int i3;
        int i4;
        Style.RenderParams renderParams = renderItem.getRenderParams();
        int i5 = 0;
        if (SubtitleConstants.Color.NONE.equals(rendererInfoGetter.getFgColor())) {
            i = 0;
        } else if (rendererInfoGetter.getFgColor() != null) {
            int i6 = rendererInfoGetter.getFgColor().mValue & 16777215;
            if (rendererInfoGetter.getFgOpacity() != null) {
                i4 = rendererInfoGetter.getFgOpacity().mValue;
            } else {
                i4 = SubtitleConstants.Opacity.SOLID.mValue;
            }
            i = i6 | (i4 << 24);
        } else if (renderParams.getFgColor() != null) {
            i = ColorUtil.get(renderParams.getFgColor().intValue(), renderParams.getOpacity());
        } else {
            i = 0;
        }
        if (i == 0) {
            return;
        }
        if (SubtitleConstants.Color.NONE.equals(rendererInfoGetter.getBgColor())) {
            i2 = 0;
        } else if (rendererInfoGetter.getBgColor() != null) {
            int i7 = 16777215 & rendererInfoGetter.getBgColor().mValue;
            if (rendererInfoGetter.getBgOpacity() != null) {
                i3 = rendererInfoGetter.getBgOpacity().mValue;
            } else {
                i3 = SubtitleConstants.Opacity.SOLID.mValue;
            }
            i2 = i7 | (i3 << 24);
        } else if (renderParams.getBgColor() != null) {
            i2 = ColorUtil.get(renderParams.getBgColor().intValue(), renderParams.getOpacity());
        } else {
            i2 = 0;
        }
        SubtitleConstants.EdgeType edgeType = rendererInfoGetter.getEdgeType();
        if (edgeType != SubtitleConstants.EdgeType.NONE && rendererInfoGetter.getEdgeColor() != null) {
            i5 = rendererInfoGetter.getEdgeColor().mValue | (-16777216);
        } else if (renderParams.getTextOutlineThickness() != null && getFontLength(renderParams.getTextOutlineThickness(), renderParams.getFontSize(), rendererInfoGetter) >= THICKNESS_THRESHOLD) {
            i5 = ColorUtil.get(renderParams.getTextOutlineColor().intValue(), renderParams.getOpacity());
            edgeType = SubtitleConstants.EdgeType.UNIFORM;
        }
        textRenderer.clear();
        textRenderer.setText(renderItem.getText());
        textRenderer.setTextColor(i);
        textRenderer.setTextSize(renderParams.getFontSize());
        Typeface customTypeface = rendererInfoGetter.getCustomTypeface();
        if (customTypeface != null) {
            textRenderer.setTypeface(customTypeface, renderParams.getFont().getTypefaceStyle());
        } else {
            textRenderer.setTypeface(renderParams.getFont().getTypeface(), renderParams.getFont().getTypefaceStyle());
        }
        textRenderer.setEdgeType(edgeType, i5);
        textRenderer.setBackgroundColor(i2);
        if (renderParams.getTextDecoration() != null) {
            textRenderer.setUnderlineText(TextDecoration.hasUnderline(renderParams.getTextDecoration().intValue()));
            textRenderer.setStrikeThruText(TextDecoration.hasLineThrough(renderParams.getTextDecoration().intValue()));
        }
        textRenderer.render(canvas, renderItem.getRect().left, renderItem.getRect().top, paint);
    }

    public static void getTextSize(String str, Paint paint, Size size) {
        size.f131w = paint.measureText(str);
        size.f130h = getTextHeight(paint);
    }

    public static Size getTextSize(String str, Paint paint) {
        Size size = new Size();
        getTextSize(str, paint, size);
        return size;
    }

    public static float getTextHeight(Paint paint) {
        Paint.FontMetrics fontMetrics = paint.getFontMetrics();
        return (-fontMetrics.top) + fontMetrics.bottom;
    }

    public static String[] getText(String str, TimedTextItem.Space space, boolean z, boolean z2) {
        if (space == TimedTextItem.Space.Preserve) {
            if (str.indexOf("\n") != -1) {
                return str.split("\n");
            }
            return new String[]{str};
        }
        String strReplaceAll = str.replaceAll("[\n| ]+", " ");
        int length = strReplaceAll.length();
        int i = 0;
        if (z && strReplaceAll.length() > 0 && strReplaceAll.charAt(0) == ' ') {
            i = 1;
        }
        if (z2 && strReplaceAll.length() > 0 && strReplaceAll.charAt(strReplaceAll.length() - 1) == ' ') {
            length = strReplaceAll.length() - 1;
        }
        if (i != 0 || length != strReplaceAll.length()) {
            strReplaceAll = strReplaceAll.substring(i, length);
        }
        return new String[]{strReplaceAll};
    }

    public static float getXLength(String str, float f, RendererInfoGetter rendererInfoGetter) {
        return FormatUtil.getLength(str, (int) rendererInfoGetter.getRootWidth(), rendererInfoGetter.getRenderedWidth(), rendererInfoGetter.getContentWidth(), rendererInfoGetter.getCellResolutionColumn(), f, rendererInfoGetter.getContentWidth(), true);
    }

    public static float getYLength(String str, float f, RendererInfoGetter rendererInfoGetter) {
        return FormatUtil.getLength(str, (int) rendererInfoGetter.getRootHeight(), rendererInfoGetter.getRenderedHeight(), rendererInfoGetter.getContentHeight(), rendererInfoGetter.getCellResolutionRow(), f, rendererInfoGetter.getContentHeight(), true);
    }

    public static float getFontLength(String str, float f, RendererInfoGetter rendererInfoGetter) {
        int i;
        int i2;
        int renderedWidth = rendererInfoGetter.getRenderedWidth();
        int contentWidth = rendererInfoGetter.getContentWidth();
        int renderedHeight = rendererInfoGetter.getRenderedHeight();
        int contentHeight = rendererInfoGetter.getContentHeight();
        if (renderedWidth * contentHeight < renderedHeight * contentWidth) {
            i = renderedWidth;
            i2 = contentWidth;
        } else {
            i = renderedHeight;
            i2 = contentHeight;
        }
        return FormatUtil.getLength(str, (int) rendererInfoGetter.getRootHeight(), i, i2, rendererInfoGetter.getCellResolutionRow(), f, f, false);
    }

    public static Float getPixelLength(String str, int i, int i2) {
        int iIndexOf;
        Float f;
        if (str == null || i2 == 0 || (iIndexOf = str.indexOf("px")) == -1 || (f = FormatUtil.getFloat(str.substring(0, iIndexOf))) == null) {
            return null;
        }
        return Float.valueOf((f.floatValue() * i) / i2);
    }

    public static Float getPercentage(String str) {
        int iIndexOf;
        if (str == null || (iIndexOf = str.indexOf(UserSettingValueHolder.REPLACEMENT_MINUS)) == -1) {
            return null;
        }
        return FormatUtil.getFloat(str.substring(0, iIndexOf));
    }

    public static float getX(ParsedRect parsedRect, float f, RendererInfoGetter rendererInfoGetter) {
        if (parsedRect.f138x != null) {
            return getXLength(parsedRect.f138x, f, rendererInfoGetter);
        }
        return 0.0f;
    }

    public static float getY(ParsedRect parsedRect, float f, RendererInfoGetter rendererInfoGetter) {
        if (parsedRect.f139y != null) {
            return getYLength(parsedRect.f139y, f, rendererInfoGetter);
        }
        return 0.0f;
    }

    public static float getW(ParsedRect parsedRect, float f, RendererInfoGetter rendererInfoGetter) {
        return parsedRect.f137w != null ? getXLength(parsedRect.f137w, f, rendererInfoGetter) : rendererInfoGetter.getRootWidth();
    }

    public static float getH(ParsedRect parsedRect, float f, RendererInfoGetter rendererInfoGetter) {
        return parsedRect.f136h != null ? getYLength(parsedRect.f136h, f, rendererInfoGetter) : rendererInfoGetter.getRootHeight();
    }

    public static void setTextStyle(Paint paint, Style style, float f) {
        paint.setTypeface(style.getFont().getTypeface());
        int typefaceStyle = style.getFont().getTypefaceStyle();
        paint.setFakeBoldText((typefaceStyle & 1) != 0);
        paint.setTextSkewX((typefaceStyle & 2) != 0 ? -0.25f : 0.0f);
        paint.setTextSize(f);
        if (style.getFgColor() != null) {
            paint.setColor(ColorUtil.get(style.getFgColor().intValue(), style.getOpacity()));
        }
        paint.setUnderlineText(TextDecoration.hasUnderline(style.getTextDecoration().intValue()));
        paint.setStrikeThruText(TextDecoration.hasLineThrough(style.getTextDecoration().intValue()));
        paint.setStyle(Paint.Style.FILL);
        paint.setStrokeWidth(0.0f);
    }

    private RendererUtil() {
    }
}
