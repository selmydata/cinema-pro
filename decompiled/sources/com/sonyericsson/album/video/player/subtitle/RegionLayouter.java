package com.sonyericsson.album.video.player.subtitle;

import android.graphics.Paint;
import android.graphics.RectF;
import com.sonyericsson.album.video.player.subtitle.model.C0795Br;
import com.sonyericsson.album.video.player.subtitle.model.ContentText;
import com.sonyericsson.album.video.player.subtitle.model.DisplayAlign;
import com.sonyericsson.album.video.player.subtitle.model.NextChangedTimingFinder;
import com.sonyericsson.album.video.player.subtitle.model.Ref;
import com.sonyericsson.album.video.player.subtitle.model.Region;
import com.sonyericsson.album.video.player.subtitle.model.Style;
import com.sonyericsson.album.video.player.subtitle.model.StyleGetter;
import com.sonyericsson.album.video.player.subtitle.model.TextAlign;
import com.sonyericsson.album.video.player.subtitle.model.TimedTextContent;
import com.sonyericsson.album.video.player.subtitle.model.TimedTextContents;
import com.sonyericsson.album.video.player.subtitle.model.TimedTextItem;
import com.sonyericsson.album.video.player.subtitle.util.PaddingF;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValueHolder;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
class RegionLayouter {
    private final FontSizeGetter mFontSizeGetter;
    private final RendererInfoGetter mInfoGetter;
    private Map<Ref<Region>, RectF> mMovedRegionMap;
    private final StyleGetter mStyleGetter = new StyleGetter();
    private final NextChangedTimingFinder mTimingFinder = new NextChangedTimingFinder();
    private final Style mRegionStyle = new Style(null);
    private final RectF mRegionRect = new RectF();
    private final PaddingF mPadding = new PaddingF();
    private final List<ContentText> mPendingTexts = new ArrayList();
    private String mLastText = null;
    private Block mCurrentBlock = null;
    private Result mResult = null;

    public static class Result {
        private final Map<TimedTextItem, Block> mBlockMap = new HashMap();
        private final Map<TimedTextItem, List<TextInfo>> mTextMap = new HashMap();
        private int mNextRenderedPosition = -1;

        public Block getBlock(TimedTextItem timedTextItem) {
            return this.mBlockMap.get(timedTextItem);
        }

        public List<TextInfo> getLines(TimedTextItem timedTextItem) {
            return this.mTextMap.get(timedTextItem);
        }

        public int getNextRenderedPosition() {
            return this.mNextRenderedPosition;
        }

        public void clear() {
            this.mBlockMap.clear();
            this.mTextMap.clear();
            this.mNextRenderedPosition = -1;
        }
    }

    public static class Block {
        private final Block mParent;
        public final TextAlign textAlign;

        /* JADX INFO: renamed from: x */
        public float f122x = 0.0f;

        /* JADX INFO: renamed from: y */
        public float f123y = 0.0f;

        /* JADX INFO: renamed from: w */
        public float f121w = 0.0f;

        /* JADX INFO: renamed from: h */
        public float f120h = 0.0f;
        public List<Block> blocks = null;
        public List<Line> lines = null;

        public Block(Block block, TextAlign textAlign) {
            this.mParent = block;
            this.textAlign = textAlign;
        }

        public void calculate(float f, boolean z) {
            calculateBlocks(f, z);
            float f2 = f - this.f120h;
            if (f2 < 0.0f) {
                f2 = 0.0f;
            }
            calculateLines(f2, z);
        }

        private void calculateBlocks(float f, boolean z) {
            List<Block> list = this.blocks;
            if (list == null) {
                return;
            }
            for (Block block : list) {
                block.calculate(f, z);
                float f2 = this.f121w;
                float f3 = block.f121w;
                if (f2 < f3) {
                    this.f121w = f3;
                }
                this.f120h += block.f120h;
                f -= block.f120h;
                if (f < 0.0f) {
                    f = 0.0f;
                }
            }
        }

        private void calculateLines(float f, boolean z) {
            List<Line> list = this.lines;
            if (list == null) {
                return;
            }
            boolean z2 = false;
            for (Line line : list) {
                if (this.f121w < line.f125w) {
                    this.f121w = line.f125w;
                }
                if (line.f124h == 0.0f) {
                    line.f124h = line.mBrOnlyLineHeight;
                }
                if (!z2 && f < this.f120h + line.f124h) {
                    this.f120h = f;
                    z2 = true;
                }
                if (!z2) {
                    this.f120h += line.f124h;
                } else {
                    line.hidden = z;
                }
            }
        }
    }

    public static class Line {
        private final float mBrOnlyLineHeight;

        /* JADX INFO: renamed from: w */
        public float f125w = 0.0f;

        /* JADX INFO: renamed from: h */
        public float f124h = 0.0f;

        /* JADX INFO: renamed from: x */
        public float f126x = 0.0f;

        /* JADX INFO: renamed from: y */
        public float f127y = 0.0f;
        public float top = 0.0f;
        public TextAlign textAlign = TextAlign.Start;
        public boolean hidden = false;

        public Line(float f) {
            this.mBrOnlyLineHeight = f;
        }
    }

    public static class TextInfo {
        public final Line line;
        public final String text;

        /* JADX INFO: renamed from: x */
        public final float f128x;

        /* JADX INFO: renamed from: y */
        public final float f129y;

        public TextInfo(String str, float f, float f2, Line line) {
            this.text = str;
            this.f128x = f;
            this.f129y = f2;
            this.line = line;
        }
    }

    public RegionLayouter(RendererInfoGetter rendererInfoGetter) {
        this.mInfoGetter = rendererInfoGetter;
        this.mFontSizeGetter = new FontSizeGetter(rendererInfoGetter);
    }

    public void setMovedRegions(Map<Ref<Region>, RectF> map) {
        this.mMovedRegionMap = map;
    }

    public RectF getContainerRect(TimedTextContents timedTextContents) {
        this.mRegionStyle.setDefault();
        timedTextContents.mergeStyle(this.mRegionStyle, this.mInfoGetter.getRenderedPosition(), true);
        if (!timedTextContents.getTiming().isInRange(this.mInfoGetter.getRenderedPosition()) || !this.mRegionStyle.isDisplayed()) {
            clear();
            return null;
        }
        RectF rectF = new RectF();
        float f = this.mFontSizeGetter.get(timedTextContents);
        rectF.left = RendererUtil.getX(this.mRegionStyle.rect, f, this.mInfoGetter);
        rectF.top = RendererUtil.getY(this.mRegionStyle.rect, f, this.mInfoGetter);
        rectF.right = rectF.left + RendererUtil.getW(this.mRegionStyle.rect, f, this.mInfoGetter);
        rectF.bottom = rectF.top + RendererUtil.getH(this.mRegionStyle.rect, f, this.mInfoGetter);
        clear();
        return rectF;
    }

    public RectF calculate(TimedTextContents timedTextContents, Region region, Result result) {
        this.mResult = result;
        this.mRegionStyle.setDefault();
        timedTextContents.mergeStyle(this.mRegionStyle, this.mInfoGetter.getRenderedPosition(), true);
        if (!checkVisibility(timedTextContents, this.mRegionStyle)) {
            clear();
            return null;
        }
        float f = this.mFontSizeGetter.get(timedTextContents);
        Style style = this.mRegionStyle;
        Map<Ref<Region>, RectF> map = this.mMovedRegionMap;
        RectF rectF = map != null ? map.get(timedTextContents.regionRef) : null;
        if (rectF != null) {
            this.mRegionRect.set(rectF);
        } else {
            this.mRegionRect.left = RendererUtil.getX(style.rect, f, this.mInfoGetter);
            this.mRegionRect.top = RendererUtil.getY(style.rect, f, this.mInfoGetter);
            RectF rectF2 = this.mRegionRect;
            rectF2.right = rectF2.left + RendererUtil.getW(style.rect, f, this.mInfoGetter);
            RectF rectF3 = this.mRegionRect;
            rectF3.bottom = rectF3.top + RendererUtil.getH(style.rect, f, this.mInfoGetter);
        }
        this.mPadding.before = RendererUtil.getYLength(style.padding.before, f, this.mInfoGetter);
        this.mPadding.after = RendererUtil.getYLength(style.padding.after, f, this.mInfoGetter);
        this.mPadding.start = RendererUtil.getXLength(style.padding.start, f, this.mInfoGetter);
        this.mPadding.end = RendererUtil.getXLength(style.padding.end, f, this.mInfoGetter);
        Block blockPushBlock = pushBlock(timedTextContents);
        calculate(timedTextContents);
        popBlock();
        blockPushBlock.calculate(getRegionHeight(), style.isOverflowHidden());
        blockPushBlock.f122x = calculateLeftByTextAlign(blockPushBlock.textAlign, blockPushBlock.f121w);
        blockPushBlock.f123y = calculateTopByDisplayAlign(style.displayAlign, blockPushBlock.f120h);
        calculate(blockPushBlock, blockPushBlock.f123y);
        RectF rectF4 = new RectF(this.mRegionRect);
        clear();
        return rectF4;
    }

    private void calculate(Block block, float f) {
        if (block.blocks != null) {
            for (Block block2 : block.blocks) {
                block2.f122x = calculateLeftByTextAlign(block2.textAlign, block2.f121w);
                block2.f123y = f;
                calculate(block2, f);
                f += block2.f120h;
            }
        }
        if (block.lines != null) {
            for (Line line : block.lines) {
                line.f126x = calculateLeftByTextAlign(line.textAlign, line.f125w);
                line.f127y = f;
                f += line.f124h;
            }
        }
    }

    private float calculateTopByDisplayAlign(DisplayAlign displayAlign, float f) {
        int i = C07931.f118x35c565d9[displayAlign.ordinal()];
        if (i == 1) {
            return this.mRegionRect.top + this.mPadding.before + ((getRegionHeight() - f) / 2.0f);
        }
        if (i == 2) {
            return ((this.mRegionRect.top + this.mRegionRect.height()) - this.mPadding.after) - f;
        }
        return this.mRegionRect.top + this.mPadding.before;
    }

    /* JADX INFO: renamed from: com.sonyericsson.album.video.player.subtitle.RegionLayouter$1 */
    static /* synthetic */ class C07931 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonyericsson$album$video$player$subtitle$model$DisplayAlign */
        static final /* synthetic */ int[] f118x35c565d9;

        /* JADX INFO: renamed from: $SwitchMap$com$sonyericsson$album$video$player$subtitle$model$TextAlign */
        static final /* synthetic */ int[] f119x16ca6b22;

        static {
            int[] iArr = new int[TextAlign.values().length];
            f119x16ca6b22 = iArr;
            try {
                iArr[TextAlign.Center.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f119x16ca6b22[TextAlign.Right.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f119x16ca6b22[TextAlign.End.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f119x16ca6b22[TextAlign.Left.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f119x16ca6b22[TextAlign.Start.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            int[] iArr2 = new int[DisplayAlign.values().length];
            f118x35c565d9 = iArr2;
            try {
                iArr2[DisplayAlign.Center.ordinal()] = 1;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f118x35c565d9[DisplayAlign.After.ordinal()] = 2;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f118x35c565d9[DisplayAlign.Before.ordinal()] = 3;
            } catch (NoSuchFieldError unused8) {
            }
        }
    }

    private float calculateLeftByTextAlign(TextAlign textAlign, float f) {
        int i = C07931.f119x16ca6b22[textAlign.ordinal()];
        if (i == 1) {
            return this.mRegionRect.left + this.mPadding.start + ((getRegionWidth() - f) / 2.0f);
        }
        if (i == 2 || i == 3) {
            return ((this.mRegionRect.left + this.mRegionRect.width()) - this.mPadding.end) - f;
        }
        return this.mRegionRect.left + this.mPadding.start;
    }

    private void calculate(TimedTextContents timedTextContents) {
        for (TimedTextContent timedTextContent : timedTextContents.getChildren()) {
            if (timedTextContent instanceof TimedTextContents) {
                TimedTextContents timedTextContents2 = (TimedTextContents) timedTextContent;
                if (timedTextContents2.regionRef == null && checkVisibility(timedTextContents2, null)) {
                    if (!timedTextContents2.isSpan()) {
                        pushBlock(timedTextContents2);
                        calculate(timedTextContents2);
                        popBlock();
                    } else {
                        calculate(timedTextContents2);
                    }
                }
            } else if (timedTextContent instanceof ContentText) {
                addPendingText((ContentText) timedTextContent);
            } else if (timedTextContent instanceof C0795Br) {
                calculate((C0795Br) timedTextContent);
            }
        }
    }

    private void calculate(ContentText contentText, boolean z, boolean z2) {
        int i;
        Paint paint = this.mInfoGetter.getPaint();
        Style style = this.mStyleGetter.get(contentText, this.mInfoGetter.getRenderedPosition());
        float fontScale = this.mFontSizeGetter.get(contentText) * this.mInfoGetter.getFontScale();
        RendererUtil.setTextStyle(paint, style, fontScale);
        if (this.mInfoGetter.getCustomTypeface() != null) {
            paint.setTypeface(this.mInfoGetter.getCustomTypeface());
        }
        boolean z3 = (z || !isSpaceLast(this.mLastText)) ? z : true;
        TimedTextItem.Space space = contentText.getSpace();
        String[] text = RendererUtil.getText(contentText.text, space, z3, z2);
        float lineHeight = getLineHeight(style, fontScale, RendererUtil.getTextHeight(paint));
        if (getCurrentBlock().lines == null) {
            addLine(lineHeight);
        }
        int i2 = 0;
        while (i2 < text.length) {
            String strAddDividedTextInfo = text[i2];
            if (strAddDividedTextInfo.length() != 0) {
                if (style.isWrapped()) {
                    while (true) {
                        i = i2;
                        strAddDividedTextInfo = addDividedTextInfo(strAddDividedTextInfo, true, (TimedTextItem) contentText, style, fontScale, paint);
                        if (strAddDividedTextInfo != null) {
                            addLine(lineHeight);
                        }
                        if (strAddDividedTextInfo == null) {
                            break;
                        } else {
                            i2 = i;
                        }
                    }
                } else {
                    i = i2;
                    if (!this.mRegionStyle.isOverflowHidden()) {
                        addTextInfo(strAddDividedTextInfo, contentText, style, fontScale, paint);
                    } else {
                        addDividedTextInfo(strAddDividedTextInfo, false, (TimedTextItem) contentText, style, fontScale, paint);
                    }
                }
            } else {
                i = i2;
                if (space == TimedTextItem.Space.Preserve) {
                    addTextInfo(strAddDividedTextInfo, contentText, style, fontScale, paint);
                }
            }
            int i3 = i;
            if (i3 < text.length - 1) {
                addLine(lineHeight);
            }
            i2 = i3 + 1;
        }
    }

    private void calculate(C0795Br c0795Br) {
        Style style = this.mStyleGetter.get(c0795Br, this.mInfoGetter.getRenderedPosition());
        if (checkVisibility(c0795Br, style)) {
            releasePendingTexts();
            Paint paint = this.mInfoGetter.getPaint();
            float fontScale = this.mFontSizeGetter.get(c0795Br) * this.mInfoGetter.getFontScale();
            RendererUtil.setTextStyle(paint, style, fontScale);
            if (this.mInfoGetter.getCustomTypeface() != null) {
                paint.setTypeface(this.mInfoGetter.getCustomTypeface());
            }
            addLine(getLineHeight(style, fontScale, RendererUtil.getTextHeight(paint)));
        }
    }

    private void addPendingText(ContentText contentText) {
        if (checkVisibility(contentText, null)) {
            if (!this.mPendingTexts.isEmpty() || contentText.hasCharacter()) {
                this.mPendingTexts.add(contentText);
            }
        }
    }

    private void releasePendingTexts() {
        List<ContentText> list = this.mPendingTexts;
        ListIterator<ContentText> listIterator = list.listIterator(list.size());
        while (listIterator.hasPrevious() && !listIterator.previous().hasCharacter()) {
            listIterator.remove();
        }
        Iterator<ContentText> it = this.mPendingTexts.iterator();
        boolean z = true;
        while (it.hasNext()) {
            calculate(it.next(), z, !it.hasNext());
            z = false;
        }
        this.mPendingTexts.clear();
    }

    private boolean checkVisibility(TimedTextContent timedTextContent, Style style) {
        int renderedPosition = this.mInfoGetter.getRenderedPosition();
        updateNextRenderedPosition(this.mTimingFinder.find(timedTextContent, renderedPosition), this.mResult);
        if (!timedTextContent.getTiming().isInRange(renderedPosition)) {
            return false;
        }
        if (style == null) {
            style = this.mStyleGetter.get(timedTextContent, renderedPosition);
        }
        return style.isDisplayed();
    }

    boolean checkVisibility(Region region, Style style, Result result) {
        int renderedPosition = this.mInfoGetter.getRenderedPosition();
        updateNextRenderedPosition(this.mTimingFinder.find(region, renderedPosition), result);
        if (region.getTiming().isInRange(renderedPosition)) {
            return style.isDisplayed();
        }
        return false;
    }

    private static void updateNextRenderedPosition(int i, Result result) {
        if (i != -1) {
            if (result.mNextRenderedPosition == -1 || i < result.mNextRenderedPosition) {
                result.mNextRenderedPosition = i;
            }
        }
    }

    private String addDividedTextInfo(String str, boolean z, TimedTextItem timedTextItem, Style style, float f, Paint paint) {
        float textScaleX = paint.getTextScaleX();
        float textSize = paint.getTextSize();
        paint.setTextSize(f);
        int iMin = Math.min(paint.breakText(str, true, getRemainedWidth(), null), str.length());
        paint.setTextSize(textSize);
        paint.setTextScaleX(textScaleX);
        if (iMin == 0) {
            return null;
        }
        if (iMin == str.length()) {
            addTextInfo(str, timedTextItem, style, f, paint);
            return null;
        }
        if (!z) {
            addTextInfo(str.substring(0, iMin), timedTextItem, style, f, paint);
            return null;
        }
        return addDividedTextInfo(str, iMin, timedTextItem, style, f, paint);
    }

    private String addDividedTextInfo(String str, int i, TimedTextItem timedTextItem, Style style, float f, Paint paint) {
        String str2;
        int i2;
        String strSubstring;
        int iLastIndexOf = str.lastIndexOf(" ", i);
        if (iLastIndexOf != -1) {
            i2 = iLastIndexOf + 1;
            strSubstring = str.substring(0, iLastIndexOf);
        } else {
            int i3 = i;
            do {
                i3--;
                if (i3 <= 0) {
                    if (getRemainedWidth() != getRegionWidth()) {
                        return str;
                    }
                    addTextInfo(str.substring(0, i), timedTextItem, style, f, paint);
                    return str.substring(i);
                }
                str2 = str.substring(0, i3) + UserSettingValueHolder.DELIMITER;
            } while (str2.length() != paint.breakText(str2, true, getRemainedWidth(), null));
            i2 = i3;
            strSubstring = str2;
        }
        addTextInfo(strSubstring, timedTextItem, style, f, paint);
        if (i2 < str.length()) {
            return str.substring(i2);
        }
        return null;
    }

    private void addTextInfo(String str, TimedTextItem timedTextItem, Style style, float f, Paint paint) {
        Line currentLine = getCurrentLine();
        addTextInfo(timedTextItem, new TextInfo(str, currentLine.f125w, 0.0f, currentLine));
        RendererUtil.Size textSize = RendererUtil.getTextSize(str, paint);
        float lineHeight = getLineHeight(style, f, textSize.f130h);
        currentLine.f125w += textSize.f131w;
        if (currentLine.f124h < lineHeight) {
            currentLine.f124h = lineHeight;
        }
        float f2 = paint.getFontMetrics().top;
        if (currentLine.top > f2) {
            currentLine.top = f2;
        }
        currentLine.textAlign = style.textAlign;
    }

    private void addTextInfo(TimedTextItem timedTextItem, TextInfo textInfo) {
        List arrayList = (List) this.mResult.mTextMap.get(timedTextItem);
        if (arrayList == null) {
            arrayList = new ArrayList();
            this.mResult.mTextMap.put(timedTextItem, arrayList);
        }
        arrayList.add(textInfo);
        this.mLastText = textInfo.text;
    }

    private float getLineHeight(Style style, float f, float f2) {
        return style.lineHeight != null ? RendererUtil.getFontLength(style.lineHeight, f2, this.mInfoGetter) : f2;
    }

    private Block pushBlock(TimedTextContents timedTextContents) {
        releasePendingTexts();
        Style style = this.mStyleGetter.get(timedTextContents, this.mInfoGetter.getRenderedPosition());
        Block currentBlock = getCurrentBlock();
        this.mCurrentBlock = new Block(currentBlock, style.textAlign);
        if (currentBlock != null) {
            if (currentBlock.blocks == null) {
                currentBlock.blocks = new ArrayList();
            }
            currentBlock.blocks.add(this.mCurrentBlock);
        }
        this.mLastText = null;
        this.mResult.mBlockMap.put(timedTextContents, this.mCurrentBlock);
        return this.mCurrentBlock;
    }

    private void popBlock() {
        releasePendingTexts();
        this.mCurrentBlock = this.mCurrentBlock.mParent;
        this.mLastText = null;
    }

    private Block getCurrentBlock() {
        return this.mCurrentBlock;
    }

    private void addLine(float f) {
        Block currentBlock = getCurrentBlock();
        if (currentBlock.lines == null) {
            currentBlock.lines = new ArrayList();
        }
        currentBlock.lines.add(new Line(f));
        this.mLastText = null;
    }

    private Line getCurrentLine() {
        List<Line> list = getCurrentBlock().lines;
        return list.listIterator(list.size()).previous();
    }

    private float getRemainedWidth() {
        return getRegionWidth() - getCurrentLine().f125w;
    }

    private float getRegionWidth() {
        return (this.mRegionRect.width() - this.mPadding.start) - this.mPadding.end;
    }

    private float getRegionHeight() {
        return (this.mRegionRect.height() - this.mPadding.before) - this.mPadding.after;
    }

    private boolean isSpaceLast(String str) {
        if (str == null || str.length() == 0) {
            return false;
        }
        char cCharAt = str.charAt(str.length() - 1);
        return cCharAt == ' ' || cCharAt == '\n';
    }

    private void clear() {
        this.mRegionStyle.setDefault();
        this.mRegionRect.setEmpty();
        this.mPadding.setEmpty();
        this.mResult = null;
        this.mCurrentBlock = null;
        this.mLastText = null;
        this.mPendingTexts.clear();
    }
}
