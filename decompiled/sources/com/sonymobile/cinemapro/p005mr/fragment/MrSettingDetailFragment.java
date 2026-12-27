package com.sonymobile.cinemapro.p005mr.fragment;

import android.content.Context;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.SeekBar;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.sonyericsson.album.video.common.Constants;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.MrBaseActivity;
import com.sonymobile.cinemapro.configuration.parameters.FocusRange;
import com.sonymobile.cinemapro.configuration.parameters.WbMode;
import com.sonymobile.cinemapro.configuration.parameters.WhiteBalance;
import com.sonymobile.cinemapro.p005mr.MrUserOperationListener;
import com.sonymobile.cinemapro.p005mr.setting.MrSettings;
import com.sonymobile.cinemapro.research.ResearchUtil;
import com.sonymobile.cinemapro.research.parameters.Event;
import java.io.Serializable;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MrSettingDetailFragment.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\n\u0018\u0000 \u001b2\u00020\u0001:\u0001\u001bB\u0005¢\u0006\u0002\u0010\u0002J\u0012\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\fH\u0016J&\u0010\r\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u00122\b\u0010\u000b\u001a\u0004\u0018\u00010\fH\u0016J\b\u0010\u0013\u001a\u00020\nH\u0016J\b\u0010\u0014\u001a\u00020\nH\u0016J\u0010\u0010\u0015\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\fH\u0016J\u0010\u0010\u0017\u001a\u00020\n2\u0006\u0010\u0018\u001a\u00020\u000eH\u0002J\u0010\u0010\u0019\u001a\u00020\n2\u0006\u0010\u0018\u001a\u00020\u000eH\u0002J\u0010\u0010\u001a\u001a\u00020\n2\u0006\u0010\u0018\u001a\u00020\u000eH\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082.¢\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082.¢\u0006\u0002\n\u0000¨\u0006\u001c"}, m89d2 = {"Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;", "Landroidx/fragment/app/Fragment;", "()V", "mrSettings", "Lcom/sonymobile/cinemapro/mr/setting/MrSettings;", "mrUserOperationListener", "Lcom/sonymobile/cinemapro/mr/MrUserOperationListener;", Constants.Intent.KEY_TITLE_OLD, "", "onActivityCreated", "", "savedInstanceState", "Landroid/os/Bundle;", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", "container", "Landroid/view/ViewGroup;", "onPause", "onResume", "onSaveInstanceState", "outState", "setupFocusViews", "view", "setupSettingViews", "setupWBViews", "Companion", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class MrSettingDetailFragment extends Fragment {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int PREVIEW_ITEMS_COLUMN_CONT = 2;
    private static final String STATE_KEY_MR_SETTINGS = "state_key_mr_settings";
    private static final String STATE_KEY_MR_TITLE = "state_key_mr_title";
    private MrSettings mrSettings;
    private MrUserOperationListener mrUserOperationListener;
    private String title;

    @JvmStatic
    public static final Fragment newInstance(String str, MrSettings mrSettings) {
        return INSTANCE.newInstance(str, mrSettings);
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        View viewInflate = inflater.inflate(C1007R.layout.fragment_memory_recall_setting_detail, container, false);
        Bundle arguments = getArguments();
        if (arguments != null) {
            String string = arguments.getString(STATE_KEY_MR_TITLE, "");
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            this.title = string;
            Serializable serializable = arguments.getSerializable(STATE_KEY_MR_SETTINGS);
            Intrinsics.checkNotNull(serializable, "null cannot be cast to non-null type com.sonymobile.cinemapro.mr.setting.MrSettings");
            this.mrSettings = (MrSettings) serializable;
        }
        if (savedInstanceState != null) {
            String string2 = savedInstanceState.getString(STATE_KEY_MR_TITLE, "");
            Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
            this.title = string2;
            Serializable serializable2 = savedInstanceState.getSerializable(STATE_KEY_MR_SETTINGS);
            Intrinsics.checkNotNull(serializable2, "null cannot be cast to non-null type com.sonymobile.cinemapro.mr.setting.MrSettings");
            this.mrSettings = (MrSettings) serializable2;
        }
        TextView textView = (TextView) viewInflate.findViewById(C1007R.id.header_title);
        String str = this.title;
        if (str == null) {
            Intrinsics.throwUninitializedPropertyAccessException(Constants.Intent.KEY_TITLE_OLD);
            str = null;
        }
        textView.setText(str);
        viewInflate.findViewById(C1007R.id.back_key).setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.mr.fragment.MrSettingDetailFragment$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MrSettingDetailFragment.onCreateView$lambda$3$lambda$2(this.f$0, view);
            }
        });
        ((TextView) viewInflate.findViewById(C1007R.id.cancel_button)).setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.mr.fragment.MrSettingDetailFragment$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MrSettingDetailFragment.onCreateView$lambda$5$lambda$4(this.f$0, view);
            }
        });
        ((TextView) viewInflate.findViewById(C1007R.id.overwrite_button)).setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.mr.fragment.MrSettingDetailFragment$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MrSettingDetailFragment.onCreateView$lambda$7$lambda$6(this.f$0, view);
            }
        });
        ((TextView) viewInflate.findViewById(C1007R.id.load_button)).setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.mr.fragment.MrSettingDetailFragment$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MrSettingDetailFragment.onCreateView$lambda$9$lambda$8(this.f$0, view);
            }
        });
        FragmentActivity activity = getActivity();
        Intrinsics.checkNotNull(activity, "null cannot be cast to non-null type com.sonymobile.cinemapro.MrBaseActivity");
        if (((MrBaseActivity) activity).isSaveSettings()) {
            TextView textView2 = (TextView) viewInflate.findViewById(C1007R.id.mr_function_description);
            Context context = getContext();
            Intrinsics.checkNotNull(context);
            textView2.setText(context.getString(C1007R.string.cinema_rec_description_mr_saved_txt));
            ((TextView) viewInflate.findViewById(C1007R.id.load_button)).setVisibility(8);
        } else {
            TextView textView3 = (TextView) viewInflate.findViewById(C1007R.id.mr_function_description);
            Context context2 = getContext();
            Intrinsics.checkNotNull(context2);
            textView3.setText(context2.getString(C1007R.string.cinema_rec_description_mr_applied_txt));
            viewInflate.findViewById(C1007R.id.overwrite_button).setVisibility(8);
        }
        Intrinsics.checkNotNull(viewInflate);
        setupSettingViews(viewInflate);
        setupFocusViews(viewInflate);
        setupWBViews(viewInflate);
        return viewInflate;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreateView$lambda$3$lambda$2(MrSettingDetailFragment this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        FragmentActivity activity = this$0.getActivity();
        if (activity != null) {
            activity.onBackPressed();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreateView$lambda$5$lambda$4(MrSettingDetailFragment this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        FragmentActivity activity = this$0.getActivity();
        Intrinsics.checkNotNull(activity, "null cannot be cast to non-null type com.sonymobile.cinemapro.MrBaseActivity");
        if (((MrBaseActivity) activity).isSaveSettings()) {
            ResearchUtil.getInstance().sendMemoryEvent(Event.ChangeSettingAction.CANCEL.toString(), Event.MemoryOrRecall.MEMORY.toString());
        } else {
            ResearchUtil.getInstance().sendMemoryEvent(Event.ChangeSettingAction.CANCEL.toString(), Event.MemoryOrRecall.RECALL.toString());
        }
        FragmentActivity activity2 = this$0.getActivity();
        if (activity2 != null) {
            activity2.onBackPressed();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreateView$lambda$7$lambda$6(MrSettingDetailFragment this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        MrUserOperationListener mrUserOperationListener = this$0.mrUserOperationListener;
        if (mrUserOperationListener != null) {
            mrUserOperationListener.onOverWriteSettings();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreateView$lambda$9$lambda$8(MrSettingDetailFragment this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        MrUserOperationListener mrUserOperationListener = this$0.mrUserOperationListener;
        if (mrUserOperationListener != null) {
            mrUserOperationListener.onLoadSettings();
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle savedInstanceState) {
        super.onActivityCreated(savedInstanceState);
        View view = getView();
        if (view != null) {
            view.post(new Runnable() { // from class: com.sonymobile.cinemapro.mr.fragment.MrSettingDetailFragment$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    MrSettingDetailFragment.onActivityCreated$lambda$11(this.f$0);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onActivityCreated$lambda$11(MrSettingDetailFragment this$0) {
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
        MrSettings mrSettings = this.mrSettings;
        String str = null;
        if (mrSettings == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mrSettings");
            mrSettings = null;
        }
        outState.putSerializable(STATE_KEY_MR_SETTINGS, mrSettings);
        String str2 = this.title;
        if (str2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException(Constants.Intent.KEY_TITLE_OLD);
        } else {
            str = str2;
        }
        outState.putString(STATE_KEY_MR_TITLE, str);
    }

    private final void setupSettingViews(View view) {
        ListView listView = (ListView) view.findViewById(C1007R.id.menu_item_list);
        MrSettingItemBuilder.Companion companion = MrSettingItemBuilder.INSTANCE;
        Context context = listView.getContext();
        Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
        MrSettings mrSettings = this.mrSettings;
        MrSettings mrSettings2 = null;
        if (mrSettings == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mrSettings");
            mrSettings = null;
        }
        List<MemoryRecallSettingItem> listCreateMRMenuItems = companion.createMRMenuItems(context, mrSettings);
        Context context2 = listView.getContext();
        Intrinsics.checkNotNullExpressionValue(context2, "getContext(...)");
        listView.setAdapter((ListAdapter) new MrMenuItemAdapter(context2, listCreateMRMenuItems));
        RecyclerView recyclerView = (RecyclerView) view.findViewById(C1007R.id.preview_items_others);
        MrSettingItemBuilder.Companion companion2 = MrSettingItemBuilder.INSTANCE;
        Context context3 = recyclerView.getContext();
        Intrinsics.checkNotNullExpressionValue(context3, "getContext(...)");
        MrSettings mrSettings3 = this.mrSettings;
        if (mrSettings3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mrSettings");
            mrSettings3 = null;
        }
        List<MemoryRecallSettingItem> listCreateMRRightPreviewItems = companion2.createMRRightPreviewItems(context3, mrSettings3);
        Context context4 = recyclerView.getContext();
        Intrinsics.checkNotNullExpressionValue(context4, "getContext(...)");
        recyclerView.setAdapter(new MrPreviewItemAdapter(context4, listCreateMRRightPreviewItems));
        recyclerView.setLayoutManager(new GridLayoutManager(recyclerView.getContext(), 2, 1, false));
        RecyclerView recyclerView2 = (RecyclerView) view.findViewById(C1007R.id.preview_items_project_and_resolution);
        MrSettingItemBuilder.Companion companion3 = MrSettingItemBuilder.INSTANCE;
        Context context5 = recyclerView2.getContext();
        Intrinsics.checkNotNullExpressionValue(context5, "getContext(...)");
        MrSettings mrSettings4 = this.mrSettings;
        if (mrSettings4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mrSettings");
        } else {
            mrSettings2 = mrSettings4;
        }
        List<MemoryRecallSettingItem> listCreateMRLeftPreviewItems = companion3.createMRLeftPreviewItems(context5, mrSettings2);
        Context context6 = recyclerView2.getContext();
        Intrinsics.checkNotNull(context6);
        recyclerView2.setAdapter(new MrPreviewItemAdapter(context6, listCreateMRLeftPreviewItems));
        recyclerView2.setLayoutManager(new GridLayoutManager(recyclerView2.getContext(), 2, 1, false));
    }

    private final void setupWBViews(View view) {
        TextView textView = (TextView) view.findViewById(C1007R.id.wb_ab_text);
        MrSettingItemBuilder.Companion companion = MrSettingItemBuilder.INSTANCE;
        Context context = textView.getContext();
        Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
        MrSettings mrSettings = this.mrSettings;
        MrSettings mrSettings2 = null;
        if (mrSettings == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mrSettings");
            mrSettings = null;
        }
        MemoryRecallSettingItem memoryRecallSettingItemCreateMRWhiteBalanceItem = companion.createMRWhiteBalanceItem(context, mrSettings, true);
        textView.setText(memoryRecallSettingItemCreateMRWhiteBalanceItem.getValueText());
        textView.setContentDescription(memoryRecallSettingItemCreateMRWhiteBalanceItem.getContentDescription());
        TextView textView2 = (TextView) view.findViewById(C1007R.id.wb_gm_text);
        MrSettingItemBuilder.Companion companion2 = MrSettingItemBuilder.INSTANCE;
        Context context2 = textView2.getContext();
        Intrinsics.checkNotNullExpressionValue(context2, "getContext(...)");
        MrSettings mrSettings3 = this.mrSettings;
        if (mrSettings3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mrSettings");
            mrSettings3 = null;
        }
        MemoryRecallSettingItem memoryRecallSettingItemCreateMRWhiteBalanceItem2 = companion2.createMRWhiteBalanceItem(context2, mrSettings3, false);
        textView2.setText(memoryRecallSettingItemCreateMRWhiteBalanceItem2.getValueText());
        textView2.setContentDescription(memoryRecallSettingItemCreateMRWhiteBalanceItem2.getContentDescription());
        TextView textView3 = (TextView) view.findViewById(C1007R.id.temperature_text);
        MrSettings mrSettings4 = this.mrSettings;
        if (mrSettings4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mrSettings");
            mrSettings4 = null;
        }
        if (mrSettings4.getCameraSettings().getWhiteBalance() != WhiteBalance.AUTO) {
            MrSettings mrSettings5 = this.mrSettings;
            if (mrSettings5 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("mrSettings");
                mrSettings5 = null;
            }
            if (mrSettings5.getCameraSettings().getWbMode() == WbMode.TEMPERATURE) {
                textView3.setVisibility(0);
                MrSettingItemBuilder.Companion companion3 = MrSettingItemBuilder.INSTANCE;
                Context context3 = textView3.getContext();
                Intrinsics.checkNotNullExpressionValue(context3, "getContext(...)");
                MrSettings mrSettings6 = this.mrSettings;
                if (mrSettings6 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("mrSettings");
                } else {
                    mrSettings2 = mrSettings6;
                }
                MemoryRecallSettingItem memoryRecallSettingItemCreateMRTemperatureItem = companion3.createMRTemperatureItem(context3, mrSettings2);
                textView3.setText(memoryRecallSettingItemCreateMRTemperatureItem.getValueText());
                textView3.setContentDescription(memoryRecallSettingItemCreateMRTemperatureItem.getContentDescription());
                return;
            }
        }
        textView3.setVisibility(4);
    }

    /* JADX WARN: Code duplicated, block: B:20:0x004a  */
    private final void setupFocusViews(View view) {
        boolean z;
        MrSettings mrSettings = this.mrSettings;
        if (mrSettings == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mrSettings");
            mrSettings = null;
        }
        boolean z2 = mrSettings.getCameraSettings().getFocusRange() == FocusRange.MF;
        MrSettings mrSettings2 = this.mrSettings;
        if (mrSettings2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mrSettings");
            mrSettings2 = null;
        }
        if (mrSettings2.getCameraSettings().getFocusRange() == FocusRange.MF) {
            MrSettings mrSettings3 = this.mrSettings;
            if (mrSettings3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("mrSettings");
                mrSettings3 = null;
            }
            Boolean focusLabelEnabled = mrSettings3.getCommonSettings().getFocusLabelEnabled();
            Intrinsics.checkNotNull(focusLabelEnabled);
            z = focusLabelEnabled.booleanValue();
        }
        SeekBar seekBar = (SeekBar) view.findViewById(C1007R.id.seekbar_focus);
        seekBar.setEnabled(false);
        seekBar.setMax(999);
        MrSettings mrSettings4 = this.mrSettings;
        if (mrSettings4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mrSettings");
            mrSettings4 = null;
        }
        Integer focusProgress = mrSettings4.getCameraSettings().getFocusProgress();
        Intrinsics.checkNotNull(focusProgress);
        seekBar.setProgress(focusProgress.intValue());
        if (!z2) {
            seekBar.setThumb(null);
        }
        SeekBar seekBar2 = (SeekBar) view.findViewById(C1007R.id.seekbar_focus_label_1st);
        seekBar2.setEnabled(false);
        seekBar2.setMax(999);
        MrSettings mrSettings5 = this.mrSettings;
        if (mrSettings5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mrSettings");
            mrSettings5 = null;
        }
        Integer focusLabelPosition = mrSettings5.getCommonSettings().getFocusLabelPosition();
        Intrinsics.checkNotNull(focusLabelPosition);
        seekBar2.setProgress(focusLabelPosition.intValue());
        if (!z) {
            seekBar2.setVisibility(8);
        }
        SeekBar seekBar3 = (SeekBar) view.findViewById(C1007R.id.seekbar_focus_label_pointer_1st);
        seekBar3.setEnabled(false);
        seekBar3.setMax(999);
        MrSettings mrSettings6 = this.mrSettings;
        if (mrSettings6 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mrSettings");
            mrSettings6 = null;
        }
        Integer focusLabelPosition2 = mrSettings6.getCommonSettings().getFocusLabelPosition();
        Intrinsics.checkNotNull(focusLabelPosition2);
        seekBar3.setProgress(focusLabelPosition2.intValue());
        if (!z) {
            seekBar3.setVisibility(8);
        }
        SeekBar seekBar4 = (SeekBar) view.findViewById(C1007R.id.seekbar_focus_label_2nd);
        seekBar4.setEnabled(false);
        seekBar4.setMax(999);
        MrSettings mrSettings7 = this.mrSettings;
        if (mrSettings7 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mrSettings");
            mrSettings7 = null;
        }
        Integer focusLabelPosition2nd = mrSettings7.getCommonSettings().getFocusLabelPosition2nd();
        Intrinsics.checkNotNull(focusLabelPosition2nd);
        seekBar4.setProgress(focusLabelPosition2nd.intValue());
        if (!z) {
            seekBar4.setVisibility(8);
        }
        SeekBar seekBar5 = (SeekBar) view.findViewById(C1007R.id.seekbar_focus_label_pointer_2nd);
        seekBar5.setEnabled(false);
        seekBar5.setMax(999);
        MrSettings mrSettings8 = this.mrSettings;
        if (mrSettings8 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mrSettings");
            mrSettings8 = null;
        }
        Integer focusLabelPosition2nd2 = mrSettings8.getCommonSettings().getFocusLabelPosition2nd();
        Intrinsics.checkNotNull(focusLabelPosition2nd2);
        seekBar5.setProgress(focusLabelPosition2nd2.intValue());
        if (!z) {
            seekBar5.setThumb(null);
        }
        final TextView textView = (TextView) view.findViewById(C1007R.id.near_text);
        textView.getViewTreeObserver().addOnGlobalLayoutListener(new ViewTreeObserver.OnGlobalLayoutListener() { // from class: com.sonymobile.cinemapro.mr.fragment.MrSettingDetailFragment$setupFocusViews$6$1
            @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
            public void onGlobalLayout() {
                textView.getViewTreeObserver().removeGlobalOnLayoutListener(this);
                ViewGroup.LayoutParams layoutParams = textView.getLayoutParams();
                Intrinsics.checkNotNull(layoutParams, "null cannot be cast to non-null type androidx.constraintlayout.widget.ConstraintLayout.LayoutParams");
                ConstraintLayout.LayoutParams layoutParams2 = (ConstraintLayout.LayoutParams) layoutParams;
                if (textView.getHeight() > textView.getWidth()) {
                    layoutParams2.width = 0;
                    layoutParams2.dimensionRatio = "h,1:1";
                } else {
                    layoutParams2.height = 0;
                    layoutParams2.dimensionRatio = "w,1:1";
                }
                textView.setLayoutParams(layoutParams2);
            }
        });
    }

    /* JADX INFO: compiled from: MrSettingDetailFragment.kt */
    @Metadata(m88d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0018\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u00062\u0006\u0010\u000b\u001a\u00020\fH\u0007R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082T¢\u0006\u0002\n\u0000¨\u0006\r"}, m89d2 = {"Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment$Companion;", "", "()V", "PREVIEW_ITEMS_COLUMN_CONT", "", "STATE_KEY_MR_SETTINGS", "", "STATE_KEY_MR_TITLE", "newInstance", "Landroidx/fragment/app/Fragment;", Constants.Intent.KEY_TITLE_OLD, "mrSettings", "Lcom/sonymobile/cinemapro/mr/setting/MrSettings;", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        @JvmStatic
        public final Fragment newInstance(String title, MrSettings mrSettings) {
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(mrSettings, "mrSettings");
            MrSettingDetailFragment mrSettingDetailFragment = new MrSettingDetailFragment();
            Bundle bundle = new Bundle();
            bundle.putString(MrSettingDetailFragment.STATE_KEY_MR_TITLE, title);
            bundle.putSerializable(MrSettingDetailFragment.STATE_KEY_MR_SETTINGS, mrSettings);
            mrSettingDetailFragment.setArguments(bundle);
            return mrSettingDetailFragment;
        }
    }
}
