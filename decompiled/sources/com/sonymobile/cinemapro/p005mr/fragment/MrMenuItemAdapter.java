package com.sonymobile.cinemapro.p005mr.fragment;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.TextView;
import com.sonyericsson.album.video.common.Constants;
import com.sonymobile.cinemapro.C1007R;
import java.util.List;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MrMenuItemAdapter.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001:\u0001\u0016B\u001b\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\u0002\u0010\u0007J\b\u0010\u000b\u001a\u00020\fH\u0016J\u0010\u0010\r\u001a\u00020\u00062\u0006\u0010\u000e\u001a\u00020\fH\u0016J\u0010\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u000e\u001a\u00020\fH\u0016J$\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u000e\u001a\u00020\f2\b\u0010\u0013\u001a\u0004\u0018\u00010\u00122\b\u0010\u0014\u001a\u0004\u0018\u00010\u0015H\u0016R\u0014\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\b\u001a\n \n*\u0004\u0018\u00010\t0\tX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0017"}, m89d2 = {"Lcom/sonymobile/cinemapro/mr/fragment/MrMenuItemAdapter;", "Landroid/widget/BaseAdapter;", "context", "Landroid/content/Context;", "items", "", "Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSettingItem;", "(Landroid/content/Context;Ljava/util/List;)V", "layoutInflater", "Landroid/view/LayoutInflater;", "kotlin.jvm.PlatformType", "getCount", "", "getItem", "position", "getItemId", "", "getView", "Landroid/view/View;", "convertView", "parent", "Landroid/view/ViewGroup;", "ViewHolder", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class MrMenuItemAdapter extends BaseAdapter {
    private final List<MemoryRecallSettingItem> items;
    private final LayoutInflater layoutInflater;

    @Override // android.widget.Adapter
    public long getItemId(int position) {
        return position;
    }

    public MrMenuItemAdapter(Context context, List<MemoryRecallSettingItem> items) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(items, "items");
        this.items = items;
        this.layoutInflater = LayoutInflater.from(context);
    }

    /* JADX INFO: compiled from: MrMenuItemAdapter.kt */
    @Metadata(m88d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003¢\u0006\u0002\u0010\u0005J\t\u0010\t\u001a\u00020\u0003HÆ\u0003J\t\u0010\n\u001a\u00020\u0003HÆ\u0003J\u001d\u0010\u000b\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\f\u001a\u00020\r2\b\u0010\u000e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001J\t\u0010\u0011\u001a\u00020\u0012HÖ\u0001R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0007¨\u0006\u0013"}, m89d2 = {"Lcom/sonymobile/cinemapro/mr/fragment/MrMenuItemAdapter$ViewHolder;", "", Constants.Intent.KEY_TITLE_OLD, "Landroid/widget/TextView;", "subDescription", "(Landroid/widget/TextView;Landroid/widget/TextView;)V", "getSubDescription", "()Landroid/widget/TextView;", "getTitle", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public static final /* data */ class ViewHolder {
        private final TextView subDescription;
        private final TextView title;

        public static /* synthetic */ ViewHolder copy$default(ViewHolder viewHolder, TextView textView, TextView textView2, int i, Object obj) {
            if ((i & 1) != 0) {
                textView = viewHolder.title;
            }
            if ((i & 2) != 0) {
                textView2 = viewHolder.subDescription;
            }
            return viewHolder.copy(textView, textView2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final TextView getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final TextView getSubDescription() {
            return this.subDescription;
        }

        public final ViewHolder copy(TextView title, TextView subDescription) {
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(subDescription, "subDescription");
            return new ViewHolder(title, subDescription);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ViewHolder)) {
                return false;
            }
            ViewHolder viewHolder = (ViewHolder) other;
            return Intrinsics.areEqual(this.title, viewHolder.title) && Intrinsics.areEqual(this.subDescription, viewHolder.subDescription);
        }

        public int hashCode() {
            return (this.title.hashCode() * 31) + this.subDescription.hashCode();
        }

        public String toString() {
            return "ViewHolder(title=" + this.title + ", subDescription=" + this.subDescription + ")";
        }

        public ViewHolder(TextView title, TextView subDescription) {
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(subDescription, "subDescription");
            this.title = title;
            this.subDescription = subDescription;
        }

        public final TextView getTitle() {
            return this.title;
        }

        public final TextView getSubDescription() {
            return this.subDescription;
        }
    }

    @Override // android.widget.Adapter
    public View getView(int position, View convertView, ViewGroup parent) {
        Pair pairM96to;
        if (convertView == null) {
            View viewInflate = this.layoutInflater.inflate(C1007R.layout.fragment_memory_recall_menu_item, parent, false);
            View viewFindViewById = viewInflate.findViewById(C1007R.id.title);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
            View viewFindViewById2 = viewInflate.findViewById(C1007R.id.sub_description);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
            ViewHolder viewHolder = new ViewHolder((TextView) viewFindViewById, (TextView) viewFindViewById2);
            viewInflate.setTag(viewHolder);
            pairM96to = TuplesKt.m96to(viewInflate, viewHolder);
        } else {
            Object tag = convertView.getTag();
            Intrinsics.checkNotNull(tag, "null cannot be cast to non-null type com.sonymobile.cinemapro.mr.fragment.MrMenuItemAdapter.ViewHolder");
            pairM96to = TuplesKt.m96to(convertView, (ViewHolder) tag);
        }
        View view = (View) pairM96to.component1();
        ViewHolder viewHolder2 = (ViewHolder) pairM96to.component2();
        viewHolder2.getTitle().setText(getItem(position).getTitleText());
        viewHolder2.getSubDescription().setText(getItem(position).getValueText());
        view.setEnabled(false);
        view.setContentDescription(getItem(position).getContentDescription());
        Intrinsics.checkNotNull(view);
        return view;
    }

    @Override // android.widget.Adapter
    public int getCount() {
        return this.items.size();
    }

    @Override // android.widget.Adapter
    public MemoryRecallSettingItem getItem(int position) {
        return this.items.get(position);
    }
}
