package com.sonymobile.cinemapro.p005mr.fragment;

import android.content.Context;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.MrBaseActivity;
import com.sonymobile.cinemapro.p005mr.MrUserOperationListener;
import com.sonymobile.cinemapro.p005mr.setting.SlotItem;
import java.util.ArrayList;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MrSlotListFragment.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\u0018\u0000 \u00162\u00020\u0001:\u0001\u0016B\u0005¢\u0006\u0002\u0010\u0002J\u0012\u0010\b\u001a\u00020\t2\b\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0016J&\u0010\f\u001a\u0004\u0018\u00010\r2\u0006\u0010\u000e\u001a\u00020\u000f2\b\u0010\u0010\u001a\u0004\u0018\u00010\u00112\b\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0016J\b\u0010\u0012\u001a\u00020\tH\u0016J\b\u0010\u0013\u001a\u00020\tH\u0016J\u0010\u0010\u0014\u001a\u00020\t2\u0006\u0010\u0015\u001a\u00020\u000bH\u0016R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006X\u0082.¢\u0006\u0002\n\u0000¨\u0006\u0017"}, m89d2 = {"Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;", "Landroidx/fragment/app/Fragment;", "()V", "mrUserOperationListener", "Lcom/sonymobile/cinemapro/mr/MrUserOperationListener;", "slotItemList", "Ljava/util/ArrayList;", "Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;", "onActivityCreated", "", "savedInstanceState", "Landroid/os/Bundle;", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", "container", "Landroid/view/ViewGroup;", "onPause", "onResume", "onSaveInstanceState", "outState", "Companion", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class MrSlotListFragment extends Fragment {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static final String STATE_KEY_SLOT_LIST_ITEMS = "state_key_slot_list_items";
    private MrUserOperationListener mrUserOperationListener;
    private ArrayList<MemoryRecallSlotItem> slotItemList;

    @JvmStatic
    public static final Fragment newInstance(List<MemoryRecallSlotItem> list) {
        return INSTANCE.newInstance(list);
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        String string;
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        View viewInflate = inflater.inflate(C1007R.layout.fragment_memory_recall_slot_list, container, false);
        Bundle arguments = getArguments();
        if (arguments != null) {
            savedInstanceState = arguments;
        }
        if (savedInstanceState != null) {
            ArrayList<MemoryRecallSlotItem> parcelableArrayList = savedInstanceState.getParcelableArrayList(STATE_KEY_SLOT_LIST_ITEMS, MemoryRecallSlotItem.class);
            Intrinsics.checkNotNull(parcelableArrayList);
            this.slotItemList = parcelableArrayList;
        }
        FragmentActivity activity = getActivity();
        Intrinsics.checkNotNull(activity, "null cannot be cast to non-null type com.sonymobile.cinemapro.MrBaseActivity");
        if (((MrBaseActivity) activity).isSaveSettings()) {
            string = getString(C1007R.string.cinema_rec_2nd_menu_save_settings_txt);
        } else {
            string = getString(C1007R.string.cinema_rec_2nd_menu_memory_recall_txt);
        }
        Intrinsics.checkNotNull(string);
        ((TextView) viewInflate.findViewById(C1007R.id.header_title)).setText(string);
        viewInflate.findViewById(C1007R.id.back_key).setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.mr.fragment.MrSlotListFragment$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MrSlotListFragment.onCreateView$lambda$1(this.f$0, view);
            }
        });
        Context context = getContext();
        Intrinsics.checkNotNull(context);
        ArrayList<MemoryRecallSlotItem> arrayList = this.slotItemList;
        if (arrayList == null) {
            Intrinsics.throwUninitializedPropertyAccessException("slotItemList");
            arrayList = null;
        }
        MrSlotListAdapter mrSlotListAdapter = new MrSlotListAdapter(context, arrayList, new Function1<SlotItem, Unit>() { // from class: com.sonymobile.cinemapro.mr.fragment.MrSlotListFragment$onCreateView$slotListAdapter$1
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public /* bridge */ /* synthetic */ Unit invoke(SlotItem slotItem) {
                invoke2(slotItem);
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2(SlotItem item) {
                Intrinsics.checkNotNullParameter(item, "item");
                MrUserOperationListener mrUserOperationListener = this.this$0.mrUserOperationListener;
                if (mrUserOperationListener != null) {
                    mrUserOperationListener.onSlotItemSelected(item);
                }
            }
        });
        RecyclerView recyclerView = (RecyclerView) viewInflate.findViewById(C1007R.id.slot_list);
        recyclerView.setAdapter(mrSlotListAdapter);
        Context context2 = recyclerView.getContext();
        Intrinsics.checkNotNullExpressionValue(context2, "getContext(...)");
        recyclerView.addItemDecoration(new MrSlotListAdapter.DividerGridItemDecoration(context2));
        final Context context3 = recyclerView.getContext();
        recyclerView.setLayoutManager(new GridLayoutManager(context3) { // from class: com.sonymobile.cinemapro.mr.fragment.MrSlotListFragment$onCreateView$3$1
            @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.LayoutManager
            public boolean canScrollVertically() {
                return false;
            }
        });
        return viewInflate;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreateView$lambda$1(MrSlotListFragment this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        FragmentActivity activity = this$0.getActivity();
        if (activity != null) {
            activity.onBackPressed();
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle savedInstanceState) {
        super.onActivityCreated(savedInstanceState);
        View view = getView();
        if (view != null) {
            view.post(new Runnable() { // from class: com.sonymobile.cinemapro.mr.fragment.MrSlotListFragment$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    MrSlotListFragment.onActivityCreated$lambda$4(this.f$0);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onActivityCreated$lambda$4(MrSlotListFragment this$0) {
        View viewFindViewById;
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        View view = this$0.getView();
        if (view == null || (viewFindViewById = view.findViewById(C1007R.id.back_key)) == null || viewFindViewById.getLayoutDirection() != 1) {
            return;
        }
        viewFindViewById.setRotation(180.0f);
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        FragmentActivity activity = getActivity();
        if (activity instanceof MrUserOperationListener) {
            this.mrUserOperationListener = (MrUserOperationListener) activity;
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onPause() {
        super.onPause();
        this.mrUserOperationListener = null;
    }

    @Override // androidx.fragment.app.Fragment
    public void onSaveInstanceState(Bundle outState) {
        Intrinsics.checkNotNullParameter(outState, "outState");
        super.onSaveInstanceState(outState);
        ArrayList<MemoryRecallSlotItem> arrayList = this.slotItemList;
        if (arrayList == null) {
            Intrinsics.throwUninitializedPropertyAccessException("slotItemList");
            arrayList = null;
        }
        outState.putParcelableArrayList(STATE_KEY_SLOT_LIST_ITEMS, arrayList);
    }

    /* JADX INFO: compiled from: MrSlotListFragment.kt */
    @Metadata(m88d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0016\u0010\u0005\u001a\u00020\u00062\f\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\t0\bH\u0007R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000¨\u0006\n"}, m89d2 = {"Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment$Companion;", "", "()V", "STATE_KEY_SLOT_LIST_ITEMS", "", "newInstance", "Landroidx/fragment/app/Fragment;", "slotItemList", "", "Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        @JvmStatic
        public final Fragment newInstance(List<MemoryRecallSlotItem> slotItemList) {
            Intrinsics.checkNotNullParameter(slotItemList, "slotItemList");
            MrSlotListFragment mrSlotListFragment = new MrSlotListFragment();
            Bundle bundle = new Bundle();
            bundle.putParcelableArrayList(MrSlotListFragment.STATE_KEY_SLOT_LIST_ITEMS, (ArrayList) slotItemList);
            mrSlotListFragment.setArguments(bundle);
            return mrSlotListFragment;
        }
    }
}
