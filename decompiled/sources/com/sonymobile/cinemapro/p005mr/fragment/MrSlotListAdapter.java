package com.sonymobile.cinemapro.p005mr.fragment;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.p005mr.setting.SlotItem;
import com.sonymobile.providers.media.ExtensionColumns;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MrSlotListAdapter.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\u0018\u0000 \u00182\b\u0012\u0004\u0012\u00020\u00020\u0001:\u0003\u0018\u0019\u001aB/\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006\u0012\u0012\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u000b0\t¢\u0006\u0002\u0010\fJ\b\u0010\u000f\u001a\u00020\u0010H\u0016J\u0018\u0010\u0011\u001a\u00020\u000b2\u0006\u0010\u0012\u001a\u00020\u00022\u0006\u0010\u0013\u001a\u00020\u0010H\u0016J\u0018\u0010\u0014\u001a\u00020\u00022\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u0010H\u0016R\u0011\u0010\u0003\u001a\u00020\u0004¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u001a\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u000b0\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u001b"}, m89d2 = {"Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "context", "Landroid/content/Context;", "slotItemList", "", "Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;", "onSlotItemClicked", "Lkotlin/Function1;", "Lcom/sonymobile/cinemapro/mr/setting/SlotItem;", "", "(Landroid/content/Context;Ljava/util/List;Lkotlin/jvm/functions/Function1;)V", "getContext", "()Landroid/content/Context;", "getItemCount", "", "onBindViewHolder", "holder", "position", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "Companion", "DividerGridItemDecoration", "SlotItemViewHolder", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class MrSlotListAdapter extends RecyclerView.Adapter<RecyclerView.ViewHolder> {
    public static final int SLOT_LIST_COLUMN_CONT = 3;
    private final Context context;
    private final Function1<SlotItem, Unit> onSlotItemClicked;
    private final List<MemoryRecallSlotItem> slotItemList;

    public final Context getContext() {
        return this.context;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public MrSlotListAdapter(Context context, List<MemoryRecallSlotItem> slotItemList, Function1<? super SlotItem, Unit> onSlotItemClicked) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(slotItemList, "slotItemList");
        Intrinsics.checkNotNullParameter(onSlotItemClicked, "onSlotItemClicked");
        this.context = context;
        this.slotItemList = slotItemList;
        this.onSlotItemClicked = onSlotItemClicked;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public RecyclerView.ViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
        Intrinsics.checkNotNullParameter(parent, "parent");
        View viewInflate = LayoutInflater.from(this.context).inflate(C1007R.layout.fragment_memory_recall_slot_list_item, parent, false);
        Intrinsics.checkNotNull(viewInflate);
        return new SlotItemViewHolder(viewInflate);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.slotItemList.size();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(RecyclerView.ViewHolder holder, final int position) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        holder.itemView.setClickable(true);
        holder.itemView.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.mr.fragment.MrSlotListAdapter$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MrSlotListAdapter.onBindViewHolder$lambda$1(this.f$0, position, view);
            }
        });
        ((SlotItemViewHolder) holder).bindData(this.slotItemList.get(position));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$1(MrSlotListAdapter this$0, int i, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        SlotItem slotItem = this$0.slotItemList.get(i).getSlotItem();
        if (slotItem != null) {
            this$0.onSlotItemClicked.invoke(slotItem);
        }
    }

    /* JADX INFO: compiled from: MrSlotListAdapter.kt */
    @Metadata(m88d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\u000e\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\b¨\u0006\t"}, m89d2 = {"Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter$SlotItemViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "itemView", "Landroid/view/View;", "(Landroid/view/View;)V", "bindData", "", "item", "Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public static final class SlotItemViewHolder extends RecyclerView.ViewHolder {
        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public SlotItemViewHolder(View itemView) {
            super(itemView);
            Intrinsics.checkNotNullParameter(itemView, "itemView");
        }

        public final void bindData(MemoryRecallSlotItem item) {
            Intrinsics.checkNotNullParameter(item, "item");
            ((TextView) this.itemView.findViewById(C1007R.id.slot_name)).setText(item.getSlotName());
            ((TextView) this.itemView.findViewById(C1007R.id.saved_time)).setText(item.getSavedTime());
            this.itemView.setContentDescription(item.getTextForAccessibility());
        }
    }

    /* JADX INFO: compiled from: MrSlotListAdapter.kt */
    @Metadata(m88d1 = {"\u0000L\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0004\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\u0018\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000eH\u0002J\u0018\u0010\u000f\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000eH\u0002J(\u0010\u0010\u001a\u00020\n2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u0015\u001a\u00020\u0016H\u0016J\u0018\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\b2\u0006\u0010\r\u001a\u00020\u000eH\u0002J\u0018\u0010\u001a\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\b2\u0006\u0010\r\u001a\u00020\u000eH\u0002J \u0010\u001b\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u0015\u001a\u00020\u0016H\u0016R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u001c"}, m89d2 = {"Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter$DividerGridItemDecoration;", "Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;", "context", "Landroid/content/Context;", "(Landroid/content/Context;)V", "divider", "Landroid/graphics/drawable/Drawable;", "dividerWidth", "", "drawHorizontal", "", "c", "Landroid/graphics/Canvas;", "parent", "Landroidx/recyclerview/widget/RecyclerView;", "drawVertical", "getItemOffsets", "outRect", "Landroid/graphics/Rect;", "child", "Landroid/view/View;", ExtensionColumns.STATE, "Landroidx/recyclerview/widget/RecyclerView$State;", "isLastColumn", "", "itemPosition", "isLastRow", "onDraw", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public static final class DividerGridItemDecoration extends RecyclerView.ItemDecoration {
        private final Drawable divider;
        private final int dividerWidth;

        public DividerGridItemDecoration(Context context) {
            Intrinsics.checkNotNullParameter(context, "context");
            this.divider = context.getDrawable(C1007R.drawable.memory_recall_divider);
            this.dividerWidth = (int) context.getResources().getDimension(C1007R.dimen.memory_recall_divider_width);
        }

        @Override // androidx.recyclerview.widget.RecyclerView.ItemDecoration
        public void onDraw(Canvas c, RecyclerView parent, RecyclerView.State state) {
            Intrinsics.checkNotNullParameter(c, "c");
            Intrinsics.checkNotNullParameter(parent, "parent");
            Intrinsics.checkNotNullParameter(state, "state");
            super.onDraw(c, parent, state);
            drawHorizontal(c, parent);
            drawVertical(c, parent);
        }

        @Override // androidx.recyclerview.widget.RecyclerView.ItemDecoration
        public void getItemOffsets(Rect outRect, View child, RecyclerView parent, RecyclerView.State state) {
            Intrinsics.checkNotNullParameter(outRect, "outRect");
            Intrinsics.checkNotNullParameter(child, "child");
            Intrinsics.checkNotNullParameter(parent, "parent");
            Intrinsics.checkNotNullParameter(state, "state");
            super.getItemOffsets(outRect, child, parent, state);
            RecyclerView.LayoutManager layoutManager = parent.getLayoutManager();
            Intrinsics.checkNotNull(layoutManager, "null cannot be cast to non-null type androidx.recyclerview.widget.GridLayoutManager");
            int spanCount = ((GridLayoutManager) layoutManager).getSpanCount();
            RecyclerView.Adapter adapter = parent.getAdapter();
            Intrinsics.checkNotNull(adapter);
            int itemCount = adapter.getItemCount() / spanCount;
            ViewGroup.LayoutParams layoutParams = child.getLayoutParams();
            layoutParams.height = (parent.getHeight() - (this.dividerWidth * (itemCount - 1))) / itemCount;
            child.setLayoutParams(layoutParams);
            int i = this.dividerWidth;
            outRect.set(0, 0, i, i);
            if (isLastColumn(parent.getChildAdapterPosition(child), parent)) {
                outRect.right = 0;
            }
            if (isLastRow(parent.getChildAdapterPosition(child), parent)) {
                outRect.bottom = 0;
            }
        }

        private final void drawHorizontal(Canvas c, RecyclerView parent) {
            int childCount = parent.getChildCount();
            for (int i = 0; i < childCount; i++) {
                int left = parent.getLeft();
                int bottom = parent.getChildAt(i).getBottom();
                int right = parent.getRight();
                int i2 = this.dividerWidth + bottom;
                Drawable drawable = this.divider;
                if (drawable != null) {
                    drawable.setBounds(left, bottom, right, i2);
                    this.divider.draw(c);
                }
            }
        }

        private final void drawVertical(Canvas c, RecyclerView parent) {
            int childCount = parent.getChildCount();
            for (int i = 0; i < childCount; i++) {
                int right = parent.getChildAt(i).getRight();
                int top = parent.getChildAt(i).getTop();
                int i2 = this.dividerWidth + right;
                int bottom = parent.getChildAt(i).getBottom();
                Drawable drawable = this.divider;
                if (drawable != null) {
                    drawable.setBounds(right, top, i2, bottom);
                    this.divider.draw(c);
                }
            }
        }

        private final boolean isLastRow(int itemPosition, RecyclerView parent) {
            RecyclerView.LayoutManager layoutManager = parent.getLayoutManager();
            if (!(layoutManager instanceof GridLayoutManager)) {
                return false;
            }
            int spanCount = ((GridLayoutManager) layoutManager).getSpanCount();
            RecyclerView.Adapter adapter = parent.getAdapter();
            Intrinsics.checkNotNull(adapter);
            return (adapter.getItemCount() - itemPosition) - 1 < spanCount;
        }

        private final boolean isLastColumn(int itemPosition, RecyclerView parent) {
            RecyclerView.LayoutManager layoutManager = parent.getLayoutManager();
            if (layoutManager instanceof GridLayoutManager) {
                return (itemPosition + 1) % ((GridLayoutManager) layoutManager).getSpanCount() == 0;
            }
            return false;
        }
    }
}
