package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.MotionEvent;
import androidx.appcompat.widget.AppCompatSeekBar;
import androidx.core.app.NotificationCompat;
import com.sonymobile.cinemapro.C1007R;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: DragOnlyseekBar.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0007\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B%\b\u0007\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0007¢\u0006\u0002\u0010\bJ\u0012\u0010\u0018\u001a\u00020\n2\b\u0010\u0019\u001a\u0004\u0018\u00010\u001aH\u0017R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010\u000e\u001a\u00020\u0007X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000f\u0010\u0010\"\u0004\b\u0011\u0010\u0012R\u001a\u0010\u0013\u001a\u00020\u0007X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0014\u0010\u0010\"\u0004\b\u0015\u0010\u0012R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u001b"}, m89d2 = {"Lcom/sonymobile/cinemapro/view/widget/DragOnlySeekBar;", "Landroidx/appcompat/widget/AppCompatSeekBar;", "context", "Landroid/content/Context;", "attrs", "Landroid/util/AttributeSet;", "defStyleAttr", "", "(Landroid/content/Context;Landroid/util/AttributeSet;I)V", "hitThumb", "", "offsetX", "", "offsetY", "thumbMargin_x", "getThumbMargin_x", "()I", "setThumbMargin_x", "(I)V", "thumbMargin_y", "getThumbMargin_y", "setThumbMargin_y", "tmpRect", "Landroid/graphics/Rect;", "onTouchEvent", NotificationCompat.CATEGORY_EVENT, "Landroid/view/MotionEvent;", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class DragOnlySeekBar extends AppCompatSeekBar {
    private boolean hitThumb;
    private float offsetX;
    private float offsetY;
    private int thumbMargin_x;
    private int thumbMargin_y;
    private final Rect tmpRect;

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public DragOnlySeekBar(Context context) {
        this(context, null, 0, 6, null);
        Intrinsics.checkNotNullParameter(context, "context");
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public DragOnlySeekBar(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0, 4, null);
        Intrinsics.checkNotNullParameter(context, "context");
    }

    public /* synthetic */ DragOnlySeekBar(Context context, AttributeSet attributeSet, int i, int i2, DefaultConstructorMarker defaultConstructorMarker) {
        this(context, (i2 & 2) != 0 ? null : attributeSet, (i2 & 4) != 0 ? C1007R.attr.seekBarStyle : i);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DragOnlySeekBar(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        Intrinsics.checkNotNullParameter(context, "context");
        this.tmpRect = new Rect();
    }

    public final int getThumbMargin_x() {
        return this.thumbMargin_x;
    }

    public final void setThumbMargin_x(int i) {
        this.thumbMargin_x = i;
    }

    public final int getThumbMargin_y() {
        return this.thumbMargin_y;
    }

    public final void setThumbMargin_y(int i) {
        this.thumbMargin_y = i;
    }

    @Override // android.widget.AbsSeekBar, android.view.View
    public boolean onTouchEvent(MotionEvent event) {
        if (!isEnabled()) {
            return false;
        }
        Integer numValueOf = event != null ? Integer.valueOf(event.getAction()) : null;
        if (numValueOf != null && numValueOf.intValue() == 0) {
            getThumb().copyBounds(this.tmpRect);
            this.offsetX = this.tmpRect.centerX() - event.getX();
            this.offsetY = this.tmpRect.centerY() - event.getY();
            this.tmpRect.top -= this.thumbMargin_y;
            this.tmpRect.left -= this.thumbMargin_x;
            this.tmpRect.right += this.thumbMargin_x;
            this.tmpRect.bottom += this.thumbMargin_y;
            boolean zContains = this.tmpRect.contains((int) event.getX(), (int) event.getY());
            this.hitThumb = zContains;
            if (zContains) {
                event.offsetLocation(this.offsetX, this.offsetY);
                super.onTouchEvent(event);
            }
        } else if (numValueOf != null && numValueOf.intValue() == 1) {
            if (this.hitThumb) {
                this.hitThumb = false;
                event.offsetLocation(this.offsetX, this.offsetY);
                super.onTouchEvent(event);
            }
        } else if (this.hitThumb) {
            if (event != null) {
                event.offsetLocation(this.offsetX, this.offsetY);
            }
            super.onTouchEvent(event);
        }
        return true;
    }
}
