package com.sonyericsson.album.video.widget;

import android.content.Context;
import android.graphics.Rect;
import android.view.View;
import android.widget.Toast;

/* JADX INFO: loaded from: classes.dex */
public class ActionMenuItemViewOnLongClickListener implements View.OnLongClickListener {
    private final String mText;

    public ActionMenuItemViewOnLongClickListener(String str) {
        this.mText = str;
    }

    @Override // android.view.View.OnLongClickListener
    public boolean onLongClick(View view) {
        int[] iArr = new int[2];
        Rect rect = new Rect();
        view.getLocationOnScreen(iArr);
        view.getWindowVisibleDisplayFrame(rect);
        Context context = view.getContext();
        int width = view.getWidth();
        int height = view.getHeight();
        int i = iArr[1] + (height / 2);
        int i2 = iArr[0] + (width / 2);
        if (view.getLayoutDirection() == 0) {
            i2 = context.getResources().getDisplayMetrics().widthPixels - i2;
        }
        Toast toastMakeText = Toast.makeText(context, this.mText, 0);
        if (i < rect.height()) {
            toastMakeText.setGravity(8388661, i2, height);
        } else {
            toastMakeText.setGravity(81, 0, height);
        }
        toastMakeText.show();
        return true;
    }
}
