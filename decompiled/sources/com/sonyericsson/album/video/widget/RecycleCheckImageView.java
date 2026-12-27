package com.sonyericsson.album.video.widget;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import androidx.appcompat.widget.AppCompatImageView;

/* JADX INFO: loaded from: classes.dex */
public class RecycleCheckImageView extends AppCompatImageView {
    public RecycleCheckImageView(Context context) {
        super(context);
    }

    public RecycleCheckImageView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public RecycleCheckImageView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    @Override // android.widget.ImageView, android.view.View
    public void onDetachedFromWindow() {
        unloadRecycledBitmap();
        super.onDetachedFromWindow();
    }

    @Override // android.view.View
    public void draw(Canvas canvas) {
        unloadRecycledBitmap();
        super.draw(canvas);
    }

    private void unloadRecycledBitmap() {
        Drawable drawable = getDrawable();
        if (drawable == null || !(drawable instanceof BitmapDrawable)) {
            return;
        }
        Bitmap bitmap = ((BitmapDrawable) drawable).getBitmap();
        if (bitmap == null || bitmap.isRecycled()) {
            setImageDrawable(null);
        }
    }
}
