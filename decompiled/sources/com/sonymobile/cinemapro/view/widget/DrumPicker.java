package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.DefaultItemAnimator;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.LinearSmoothScroller;
import androidx.recyclerview.widget.LinearSnapHelper;
import androidx.recyclerview.widget.RecyclerView;
import com.sonyericsson.album.video.common.DeviceProperty;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.CinemaProApplication;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class DrumPicker extends RecyclerView {
    private static final float CENTERING_TOUCH_SLOP_RATE = 0.2f;
    private static final int DEFAULT_ROW_COUNT = 5;
    private static final int RAPID_SCROLL_VELOCITY_THRESHOLD_PX = 10;
    private ItemAdapter mAdapter;
    private final Drawable mCenterBackgroundColor;
    private final Drawable mCenterDisablingBackgroundColor;
    private int mCenterItemPosition;
    private final int mCenterItemTextColor;
    private final Drawable mCenterScrollingBackgroundColor;
    private final int mDisableCenterItemTextColor;
    private final int mDisableItemTextColor;
    private final Drawable mDisableOverlayColor;
    private final Drawable mGradation;
    private final Drawable mIndicatorIcon;
    private final Drawable mIndicatorIconDisabled;
    private final Drawable mIndicatorIconFocused;
    private OffsetItemDecoration mItemDecoration;
    private final int mItemTextColor;
    private SnapScrollingLayoutManager mLayoutManager;
    private OnCenterClickListener mOnCenterClickListener;
    private OnValueChangedListener mOnValueChangedListener;
    private boolean mRequestScroll;
    private int mRowCount;
    private VerticalCenterSnapHelper mSnapHelper;
    private final UpdateItemViewTask mUpdateItemViewTask;

    public interface OnCenterClickListener {
        void onCenterClick();
    }

    public interface OnValueChangedListener {
        void onValueChanged(DrumPicker drumPicker, int i, int i2);
    }

    public DrumPicker(Context context) {
        super(context);
        this.mCenterItemTextColor = getContext().getColor(C1007R.color.cinema_pro_text_color_activated);
        this.mItemTextColor = getContext().getColor(C1007R.color.cinema_pro_text_color_primary);
        this.mCenterBackgroundColor = new ColorDrawable(getContext().getColor(C1007R.color.setting_picker_center_color));
        this.mDisableCenterItemTextColor = getContext().getColor(C1007R.color.setting_picker_center_text_color_disabling);
        this.mDisableItemTextColor = getContext().getColor(C1007R.color.setting_picker_text_color_disabling);
        this.mCenterScrollingBackgroundColor = new ColorDrawable(getContext().getColor(C1007R.color.setting_picker_center_color_scrolling));
        this.mCenterDisablingBackgroundColor = new ColorDrawable(getContext().getColor(C1007R.color.setting_picker_center_color_disabling));
        this.mDisableOverlayColor = new ColorDrawable(getContext().getColor(C1007R.color.setting_picker_overlay_color));
        this.mGradation = getContext().getDrawable(C1007R.drawable.cine_rec_setting_gradation_icn);
        this.mIndicatorIcon = getContext().getDrawable(C1007R.drawable.cine_rec_setting_indicator_white_icn);
        this.mIndicatorIconDisabled = getContext().getDrawable(C1007R.drawable.cine_rec_setting_indicator_disable_icn);
        this.mIndicatorIconFocused = getContext().getDrawable(C1007R.drawable.cine_rec_setting_indicator_black_icn);
        this.mRowCount = 5;
        this.mCenterItemPosition = 0;
        this.mUpdateItemViewTask = new UpdateItemViewTask();
    }

    public DrumPicker(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mCenterItemTextColor = getContext().getColor(C1007R.color.cinema_pro_text_color_activated);
        this.mItemTextColor = getContext().getColor(C1007R.color.cinema_pro_text_color_primary);
        this.mCenterBackgroundColor = new ColorDrawable(getContext().getColor(C1007R.color.setting_picker_center_color));
        this.mDisableCenterItemTextColor = getContext().getColor(C1007R.color.setting_picker_center_text_color_disabling);
        this.mDisableItemTextColor = getContext().getColor(C1007R.color.setting_picker_text_color_disabling);
        this.mCenterScrollingBackgroundColor = new ColorDrawable(getContext().getColor(C1007R.color.setting_picker_center_color_scrolling));
        this.mCenterDisablingBackgroundColor = new ColorDrawable(getContext().getColor(C1007R.color.setting_picker_center_color_disabling));
        this.mDisableOverlayColor = new ColorDrawable(getContext().getColor(C1007R.color.setting_picker_overlay_color));
        this.mGradation = getContext().getDrawable(C1007R.drawable.cine_rec_setting_gradation_icn);
        this.mIndicatorIcon = getContext().getDrawable(C1007R.drawable.cine_rec_setting_indicator_white_icn);
        this.mIndicatorIconDisabled = getContext().getDrawable(C1007R.drawable.cine_rec_setting_indicator_disable_icn);
        this.mIndicatorIconFocused = getContext().getDrawable(C1007R.drawable.cine_rec_setting_indicator_black_icn);
        this.mRowCount = 5;
        this.mCenterItemPosition = 0;
        this.mUpdateItemViewTask = new UpdateItemViewTask();
    }

    public DrumPicker(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mCenterItemTextColor = getContext().getColor(C1007R.color.cinema_pro_text_color_activated);
        this.mItemTextColor = getContext().getColor(C1007R.color.cinema_pro_text_color_primary);
        this.mCenterBackgroundColor = new ColorDrawable(getContext().getColor(C1007R.color.setting_picker_center_color));
        this.mDisableCenterItemTextColor = getContext().getColor(C1007R.color.setting_picker_center_text_color_disabling);
        this.mDisableItemTextColor = getContext().getColor(C1007R.color.setting_picker_text_color_disabling);
        this.mCenterScrollingBackgroundColor = new ColorDrawable(getContext().getColor(C1007R.color.setting_picker_center_color_scrolling));
        this.mCenterDisablingBackgroundColor = new ColorDrawable(getContext().getColor(C1007R.color.setting_picker_center_color_disabling));
        this.mDisableOverlayColor = new ColorDrawable(getContext().getColor(C1007R.color.setting_picker_overlay_color));
        this.mGradation = getContext().getDrawable(C1007R.drawable.cine_rec_setting_gradation_icn);
        this.mIndicatorIcon = getContext().getDrawable(C1007R.drawable.cine_rec_setting_indicator_white_icn);
        this.mIndicatorIconDisabled = getContext().getDrawable(C1007R.drawable.cine_rec_setting_indicator_disable_icn);
        this.mIndicatorIconFocused = getContext().getDrawable(C1007R.drawable.cine_rec_setting_indicator_black_icn);
        this.mRowCount = 5;
        this.mCenterItemPosition = 0;
        this.mUpdateItemViewTask = new UpdateItemViewTask();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        SnapScrollingLayoutManager snapScrollingLayoutManager = new SnapScrollingLayoutManager(getContext());
        this.mLayoutManager = snapScrollingLayoutManager;
        setLayoutManager(snapScrollingLayoutManager);
        this.mSnapHelper = new VerticalCenterSnapHelper();
        OffsetItemDecoration offsetItemDecoration = new OffsetItemDecoration();
        this.mItemDecoration = offsetItemDecoration;
        offsetItemDecoration.setRowCount(this.mRowCount);
        addItemDecoration(this.mItemDecoration);
        DefaultItemAnimator defaultItemAnimator = new DefaultItemAnimator();
        defaultItemAnimator.setSupportsChangeAnimations(false);
        setItemAnimator(defaultItemAnimator);
        ItemAdapter itemAdapter = new ItemAdapter(getContext(), new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.widget.DrumPicker.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                int childAdapterPosition = DrumPicker.this.getChildAdapterPosition(view);
                if (childAdapterPosition >= 0 && childAdapterPosition != DrumPicker.this.mCenterItemPosition) {
                    DrumPicker.this.smoothScrollToPosition(childAdapterPosition);
                } else {
                    if (childAdapterPosition != DrumPicker.this.mCenterItemPosition || DrumPicker.this.mOnCenterClickListener == null) {
                        return;
                    }
                    DrumPicker.this.mOnCenterClickListener.onCenterClick();
                }
            }
        });
        this.mAdapter = itemAdapter;
        itemAdapter.setRowCount(this.mRowCount);
        this.mAdapter.setEnabled(isEnabled());
        setAdapter(this.mAdapter);
        setOnKeyListener(new View.OnKeyListener() { // from class: com.sonymobile.cinemapro.view.widget.DrumPicker.2
            @Override // android.view.View.OnKeyListener
            public boolean onKey(View view, int i, KeyEvent keyEvent) {
                if (i != 66) {
                    return false;
                }
                DrumPicker.this.setDescendantFocusability(262144);
                DrumPicker drumPicker = DrumPicker.this;
                drumPicker.requestItemFocus(drumPicker.mCenterItemPosition);
                return true;
            }
        });
    }

    @Override // android.view.View
    protected void onFocusChanged(boolean z, int i, Rect rect) {
        if (!z) {
            setDescendantFocusability(262144);
        }
        super.onFocusChanged(z, i, rect);
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.ViewGroup
    protected boolean onRequestFocusInDescendants(int i, Rect rect) {
        setPosition(this.mCenterItemPosition);
        return super.onRequestFocusInDescendants(i, rect);
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.mSnapHelper.attachToRecyclerView(this);
        this.mLayoutManager.setSnapHelper(this.mSnapHelper);
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        this.mLayoutManager.setSnapHelper(null);
        this.mSnapHelper.attachToRecyclerView(null);
        super.onDetachedFromWindow();
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        if (this.mRequestScroll) {
            scrollTo(this.mCenterItemPosition);
            this.mRequestScroll = false;
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        updateItemTextColor();
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.View
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        int height = getHeight();
        int i = this.mRowCount;
        int i2 = height / i;
        int i3 = ((i - 1) / 2) * i2;
        int i4 = i2 + i3;
        if (!isEnabled()) {
            this.mCenterDisablingBackgroundColor.setBounds(0, i3, getWidth(), i4);
            this.mCenterDisablingBackgroundColor.draw(canvas);
        } else if (getScrollState() != 0) {
            this.mCenterScrollingBackgroundColor.setBounds(0, i3, getWidth(), i4);
            this.mCenterScrollingBackgroundColor.draw(canvas);
        } else if (((Boolean) this.mAdapter.mEnabledItemList.get(this.mAdapter.mCenterPosition)).booleanValue()) {
            this.mCenterBackgroundColor.setBounds(0, i3, getWidth(), i4);
            this.mCenterBackgroundColor.draw(canvas);
        } else {
            this.mCenterDisablingBackgroundColor.setBounds(0, i3, getWidth(), i4);
            this.mCenterDisablingBackgroundColor.draw(canvas);
        }
    }

    @Override // android.view.View
    public void onDrawForeground(Canvas canvas) {
        super.onDrawForeground(canvas);
        this.mGradation.setBounds(0, 0, getWidth(), getHeight() / this.mRowCount);
        this.mGradation.draw(canvas);
        int iSave = canvas.save();
        canvas.rotate(180.0f, canvas.getWidth() / 2.0f, canvas.getHeight() / 2.0f);
        this.mGradation.draw(canvas);
        canvas.restoreToCount(iSave);
    }

    @Override // androidx.recyclerview.widget.RecyclerView
    public void onScrolled(int i, int i2) {
        View verticalCenterView;
        int childAdapterPosition;
        int iAbs;
        if ((i == 0 && i2 == 0) || (verticalCenterView = getVerticalCenterView(this, this.mRowCount)) == null || (childAdapterPosition = getChildAdapterPosition(verticalCenterView)) < 0) {
            return;
        }
        if ((childAdapterPosition <= 0 || childAdapterPosition >= this.mAdapter.getItemCount() - 1 || Math.abs(i2) <= 10) && (iAbs = Math.abs(this.mCenterItemPosition - childAdapterPosition)) != 0) {
            if (iAbs == 1) {
                int height = getHeight() / 2;
                if (this.mRowCount % 2 == 0) {
                    height -= verticalCenterView.getHeight() / 2;
                }
                int centerYCoordinate = getCenterYCoordinate(verticalCenterView);
                int i3 = this.mCenterItemPosition;
                if (((i3 < childAdapterPosition && height < centerYCoordinate) || (i3 > childAdapterPosition && height > centerYCoordinate)) && Math.abs(height - centerYCoordinate) > ((int) (verticalCenterView.getHeight() * CENTERING_TOUCH_SLOP_RATE))) {
                    return;
                }
            }
            CinemaProApplication.getUiThreadHandler().removeCallbacks(this.mUpdateItemViewTask);
            this.mUpdateItemViewTask.setItemPosition(childAdapterPosition);
            CinemaProApplication.getUiThreadHandler().post(this.mUpdateItemViewTask);
        }
    }

    private class UpdateItemViewTask implements Runnable {
        private int mItemPosition;

        private UpdateItemViewTask() {
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void setItemPosition(int i) {
            this.mItemPosition = i;
        }

        @Override // java.lang.Runnable
        public void run() {
            DrumPicker.this.updateCenterItemPosition(this.mItemPosition, true);
            DrumPicker.this.updateItemTextColor();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView
    public void onScrollStateChanged(int i) {
        updateItemTextColor();
        invalidate();
    }

    @Override // android.view.View
    public void setEnabled(boolean z) {
        if (z == isEnabled()) {
            return;
        }
        super.setEnabled(z);
        scrollTo(this.mCenterItemPosition);
        setLayoutFrozen(!z);
        updateItemTextColor();
        if (!DeviceProperty.isTalkBackOn(getContext())) {
            this.mAdapter.setEnabled(z);
        }
        setForeground(z ? null : this.mDisableOverlayColor);
    }

    public void setOnValueChangedListener(OnValueChangedListener onValueChangedListener) {
        this.mOnValueChangedListener = onValueChangedListener;
    }

    public void setOnCenterClickListener(OnCenterClickListener onCenterClickListener) {
        this.mOnCenterClickListener = onCenterClickListener;
    }

    public void setRowCount(int i) {
        if (i <= 1) {
            throw new IllegalArgumentException();
        }
        this.mRowCount = i;
        this.mItemDecoration.setRowCount(i);
        this.mAdapter.setRowCount(this.mRowCount);
    }

    public int getSelectedItemPosition() {
        return this.mCenterItemPosition;
    }

    public int getMarkedPosition() {
        return ((ItemAdapter) getAdapter()).getMarkedItemPosition();
    }

    public boolean isEnabledItem(int i) {
        if (isEnabled()) {
            return ((ItemAdapter) getAdapter()).getEnabledItemList().get(i).booleanValue();
        }
        return false;
    }

    public void setItems(List<String> list, List<String> list2, List<Boolean> list3, int i) {
        this.mAdapter.setItems(list, list2, list3, i);
        if (i < 0 || i >= this.mAdapter.getItemCount()) {
            return;
        }
        updateCenterItemPosition(i, false);
        scrollTo(i);
    }

    public void setPosition(int i) {
        if (i < 0 || i >= this.mAdapter.getItemCount()) {
            return;
        }
        smoothScrollToPosition(i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateCenterItemPosition(int i, boolean z) {
        OnValueChangedListener onValueChangedListener;
        int i2 = this.mCenterItemPosition;
        if (i2 != i) {
            this.mCenterItemPosition = i;
            this.mAdapter.setCenterPosition(i);
            requestItemFocus(this.mCenterItemPosition);
            if (z && (onValueChangedListener = this.mOnValueChangedListener) != null) {
                onValueChangedListener.onValueChanged(this, i2, i);
            }
            invalidate();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateItemTextColor() {
        if (getChildCount() > 1) {
            boolean z = getScrollState() == 0;
            int itemCount = this.mLayoutManager.getItemCount();
            int i = 0;
            while (i < itemCount) {
                setTextColor(i, z && this.mCenterItemPosition == i);
                i++;
            }
        }
    }

    private void setTextColor(int i, boolean z) {
        ItemViewHolder itemViewHolder;
        Drawable drawable;
        View viewFindViewByPosition = this.mLayoutManager.findViewByPosition(i);
        if (viewFindViewByPosition == null || (itemViewHolder = (ItemViewHolder) getChildViewHolder(viewFindViewByPosition)) == null) {
            return;
        }
        if (((Boolean) this.mAdapter.mEnabledItemList.get(i)).booleanValue()) {
            int i2 = z ? this.mCenterItemTextColor : this.mItemTextColor;
            if (i2 != itemViewHolder.text.getCurrentTextColor()) {
                itemViewHolder.text.setTextColor(i2);
            }
            if (z) {
                drawable = this.mIndicatorIconFocused;
            } else if (!isEnabled()) {
                drawable = this.mIndicatorIconDisabled;
            } else {
                drawable = this.mIndicatorIcon;
            }
            if (drawable != itemViewHolder.indicator.getDrawable()) {
                itemViewHolder.indicator.setImageDrawable(drawable);
                return;
            }
            return;
        }
        int i3 = z ? this.mDisableCenterItemTextColor : this.mDisableItemTextColor;
        if (i3 != itemViewHolder.text.getCurrentTextColor()) {
            itemViewHolder.text.setTextColor(i3);
        }
    }

    private void scrollTo(int i) {
        if (getMeasuredHeight() == 0) {
            this.mRequestScroll = true;
            return;
        }
        int measuredHeight = getMeasuredHeight();
        int i2 = this.mRowCount;
        this.mLayoutManager.scrollToPositionWithOffset(i, (measuredHeight / i2) * ((i2 - 1) / 2));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static View getVerticalCenterView(ViewGroup viewGroup, int i) {
        int childCount = viewGroup.getChildCount();
        for (int i2 = 0; i2 < childCount; i2++) {
            View childAt = viewGroup.getChildAt(i2);
            int centerYCoordinate = getCenterYCoordinate(childAt);
            int height = childAt.getHeight() * ((i - 1) / 2);
            int height2 = childAt.getHeight() + height;
            if (height <= centerYCoordinate && centerYCoordinate <= height2) {
                return childAt;
            }
        }
        return null;
    }

    private static int getCenterYCoordinate(View view) {
        if (view != null) {
            return view.getTop() + (view.getHeight() / 2);
        }
        return 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void blockFocus() {
        setDescendantFocusability(393216);
        requestFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isVisibleTop(int i) {
        View verticalCenterView = getVerticalCenterView(this, this.mRowCount);
        if (verticalCenterView == null) {
            return false;
        }
        return i == 0 || getChildAdapterPosition(verticalCenterView) - i > (this.mRowCount / 2) - 1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isVisibleBottom(int i) {
        View verticalCenterView = getVerticalCenterView(this, this.mRowCount);
        if (verticalCenterView == null) {
            return false;
        }
        return i == this.mAdapter.getItemCount() - 1 || i - getChildAdapterPosition(verticalCenterView) > (this.mRowCount / 2) - 1;
    }

    public void requestItemFocus(int i) {
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition;
        if (i < 0 || i > this.mAdapter.getItemCount() - 1 || (viewHolderFindViewHolderForAdapterPosition = findViewHolderForAdapterPosition(i)) == null) {
            return;
        }
        viewHolderFindViewHolderForAdapterPosition.itemView.requestFocus();
    }

    private static class ItemAdapter extends RecyclerView.Adapter<ItemViewHolder> {
        private List<String> mContentDescriptionItems;
        private List<String> mDisplayItems;
        private DrumPicker mDrumPicker;
        private boolean mEnabled;
        private List<Boolean> mEnabledItemList;
        private final LayoutInflater mInflater;
        private final View.OnClickListener mOnClickListener;
        private int mRowCount;
        private int mMarkedPosition = 0;
        private int mCenterPosition = 0;

        ItemAdapter(Context context, View.OnClickListener onClickListener) {
            this.mInflater = LayoutInflater.from(context);
            this.mOnClickListener = onClickListener;
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public void onAttachedToRecyclerView(RecyclerView recyclerView) {
            super.onAttachedToRecyclerView(recyclerView);
            if (recyclerView instanceof DrumPicker) {
                this.mDrumPicker = (DrumPicker) recyclerView;
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public ItemViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
            View viewInflate = this.mInflater.inflate(C1007R.layout.list_item_setting_picker, viewGroup, false);
            viewInflate.getLayoutParams().height = viewGroup.getHeight() / this.mRowCount;
            return new ItemViewHolder(viewInflate);
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public void onBindViewHolder(ItemViewHolder itemViewHolder, final int i) {
            itemViewHolder.itemView.setEnabled(this.mEnabled);
            if (itemViewHolder.itemView.isEnabled() && i == this.mCenterPosition) {
                itemViewHolder.itemView.requestFocus();
            }
            itemViewHolder.itemView.setOnClickListener(this.mOnClickListener);
            itemViewHolder.text.setText(this.mDisplayItems.get(i));
            List<String> list = this.mContentDescriptionItems;
            if (list != null && !list.isEmpty()) {
                itemViewHolder.itemView.setContentDescription(this.mContentDescriptionItems.get(i));
            }
            itemViewHolder.indicator.setVisibility(i == this.mMarkedPosition ? 0 : 4);
            itemViewHolder.isSelected = i == this.mCenterPosition;
            itemViewHolder.itemView.setOnKeyListener(new View.OnKeyListener() { // from class: com.sonymobile.cinemapro.view.widget.DrumPicker.ItemAdapter.1
                @Override // android.view.View.OnKeyListener
                public boolean onKey(View view, int i2, KeyEvent keyEvent) {
                    switch (i2) {
                        case 19:
                            if (keyEvent.getAction() != 0 || ItemAdapter.this.mDrumPicker == null) {
                                return false;
                            }
                            if (ItemAdapter.this.mDrumPicker.isVisibleTop(i)) {
                                ItemAdapter.this.mDrumPicker.blockFocus();
                                return true;
                            }
                            ItemAdapter.this.mDrumPicker.setPosition(ItemAdapter.this.mDrumPicker.getSelectedItemPosition());
                            return false;
                        case 20:
                            if (keyEvent.getAction() != 0 || ItemAdapter.this.mDrumPicker == null) {
                                return false;
                            }
                            if (ItemAdapter.this.mDrumPicker.isVisibleBottom(i)) {
                                ItemAdapter.this.mDrumPicker.blockFocus();
                                return true;
                            }
                            ItemAdapter.this.mDrumPicker.setPosition(ItemAdapter.this.mDrumPicker.getSelectedItemPosition());
                            return false;
                        case 21:
                        case 22:
                            return true;
                        default:
                            return false;
                    }
                }
            });
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public void onViewAttachedToWindow(ItemViewHolder itemViewHolder) {
            if (itemViewHolder.isSelected) {
                itemViewHolder.itemView.requestFocus();
            }
            super.onViewAttachedToWindow(itemViewHolder);
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public int getItemCount() {
            List<String> list = this.mDisplayItems;
            if (list == null) {
                return 0;
            }
            return list.size();
        }

        void setRowCount(int i) {
            this.mRowCount = i;
            notifyDataSetChanged();
        }

        void setEnabled(boolean z) {
            this.mEnabled = z;
            notifyItemRangeChanged(0, getItemCount());
        }

        void setItems(List<String> list, List<String> list2, List<Boolean> list3, int i) {
            this.mDisplayItems = list;
            this.mContentDescriptionItems = list2;
            this.mMarkedPosition = i;
            this.mEnabledItemList = list3;
            notifyDataSetChanged();
        }

        void setCenterPosition(int i) {
            this.mCenterPosition = i;
        }

        int getMarkedItemPosition() {
            return this.mMarkedPosition;
        }

        List<Boolean> getEnabledItemList() {
            return this.mEnabledItemList;
        }
    }

    private static class ItemViewHolder extends RecyclerView.ViewHolder {
        final ImageView indicator;
        boolean isSelected;
        final TextView text;

        ItemViewHolder(View view) {
            super(view);
            this.indicator = (ImageView) view.findViewById(C1007R.id.setting_indicator);
            this.text = (TextView) view.findViewById(C1007R.id.setting_item);
        }
    }

    private static class OffsetItemDecoration extends RecyclerView.ItemDecoration {
        private int mRowCount;

        private OffsetItemDecoration() {
        }

        @Override // androidx.recyclerview.widget.RecyclerView.ItemDecoration
        public void getItemOffsets(Rect rect, View view, RecyclerView recyclerView, RecyclerView.State state) {
            int height = recyclerView.getHeight();
            int i = this.mRowCount;
            int i2 = (height / i) * ((i - 1) / 2);
            int height2 = recyclerView.getHeight();
            int i3 = this.mRowCount;
            int i4 = (height2 / i3) * (i3 / 2);
            int childAdapterPosition = recyclerView.getChildAdapterPosition(view);
            if (childAdapterPosition == 0) {
                rect.top = i2;
            } else if (childAdapterPosition == state.getItemCount() - 1) {
                rect.bottom = i4;
            }
        }

        void setRowCount(int i) {
            this.mRowCount = i;
        }
    }

    private static class VerticalCenterSnapHelper extends LinearSnapHelper {
        private RecyclerView mRecyclerView;
        private RecyclerView.SmoothScroller mScroller;

        private VerticalCenterSnapHelper() {
        }

        @Override // androidx.recyclerview.widget.SnapHelper
        public void attachToRecyclerView(RecyclerView recyclerView) throws IllegalStateException {
            this.mRecyclerView = recyclerView;
            super.attachToRecyclerView(recyclerView);
        }

        @Override // androidx.recyclerview.widget.LinearSnapHelper, androidx.recyclerview.widget.SnapHelper
        public View findSnapView(RecyclerView.LayoutManager layoutManager) {
            return DrumPicker.getVerticalCenterView(this.mRecyclerView, ((ItemAdapter) this.mRecyclerView.getAdapter()).mRowCount);
        }

        @Override // androidx.recyclerview.widget.SnapHelper
        protected RecyclerView.SmoothScroller createScroller(final RecyclerView.LayoutManager layoutManager) {
            RecyclerView.SmoothScroller smoothScroller = this.mScroller;
            if (smoothScroller != null) {
                return smoothScroller;
            }
            LinearSmoothScroller linearSmoothScroller = new LinearSmoothScroller(this.mRecyclerView.getContext()) { // from class: com.sonymobile.cinemapro.view.widget.DrumPicker.VerticalCenterSnapHelper.1
                private static final float MILLISECONDS_PER_INCH = 100.0f;

                @Override // androidx.recyclerview.widget.LinearSmoothScroller
                protected float calculateSpeedPerPixel(DisplayMetrics displayMetrics) {
                    return 100.0f / displayMetrics.densityDpi;
                }

                @Override // androidx.recyclerview.widget.LinearSmoothScroller, androidx.recyclerview.widget.RecyclerView.SmoothScroller
                protected void onTargetFound(View view, RecyclerView.State state, RecyclerView.SmoothScroller.Action action) {
                    int[] iArrCalculateDistanceToFinalSnap = VerticalCenterSnapHelper.this.calculateDistanceToFinalSnap(layoutManager, view);
                    if (iArrCalculateDistanceToFinalSnap == null) {
                        return;
                    }
                    int i = iArrCalculateDistanceToFinalSnap[0];
                    int i2 = iArrCalculateDistanceToFinalSnap[1];
                    int iCalculateTimeForDeceleration = calculateTimeForDeceleration(Math.max(Math.abs(i), Math.abs(i2)));
                    if (iCalculateTimeForDeceleration > 0) {
                        action.update(i, i2, iCalculateTimeForDeceleration, this.mDecelerateInterpolator);
                    }
                }
            };
            this.mScroller = linearSmoothScroller;
            return linearSmoothScroller;
        }

        @Override // androidx.recyclerview.widget.LinearSnapHelper, androidx.recyclerview.widget.SnapHelper
        public int[] calculateDistanceToFinalSnap(RecyclerView.LayoutManager layoutManager, View view) {
            int[] iArrCalculateDistanceToFinalSnap = super.calculateDistanceToFinalSnap(layoutManager, view);
            int i = ((ItemAdapter) this.mRecyclerView.getAdapter()).mRowCount;
            if (iArrCalculateDistanceToFinalSnap[1] != 0 && i % 2 == 0) {
                iArrCalculateDistanceToFinalSnap[1] = iArrCalculateDistanceToFinalSnap[1] + (view.getHeight() / 2);
            }
            return iArrCalculateDistanceToFinalSnap;
        }
    }

    private static class SnapScrollingLayoutManager extends LinearLayoutManager {
        private VerticalCenterSnapHelper mSnapHelper;

        SnapScrollingLayoutManager(Context context) {
            super(context);
        }

        @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.LayoutManager
        public void smoothScrollToPosition(RecyclerView recyclerView, RecyclerView.State state, int i) {
            VerticalCenterSnapHelper verticalCenterSnapHelper = this.mSnapHelper;
            if (verticalCenterSnapHelper == null) {
                super.smoothScrollToPosition(recyclerView, state, i);
                return;
            }
            RecyclerView.SmoothScroller smoothScrollerCreateScroller = verticalCenterSnapHelper.createScroller(this);
            smoothScrollerCreateScroller.setTargetPosition(i);
            startSmoothScroll(smoothScrollerCreateScroller);
        }

        void setSnapHelper(VerticalCenterSnapHelper verticalCenterSnapHelper) {
            this.mSnapHelper = verticalCenterSnapHelper;
        }
    }
}
