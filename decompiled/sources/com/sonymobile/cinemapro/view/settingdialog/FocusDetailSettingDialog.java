package com.sonymobile.cinemapro.view.settingdialog;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.research.ResearchUtil;
import com.sonymobile.cinemapro.research.parameters.Event;
import com.sonymobile.cinemapro.setting.CinemaSettingKeys;
import com.sonymobile.cinemapro.setting.CinemaSettings;
import com.sonymobile.cinemapro.setting.parameters.CinemaSettingResource;
import com.sonymobile.cinemapro.setting.parameters.FocusSpeed;
import com.sonymobile.cinemapro.view.widget.DrumPicker;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class FocusDetailSettingDialog extends PickerSettingDialog {
    protected static final String KEY_FOCUS_RANGE = "FocusRange";
    private static final int PICKER_ROW_COUNT = 3;
    private boolean mIsInitialFocusLabelEnabled;
    private FocusSpeed[] mValues;

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected int getPositiveButtonId() {
        return C1007R.string.cinema_rec_dialog_button_ok_txt;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected int getTitleId() {
        return C1007R.string.cinema_rec_3rd_title_focus_settings_txt;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewOnCreateView = super.onCreateView(layoutInflater, viewGroup, bundle);
        if (viewOnCreateView != null) {
            viewOnCreateView.findViewById(C1007R.id.setting_view).setVisibility(0);
            viewOnCreateView.findViewById(C1007R.id.left).setBackgroundColor(0);
            viewOnCreateView.findViewById(C1007R.id.right).setBackgroundColor(0);
            viewOnCreateView.findViewById(C1007R.id.center).setBackgroundColor(0);
            viewOnCreateView.findViewById(C1007R.id.bottom).setBackgroundColor(0);
            ((DrumPicker) viewOnCreateView.findViewById(C1007R.id.number_picker)).setRowCount(3);
        }
        return viewOnCreateView;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        View view = getView();
        if (view == null) {
            return;
        }
        View viewFindViewById = getView().findViewById(C1007R.id.focus_label_setting);
        final TextView textView = (TextView) getView().findViewById(C1007R.id.focus_label);
        if (textView != null && viewFindViewById != null) {
            viewFindViewById.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusDetailSettingDialog.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    boolean z = !((Boolean) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_FOCUS_LABEL_ENABLED)).booleanValue();
                    CinemaSettings.getInstance().set(CinemaSettingKeys.KEY_FOCUS_LABEL_ENABLED, Boolean.valueOf(z));
                    if (z) {
                        textView.setText(C1007R.string.cinema_rec_common_value_on_txt);
                    } else {
                        textView.setText(C1007R.string.cinema_rec_common_value_off_txt);
                    }
                }
            });
        }
        LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) view.findViewById(C1007R.id.number_picker).getLayoutParams();
        LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) view.findViewById(C1007R.id.top_title).getLayoutParams();
        LinearLayout.LayoutParams layoutParams3 = (LinearLayout.LayoutParams) view.findViewById(C1007R.id.focus_label_setting).getLayoutParams();
        LinearLayout.LayoutParams layoutParams4 = (LinearLayout.LayoutParams) view.findViewById(C1007R.id.focus_speed).getLayoutParams();
        if (getContext() != null && getContext().getResources().getDisplayMetrics().densityDpi > 420) {
            layoutParams.height = getResources().getDimensionPixelSize(C1007R.dimen.f197x356b5e1d);
            layoutParams2.height = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_bar_height_density_larger_than_420);
            layoutParams3.height = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_focus_item_height_density_larger_than_420);
            layoutParams4.height = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_focus_item_height_density_larger_than_420);
            return;
        }
        layoutParams.height = getResources().getDimensionPixelSize(C1007R.dimen.f198x69f28cbd);
        layoutParams2.height = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_bar_height_density_no_larger_than_420);
        layoutParams3.height = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_focus_item_height_density_no_larger_than_420);
        layoutParams4.height = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_focus_item_height_density_no_larger_than_420);
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public void onResume() {
        this.mIsInitialFocusLabelEnabled = ((Boolean) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_FOCUS_LABEL_ENABLED)).booleanValue();
        View view = getView();
        if (view != null) {
            ((TextView) view.findViewById(C1007R.id.focus_label)).setText(this.mIsInitialFocusLabelEnabled ? C1007R.string.cinema_rec_common_value_on_txt : C1007R.string.cinema_rec_common_value_off_txt);
            View viewFindViewById = view.findViewById(C1007R.id.number_picker);
            View viewFindViewById2 = view.findViewById(C1007R.id.focus_label_setting);
            View viewFindViewById3 = view.findViewById(C1007R.id.ok_button);
            viewFindViewById.setNextFocusUpId(viewFindViewById2.getId());
            viewFindViewById.setNextFocusDownId(viewFindViewById3.getId());
            viewFindViewById.setNextFocusLeftId(viewFindViewById.getId());
            viewFindViewById.setNextFocusRightId(viewFindViewById.getId());
            viewFindViewById2.setNextFocusUpId(viewFindViewById2.getId());
            viewFindViewById2.setNextFocusDownId(viewFindViewById.getId());
            viewFindViewById2.setNextFocusLeftId(viewFindViewById2.getId());
            viewFindViewById2.setNextFocusRightId(viewFindViewById2.getId());
            viewFindViewById3.setNextFocusUpId(viewFindViewById.getId());
            viewFindViewById3.setNextFocusDownId(viewFindViewById3.getId());
            viewFindViewById3.setNextFocusLeftId(viewFindViewById3.getId());
            viewFindViewById3.setNextFocusRightId(viewFindViewById3.getId());
        }
        super.onResume();
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected View getCustomView(LayoutInflater layoutInflater, ViewGroup viewGroup) {
        return layoutInflater.inflate(C1007R.layout.dialog_focus_detail_setting, viewGroup, false);
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected List<String> getDisplayValues() {
        ArrayList arrayList = new ArrayList();
        for (FocusSpeed focusSpeed : getValues()) {
            arrayList.add(getString(CinemaSettingResource.getShortStringResId(focusSpeed)) + " " + getString(C1007R.string.cinema_rec_3rd_value_focus_speed_sec_txt));
        }
        return arrayList;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected List<Boolean> getEnabledItemList() {
        ArrayList arrayList = new ArrayList();
        for (FocusSpeed focusSpeed : getValues()) {
            arrayList.add(true);
        }
        return arrayList;
    }

    private FocusSpeed[] getValues() {
        if (this.mValues == null) {
            FocusSpeed[] focusSpeedArr = (FocusSpeed[]) CinemaSettings.getInstance().getOptions(CinemaSettingKeys.KEY_PULL_FOCUS_SPEED);
            this.mValues = focusSpeedArr;
            Arrays.sort(focusSpeedArr, Collections.reverseOrder());
        }
        return this.mValues;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected int getDefaultIndex() {
        FocusSpeed focusSpeed = (FocusSpeed) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_PULL_FOCUS_SPEED);
        for (int i = 0; i < getValues().length; i++) {
            if (focusSpeed == getValues()[i]) {
                return i;
            }
        }
        return 0;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected void onPickerValueChanged(int i) {
        CinemaSettings.getInstance().set(CinemaSettingKeys.KEY_PULL_FOCUS_SPEED, getValues()[i]);
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected void onCloseDialog() {
        ResearchUtil.getInstance().sendFocusMarkerChangeEvent(this.mIsInitialFocusLabelEnabled, ((Boolean) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_FOCUS_LABEL_ENABLED)).booleanValue(), Event.ChangeSettingAction.SET, Event.ChangeLocation.MENU);
        super.onCloseDialog();
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    public void setPicker() {
        super.setPicker();
        View view = getView();
        if (view == null) {
            return;
        }
        ((DrumPicker) view.findViewById(C1007R.id.number_picker)).setOnCenterClickListener(null);
    }
}
