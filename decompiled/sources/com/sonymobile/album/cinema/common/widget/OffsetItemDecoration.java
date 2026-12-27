package com.sonymobile.album.cinema.common.widget;

import android.content.Context;
import android.graphics.Rect;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import com.sonymobile.album.cinema.common.view.Dimensions;

/* JADX INFO: loaded from: classes.dex */
public class OffsetItemDecoration extends RecyclerView.ItemDecoration {
    public static final float DEFAULT_OFFSET_DP = 2.0f;
    public static final int HORIZONTAL = 0;
    public static final int VERTICAL = 1;
    protected int mFooterItemOffset;
    protected int mHeaderItemOffset;
    protected int mItemHorizontalOffset;
    protected int mItemVerticalOffset;
    protected int mOrientation;

    public OffsetItemDecoration(Context context) {
    }

    public OffsetItemDecoration(Context context, int i) {
        this(context);
        setOrientation(i);
        makeDefault();
    }

    private void makeDefault() {
        int iM72dp = Dimensions.m72dp(2.0f);
        int i = this.mOrientation;
        if (i == 1) {
            setItemOffset(0, iM72dp);
        } else if (i == 0) {
            setItemOffset(iM72dp, 0);
        }
    }

    public void setOrientation(int i) {
        this.mOrientation = i;
    }

    public void setHeaderOffset(int i) {
        this.mHeaderItemOffset = i;
    }

    public void setFooterOffset(int i) {
        this.mFooterItemOffset = i;
    }

    public void setItemOffset(int i, int i2) {
        this.mItemHorizontalOffset = i;
        this.mItemVerticalOffset = i2;
    }

    public int getItemOffset() {
        return this.mOrientation == 1 ? this.mItemVerticalOffset : this.mItemHorizontalOffset;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.ItemDecoration
    public void getItemOffsets(Rect rect, View view, RecyclerView recyclerView, RecyclerView.State state) {
        int childAdapterPosition = recyclerView.getChildAdapterPosition(view);
        int itemCount = recyclerView.getAdapter().getItemCount() - 1;
        if (this.mOrientation == 1) {
            if (childAdapterPosition == 0) {
                int i = this.mItemHorizontalOffset;
                rect.set(i, this.mHeaderItemOffset, i, this.mItemVerticalOffset);
                return;
            } else if (childAdapterPosition != itemCount) {
                int i2 = this.mItemHorizontalOffset;
                rect.set(i2, 0, i2, this.mItemVerticalOffset);
                return;
            } else {
                int i3 = this.mItemHorizontalOffset;
                rect.set(i3, 0, i3, this.mFooterItemOffset);
                return;
            }
        }
        if (recyclerView.getLayoutDirection() != 1) {
            if (childAdapterPosition == 0) {
                int i4 = this.mHeaderItemOffset;
                int i5 = this.mItemVerticalOffset;
                rect.set(i4, i5, this.mItemHorizontalOffset, i5);
                return;
            } else if (childAdapterPosition != itemCount) {
                int i6 = this.mItemVerticalOffset;
                rect.set(0, i6, this.mItemHorizontalOffset, i6);
                return;
            } else {
                int i7 = this.mItemVerticalOffset;
                rect.set(0, i7, this.mFooterItemOffset, i7);
                return;
            }
        }
        if (childAdapterPosition == 0) {
            int i8 = this.mItemHorizontalOffset;
            int i9 = this.mItemVerticalOffset;
            rect.set(i8, i9, this.mHeaderItemOffset, i9);
        } else if (childAdapterPosition != itemCount) {
            int i10 = this.mItemHorizontalOffset;
            int i11 = this.mItemVerticalOffset;
            rect.set(i10, i11, 0, i11);
        } else {
            int i12 = this.mFooterItemOffset;
            int i13 = this.mItemVerticalOffset;
            rect.set(i12, i13, 0, i13);
        }
    }
}
