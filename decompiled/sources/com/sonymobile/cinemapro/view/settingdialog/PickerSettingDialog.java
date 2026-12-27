package com.sonymobile.cinemapro.view.settingdialog;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingResource;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.research.ResearchUtil;
import com.sonymobile.cinemapro.research.parameters.Event;
import com.sonymobile.cinemapro.setting.CinemaSettings;
import com.sonymobile.cinemapro.setting.UserSettings;
import com.sonymobile.cinemapro.view.widget.DrumPicker;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class PickerSettingDialog extends BaseDialog {
    protected static final int PICKER_INVALID_POSITION = -1;
    protected static final String STORAGE_TYPE = "StorageType";
    protected static final String USER_SETTING_KEY = "UserSettingKey";
    private static final int WAIT_SCROLL_STATE_STABLED_TIME_MILLIS = 100;
    private NotifyScrollStateChangedTask mNotifyScrollStateChangedTask;
    protected UserSettings mUserSettings;
    protected UserSettingValue[] mValues;

    protected void onPickerScrollEnd() {
    }

    protected void onPickerScrollStart() {
    }

    private class NotifyScrollStateChangedTask implements Runnable {
        private final int mState;

        public NotifyScrollStateChangedTask(int i) {
            this.mState = i;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (this.mState == 0) {
                PickerSettingDialog.this.onPickerScrollEnd();
            } else {
                PickerSettingDialog.this.onPickerScrollStart();
            }
        }
    }

    public static PickerSettingDialog newInstance(UserSettingKey userSettingKey) {
        Bundle bundle = new Bundle();
        bundle.putSerializable("UserSettingKey", userSettingKey);
        PickerSettingDialog pickerSettingDialog = new PickerSettingDialog();
        pickerSettingDialog.setArguments(bundle);
        return pickerSettingDialog;
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        if (this.mCameraAccessor != null) {
            this.mUserSettings = this.mCameraAccessor.getUserSettings();
        }
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewOnCreateView = super.onCreateView(layoutInflater, viewGroup, bundle);
        if (viewOnCreateView != null) {
            viewOnCreateView.findViewById(C1007R.id.setting_view).setVisibility(8);
            DrumPicker drumPicker = (DrumPicker) viewOnCreateView.findViewById(C1007R.id.number_picker);
            View viewFindViewById = viewOnCreateView.findViewById(C1007R.id.top_button);
            if (drumPicker != null) {
                drumPicker.setNextFocusLeftId(drumPicker.getId());
                drumPicker.setNextFocusRightId(drumPicker.getId());
                drumPicker.setNextFocusUpId(drumPicker.getId());
                drumPicker.setNextFocusDownId(drumPicker.getId());
                drumPicker.requestFocus();
            }
            if (viewFindViewById != null) {
                viewFindViewById.setNextFocusLeftId(viewFindViewById.getId());
                viewFindViewById.setNextFocusRightId(viewFindViewById.getId());
                viewFindViewById.setNextFocusUpId(viewFindViewById.getId());
                if (drumPicker != null) {
                    viewFindViewById.setNextFocusDownId(drumPicker.getId());
                }
            }
        }
        return viewOnCreateView;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        setPicker();
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public void onPause() {
        this.mUserSettings.commit();
        CinemaSettings.getInstance().apply();
        super.onPause();
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected View getCustomView(LayoutInflater layoutInflater, ViewGroup viewGroup) {
        View viewInflate = layoutInflater.inflate(C1007R.layout.dialog_setting_change, viewGroup, false);
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) viewInflate.findViewById(C1007R.id.number_picker).getLayoutParams();
        if (getContext() != null && getContext().getResources().getDisplayMetrics().densityDpi > 420) {
            layoutParams.height = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_selector_height_density_larger_than_420);
        } else {
            layoutParams.height = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_selector_height_density_no_larger_than_420);
        }
        return viewInflate;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected int getTitleId() {
        UserSettingKey userSettingKey = getUserSettingKey();
        if (userSettingKey != null) {
            return UserSettingResource.getKeyTitleResId(userSettingKey);
        }
        return super.getTitleId();
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected void onCloseDialog() {
        UserSettingKey userSettingKey = getUserSettingKey();
        int markedPosition = getMarkedPosition();
        if (userSettingKey != null && markedPosition != -1) {
            ResearchUtil.getInstance().setSettingsValue(this.mValues[markedPosition], this.mUserSettings.get(userSettingKey), Event.ChangeSettingAction.SET, Event.ChangeLocation.MENU);
        }
        super.onCloseDialog();
    }

    protected UserSettingKey getUserSettingKey() {
        Serializable serializable;
        Bundle arguments = getArguments();
        if (arguments == null || (serializable = arguments.getSerializable("UserSettingKey")) == null) {
            return null;
        }
        return (UserSettingKey) serializable;
    }

    protected StorageType getStorageType() {
        Serializable serializable;
        Bundle arguments = getArguments();
        if (arguments == null || (serializable = arguments.getSerializable(STORAGE_TYPE)) == null) {
            return null;
        }
        return (StorageType) serializable;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected void changeEnabled(boolean z) {
        super.changeEnabled(z);
        View view = getView();
        if (view != null) {
            ((DrumPicker) view.findViewById(C1007R.id.number_picker)).setEnabled(z);
        }
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    public boolean isEnabled() {
        View view = getView();
        if (view == null) {
            return true;
        }
        return super.isEnabled() && view.findViewById(C1007R.id.number_picker).isEnabled();
    }

    protected void onPickerValueChanged(int i) {
        this.mUserSettings.set(this.mValues[i]);
    }

    protected int getDefaultIndex() {
        UserSettingKey userSettingKey = getUserSettingKey();
        if (userSettingKey != null) {
            UserSettingValue userSettingValue = this.mUserSettings.get(userSettingKey);
            int i = 0;
            while (true) {
                UserSettingValue[] userSettingValueArr = this.mValues;
                if (i >= userSettingValueArr.length) {
                    break;
                }
                if (userSettingValue == userSettingValueArr[i]) {
                    return i;
                }
                i++;
            }
        }
        return 0;
    }

    protected List<String> getDisplayValues() {
        UserSettingKey userSettingKey = getUserSettingKey();
        if (userSettingKey != null) {
            UserSettingValue[] pickerValues = getPickerValues(userSettingKey);
            this.mValues = pickerValues;
            return getDisplayValuesInternal(pickerValues, userSettingKey);
        }
        return new ArrayList();
    }

    protected List<String> getContentDescriptionValues() {
        UserSettingKey userSettingKey = getUserSettingKey();
        if (userSettingKey != null) {
            UserSettingValue[] pickerValues = getPickerValues(userSettingKey);
            this.mValues = pickerValues;
            return getContentDescriptionValuesInternal(pickerValues, userSettingKey);
        }
        return new ArrayList();
    }

    protected List<Boolean> getEnabledItemList() {
        UserSettingKey userSettingKey = getUserSettingKey();
        if (userSettingKey != null) {
            UserSettingValue[] pickerValues = getPickerValues(userSettingKey);
            this.mValues = pickerValues;
            return getEnabledItemListInternal(pickerValues, userSettingKey);
        }
        return new ArrayList();
    }

    protected void setRightHeader(boolean z, int i, int i2, View.OnClickListener onClickListener) {
        View view = getView();
        if (view == null) {
            return;
        }
        if (i == -1) {
            view.findViewById(C1007R.id.top_button_title).setVisibility(8);
        } else {
            view.findViewById(C1007R.id.top_button_title).setVisibility(0);
            ((TextView) view.findViewById(C1007R.id.top_button_title)).setText(i);
        }
        updateRightHeaderVisibility(view, z);
        updateRightHeaderValue(view, i2);
        view.findViewById(C1007R.id.top_button).setOnClickListener(onClickListener);
    }

    protected void updateRightHeaderVisibility(View view, boolean z) {
        int i = C1007R.id.top_button;
        view.findViewById(C1007R.id.top_button).setVisibility(z ? 0 : 4);
        View viewFindViewById = view.findViewById(C1007R.id.number_picker);
        if (!z) {
            i = C1007R.id.number_picker;
        }
        viewFindViewById.setNextFocusUpId(i);
    }

    protected void updateRightHeaderValue(View view, int i) {
        ((TextView) view.findViewById(C1007R.id.top_button_value)).setText(i);
    }

    protected int getMarkedPosition() {
        View view = getView();
        if (view == null) {
            return -1;
        }
        return ((DrumPicker) view.findViewById(C1007R.id.number_picker)).getMarkedPosition();
    }

    protected UserSettingValue[] getPickerValues(UserSettingKey userSettingKey) {
        return this.mUserSettings.getOptions(userSettingKey);
    }

    protected List<String> getDisplayValuesInternal(UserSettingValue[] userSettingValueArr, UserSettingKey userSettingKey) {
        ArrayList arrayList = new ArrayList();
        for (UserSettingValue userSettingValue : userSettingValueArr) {
            arrayList.add(getString(UserSettingResource.getMiddleStringResId(userSettingValue)));
        }
        return arrayList;
    }

    protected List<String> getContentDescriptionValuesInternal(UserSettingValue[] userSettingValueArr, UserSettingKey userSettingKey) {
        ArrayList arrayList = new ArrayList();
        for (UserSettingValue userSettingValue : userSettingValueArr) {
            int contentDescriptionResId = UserSettingResource.getContentDescriptionResId(userSettingValue);
            if (contentDescriptionResId != -1) {
                arrayList.add(getString(contentDescriptionResId));
            }
        }
        return arrayList;
    }

    protected List<Boolean> getEnabledItemListInternal(UserSettingValue[] userSettingValueArr, UserSettingKey userSettingKey) {
        ArrayList arrayList = new ArrayList();
        for (UserSettingValue userSettingValue : userSettingValueArr) {
            arrayList.add(true);
        }
        return arrayList;
    }

    protected UserSettingValue[] remove(UserSettingValue[] userSettingValueArr, UserSettingValue userSettingValue) {
        ArrayList arrayList = new ArrayList(Arrays.asList(userSettingValueArr));
        arrayList.remove(userSettingValue);
        return (UserSettingValue[]) arrayList.toArray(new UserSettingValue[0]);
    }

    protected void setPicker() {
        View view = getView();
        if (view == null) {
            return;
        }
        DrumPicker drumPicker = (DrumPicker) view.findViewById(C1007R.id.number_picker);
        drumPicker.setItems(getDisplayValues(), getContentDescriptionValues(), getEnabledItemList(), getDefaultIndex());
        drumPicker.setOnValueChangedListener(new DrumPicker.OnValueChangedListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog.1
            @Override // com.sonymobile.cinemapro.view.widget.DrumPicker.OnValueChangedListener
            public void onValueChanged(DrumPicker drumPicker2, int i, int i2) {
                PickerSettingDialog.this.onPickerValueChanged(i2);
            }
        });
        drumPicker.setOnCenterClickListener(new DrumPicker.OnCenterClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog.2
            @Override // com.sonymobile.cinemapro.view.widget.DrumPicker.OnCenterClickListener
            public void onCenterClick() {
                PickerSettingDialog.this.onClickOk();
            }
        });
        drumPicker.addOnScrollListener(new RecyclerView.OnScrollListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog.3
            @Override // androidx.recyclerview.widget.RecyclerView.OnScrollListener
            public void onScrollStateChanged(RecyclerView recyclerView, int i) {
                super.onScrollStateChanged(recyclerView, i);
                if (PickerSettingDialog.this.mNotifyScrollStateChangedTask != null && PickerSettingDialog.this.mNotifyScrollStateChangedTask.mState == 0 && i == 2) {
                    CinemaProApplication.getUiThreadHandler().removeCallbacks(PickerSettingDialog.this.mNotifyScrollStateChangedTask);
                }
                if (i == 0 || i == 1) {
                    PickerSettingDialog.this.mNotifyScrollStateChangedTask = PickerSettingDialog.this.new NotifyScrollStateChangedTask(i);
                    CinemaProApplication.getUiThreadHandler().postDelayed(PickerSettingDialog.this.mNotifyScrollStateChangedTask, 100L);
                }
            }
        });
        drumPicker.setDescendantFocusability(262144);
        drumPicker.requestFocus();
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    public boolean isRecordingEnabled() {
        View view = getView();
        if (view == null) {
            return true;
        }
        return super.isRecordingEnabled() && ((DrumPicker) view.findViewById(C1007R.id.number_picker)).getScrollState() == 0;
    }

    protected boolean isEnabledItem(int i) {
        View view = getView();
        if (view == null) {
            return true;
        }
        return ((DrumPicker) view.findViewById(C1007R.id.number_picker)).isEnabledItem(i);
    }
}
