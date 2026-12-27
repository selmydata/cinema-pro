package com.sonymobile.album.cinema.common.widget;

import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.SnapHelper;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

/* JADX INFO: loaded from: classes.dex */
public class ItemSnapHelper {
    private OnSnapItemChangedListener mListener;
    private RecyclerView.OnScrollListener mOnScrollListener = new RecyclerView.OnScrollListener() { // from class: com.sonymobile.album.cinema.common.widget.ItemSnapHelper.1
        @Override // androidx.recyclerview.widget.RecyclerView.OnScrollListener
        public void onScrolled(RecyclerView recyclerView, int i, int i2) {
            super.onScrolled(recyclerView, i, i2);
            RecyclerView.ViewHolder snapItemViewHolder = ItemSnapHelper.this.getSnapItemViewHolder();
            if (snapItemViewHolder != null) {
                ItemSnapHelper itemSnapHelper = ItemSnapHelper.this;
                itemSnapHelper.notifySnapItemChanged(itemSnapHelper.mRecyclerView, snapItemViewHolder, recyclerView.getScrollState());
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.OnScrollListener
        public void onScrollStateChanged(RecyclerView recyclerView, int i) {
            super.onScrollStateChanged(recyclerView, i);
            RecyclerView.ViewHolder snapItemViewHolder = ItemSnapHelper.this.getSnapItemViewHolder();
            if (snapItemViewHolder != null) {
                ItemSnapHelper itemSnapHelper = ItemSnapHelper.this;
                itemSnapHelper.notifySnapItemChanged(itemSnapHelper.mRecyclerView, snapItemViewHolder, i);
            }
        }
    };
    private RecyclerView mRecyclerView;
    private final SnapHelper mSnapHelper;

    public interface OnSnapItemChangedListener {
        void onSnapItemChanged(RecyclerView recyclerView, RecyclerView.ViewHolder viewHolder, int i);
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface ScrollState {
    }

    public ItemSnapHelper(SnapHelper snapHelper, OnSnapItemChangedListener onSnapItemChangedListener) {
        this.mSnapHelper = snapHelper;
        this.mListener = onSnapItemChangedListener;
    }

    public void setListener(OnSnapItemChangedListener onSnapItemChangedListener) {
        this.mListener = onSnapItemChangedListener;
    }

    public void attachToRecyclerView(RecyclerView recyclerView) {
        this.mRecyclerView = recyclerView;
        this.mSnapHelper.attachToRecyclerView(recyclerView);
        this.mRecyclerView.addOnScrollListener(this.mOnScrollListener);
    }

    public void detachFromRecyclerView() {
        RecyclerView recyclerView = this.mRecyclerView;
        if (recyclerView != null) {
            recyclerView.removeOnScrollListener(this.mOnScrollListener);
        }
        this.mSnapHelper.attachToRecyclerView(null);
        this.mRecyclerView = null;
    }

    public RecyclerView.ViewHolder getSnapItemViewHolder() {
        RecyclerView.LayoutManager layoutManager;
        View viewFindSnapView;
        RecyclerView.ViewHolder childViewHolder;
        RecyclerView recyclerView = this.mRecyclerView;
        if (recyclerView == null || (layoutManager = recyclerView.getLayoutManager()) == null || (viewFindSnapView = this.mSnapHelper.findSnapView(layoutManager)) == null || (childViewHolder = this.mRecyclerView.getChildViewHolder(viewFindSnapView)) == null || childViewHolder.getAdapterPosition() == -1) {
            return null;
        }
        return childViewHolder;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void notifySnapItemChanged(RecyclerView recyclerView, RecyclerView.ViewHolder viewHolder, int i) {
        OnSnapItemChangedListener onSnapItemChangedListener = this.mListener;
        if (onSnapItemChangedListener != null) {
            onSnapItemChangedListener.onSnapItemChanged(recyclerView, viewHolder, i);
        }
    }
}
