package com.sonyericsson.album.video.player.subtitle;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.text.Html;
import android.view.View;
import android.view.ViewGroup;
import com.sonyericsson.album.video.common.SubtitleConstants;

/* JADX INFO: loaded from: classes.dex */
class TextRendererBase {
    protected static final ViewGroup.LayoutParams LAYOUT_PARAMS = new ViewGroup.LayoutParams(-2, -2);
    private static final String SERVICE_MARK_CODE = "℠";
    private static final String SERVICE_MARK_STRING = "<SMALL><SMALL><SMALL><SMALL><SUP>SM</SUP></SMALL></SMALL></SMALL></SMALL>";
    private static final float TEXT_RIGHT_MERGIN_RATE = 0.1f;
    private final OutlineTextView mTextView;

    TextRendererBase(Context context) {
        if (context == null) {
            throw new IllegalArgumentException("Context must not be null.");
        }
        OutlineTextView outlineTextView = new OutlineTextView(context);
        this.mTextView = outlineTextView;
        outlineTextView.setLayoutParams(LAYOUT_PARAMS);
        outlineTextView.setDrawingCacheEnabled(true);
    }

    void clear() {
        this.mTextView.setText((CharSequence) null);
        this.mTextView.setTextColor(0);
        this.mTextView.setTextSize(0.0f);
        this.mTextView.setTypeface(null);
        this.mTextView.setBackgroundColor(0);
        this.mTextView.setShadowLayer(0.0f, 0.0f, 0.0f, 0);
        this.mTextView.getPaint().setUnderlineText(false);
        this.mTextView.getPaint().setStrikeThruText(false);
    }

    void setText(String str) {
        int iIndexOf = str.indexOf(SERVICE_MARK_CODE);
        if (iIndexOf >= 0) {
            setTextWithServiceMark(str, iIndexOf);
        } else {
            this.mTextView.setText(str);
        }
    }

    void setTextColor(int i) {
        this.mTextView.setTextColor(i);
    }

    void setTextSize(float f) {
        this.mTextView.setTextSize(0, f);
    }

    void setTypeface(Typeface typeface, int i) {
        this.mTextView.setTypeface(typeface, i);
    }

    /* JADX INFO: renamed from: com.sonyericsson.album.video.player.subtitle.TextRendererBase$1 */
    static /* synthetic */ class C07941 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonyericsson$album$video$common$SubtitleConstants$EdgeType */
        static final /* synthetic */ int[] f133xcd78e4eb;

        static {
            int[] iArr = new int[SubtitleConstants.EdgeType.values().length];
            f133xcd78e4eb = iArr;
            try {
                iArr[SubtitleConstants.EdgeType.RIGHT_SHADOW.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f133xcd78e4eb[SubtitleConstants.EdgeType.RAISED.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f133xcd78e4eb[SubtitleConstants.EdgeType.DEPRESSED.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f133xcd78e4eb[SubtitleConstants.EdgeType.UNIFORM.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f133xcd78e4eb[SubtitleConstants.EdgeType.NONE.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
        }
    }

    void setEdgeType(SubtitleConstants.EdgeType edgeType, int i) {
        float textSize = this.mTextView.getTextSize();
        int i2 = C07941.f133xcd78e4eb[edgeType.ordinal()];
        if (i2 == 1) {
            this.mTextView.setOutlineEnable(false);
            float f = textSize * 0.1f;
            this.mTextView.setShadowLayer(5.0f, f, f, i);
            return;
        }
        if (i2 == 2) {
            this.mTextView.setOutlineEnable(false);
            float f2 = textSize * (-0.05f);
            this.mTextView.setShadowLayer(0.1f, f2, f2, i);
        } else if (i2 == 3) {
            this.mTextView.setOutlineEnable(false);
            float f3 = textSize * 0.05f;
            this.mTextView.setShadowLayer(0.1f, f3, f3, i);
        } else if (i2 == 4) {
            this.mTextView.setOutlineEnable(true);
            this.mTextView.setOutlineParam(textSize * 0.08f, i);
        } else {
            if (i2 != 5) {
                return;
            }
            this.mTextView.setOutlineEnable(false);
            this.mTextView.setShadowLayer(0.0f, 0.0f, 0.0f, 0);
        }
    }

    void setBackgroundColor(int i) {
        this.mTextView.setBackgroundColor(i);
    }

    void setUnderlineText(boolean z) {
        this.mTextView.getPaint().setUnderlineText(z);
    }

    void setStrikeThruText(boolean z) {
        this.mTextView.getPaint().setStrikeThruText(z);
    }

    void render(Canvas canvas, float f, float f2, Paint paint) {
        this.mTextView.measure(View.MeasureSpec.makeMeasureSpec(0, 0), View.MeasureSpec.makeMeasureSpec(0, 0));
        int textSize = (int) (this.mTextView.getTextSize() * 0.1f);
        OutlineTextView outlineTextView = this.mTextView;
        outlineTextView.layout(0, 0, outlineTextView.getMeasuredWidth() + textSize, this.mTextView.getMeasuredHeight());
        Bitmap drawingCache = this.mTextView.getDrawingCache();
        if (drawingCache == null || drawingCache.isRecycled()) {
            return;
        }
        canvas.drawBitmap(drawingCache, f, f2, paint);
        this.mTextView.destroyDrawingCache();
    }

    protected OutlineTextView getOutlineTextView() {
        return this.mTextView;
    }

    private void setTextWithServiceMark(String str, int i) {
        int i2 = 0;
        while (i >= 0) {
            this.mTextView.setText(str.substring(i2, i));
            this.mTextView.append(Html.fromHtml(SERVICE_MARK_STRING));
            i2 = i + 1;
            i = str.indexOf(SERVICE_MARK_CODE, i2);
        }
        if (i2 < str.length()) {
            this.mTextView.append(str.substring(i2, str.length()));
        }
    }
}
