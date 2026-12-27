package com.sonymobile.album.cinema.common.widget;

import android.content.Context;
import android.graphics.Rect;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import com.sonymobile.album.cinema.common.view.Dimensions;

/* JADX INFO: loaded from: classes.dex */
public class GridOffsetItemDecoration extends OffsetItemDecoration {
    private static final float DEFAULT_OFFSET_DP = 2.0f;
    private int mSpanCount;

    public GridOffsetItemDecoration(Context context, int i) {
        super(context);
        this.mSpanCount = i;
        super.setOrientation(1);
        makeDefault(context);
    }

    private void makeDefault(Context context) {
        Dimensions.initialize(context);
        int iM72dp = Dimensions.m72dp(2.0f);
        setItemOffset(iM72dp, iM72dp);
    }

    public void setFirstColumnOffset(int i) {
        super.setHeaderOffset(i);
    }

    public void setLastColumnOffset(int i) {
        super.setFooterOffset(i);
    }

    @Override // com.sonymobile.album.cinema.common.widget.OffsetItemDecoration
    public void setOrientation(int i) {
        throw new UnsupportedOperationException();
    }

    @Override // com.sonymobile.album.cinema.common.widget.OffsetItemDecoration, androidx.recyclerview.widget.RecyclerView.ItemDecoration
    public void getItemOffsets(Rect rect, View view, RecyclerView recyclerView, RecyclerView.State state) {
        int childAdapterPosition = recyclerView.getChildAdapterPosition(view);
        int i = childAdapterPosition % this.mSpanCount;
        int i2 = (this.mItemHorizontalOffset * i) / this.mSpanCount;
        int i3 = this.mItemHorizontalOffset - (((i + 1) * this.mItemHorizontalOffset) / this.mSpanCount);
        if (recyclerView.getLayoutDirection() != 1) {
            rect.left = i2;
            rect.right = i3;
        } else {
            rect.left = i3;
            rect.right = i2;
        }
        if (childAdapterPosition < this.mSpanCount) {
            rect.top = this.mHeaderItemOffset;
            return;
        }
        rect.top = this.mItemVerticalOffset;
        if (childAdapterPosition >= state.getItemCount() - this.mSpanCount) {
            rect.bottom = this.mFooterItemOffset;
        }
    }
}
