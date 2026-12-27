package com.sonymobile.cinemapro.view.settingdialog;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.Histogram;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.configuration.parameters.MeteredManual;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingResource;
import com.sonymobile.cinemapro.research.ResearchUtil;
import com.sonymobile.cinemapro.research.parameters.Event;
import com.sonymobile.cinemapro.setting.CinemaSettingKeys;
import com.sonymobile.cinemapro.setting.CinemaSettings;
import com.sonymobile.cinemapro.setting.UserSettings;
import com.sonymobile.cinemapro.setting.parameters.CinemaSettingResource;
import com.sonymobile.cinemapro.setting.parameters.FrameLine;
import com.sonymobile.cinemapro.setting.parameters.GridLine;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;

/* JADX INFO: loaded from: classes.dex */
public class DispCustomDialog extends BaseDialog {
    private UserSettings mUserSettings;

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected int getTitleId() {
        return C1007R.string.cinema_rec_1st_disp_custom_txt;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewOnCreateView = super.onCreateView(layoutInflater, viewGroup, bundle);
        if (viewOnCreateView != null) {
            viewOnCreateView.findViewById(C1007R.id.setting_view).setVisibility(8);
        }
        return viewOnCreateView;
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        if (this.mCameraAccessor != null) {
            this.mUserSettings = this.mCameraAccessor.getUserSettings();
        }
        View view = getView();
        if (view == null) {
            return;
        }
        Lens lens = (Lens) this.mUserSettings.get(UserSettingKey.LENS);
        if (PlatformCapability.isHistogramSupported(CameraInfoUtil.getCameraId(lens.getCapturingMode()))) {
            View viewFindViewById = view.findViewById(C1007R.id.histogram);
            final TextView textView = (TextView) view.findViewById(C1007R.id.histogram_value);
            if (viewFindViewById != null && textView != null) {
                viewFindViewById.setVisibility(0);
                textView.setText(UserSettingResource.getShortStringResId(this.mUserSettings.get(UserSettingKey.HISTOGRAM)));
                viewFindViewById.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.DispCustomDialog.1
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view2) {
                        Histogram histogram = (Histogram) DispCustomDialog.this.mUserSettings.get(UserSettingKey.HISTOGRAM);
                        Histogram nextHistogram = DispCustomDialog.this.getNextHistogram(histogram);
                        textView.setText(UserSettingResource.getShortStringResId(nextHistogram));
                        DispCustomDialog.this.mUserSettings.set(nextHistogram);
                        ResearchUtil.getInstance().setSettingsValue(histogram, nextHistogram, Event.ChangeSettingAction.SET, Event.ChangeLocation.MENU);
                    }
                });
            }
        }
        if (PlatformCapability.isMeteredManualSupported(CameraInfoUtil.getCameraId(lens.getCapturingMode()))) {
            View viewFindViewById2 = getView().findViewById(C1007R.id.metered_manual_view);
            final TextView textView2 = (TextView) getView().findViewById(C1007R.id.metered_manual_value);
            viewFindViewById2.setVisibility(0);
            textView2.setText(UserSettingResource.getShortStringResId(this.mUserSettings.get(UserSettingKey.METERED_MANUAL)));
            ResearchUtil.getInstance().initMeteredManual((MeteredManual) this.mUserSettings.get(UserSettingKey.METERED_MANUAL));
            viewFindViewById2.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.DispCustomDialog.2
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    MeteredManual meteredManual = (MeteredManual) DispCustomDialog.this.mUserSettings.get(UserSettingKey.METERED_MANUAL);
                    MeteredManual nextMeteredManual = DispCustomDialog.this.getNextMeteredManual(meteredManual);
                    textView2.setText(UserSettingResource.getShortStringResId(nextMeteredManual));
                    DispCustomDialog.this.mUserSettings.set(nextMeteredManual);
                    ResearchUtil.getInstance().sendChangeMeteredManualEvent(UserSettingKey.METERED_MANUAL.toString(), meteredManual, nextMeteredManual);
                }
            });
        }
        View viewFindViewById3 = view.findViewById(C1007R.id.grid_line);
        final TextView textView3 = (TextView) view.findViewById(C1007R.id.grid_line_value);
        if (viewFindViewById3 != null && textView3 != null) {
            textView3.setText(CinemaSettingResource.getShortStringResId((GridLine) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_GRID_LINE)));
            viewFindViewById3.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.DispCustomDialog.3
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    GridLine gridLine = (GridLine) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_GRID_LINE);
                    GridLine nextGridLine = DispCustomDialog.this.getNextGridLine(gridLine);
                    CinemaSettings.getInstance().set(CinemaSettingKeys.KEY_GRID_LINE, nextGridLine);
                    textView3.setText(CinemaSettingResource.getShortStringResId(nextGridLine));
                    ResearchUtil.getInstance().sendGridLineChangeEvent(Event.Gridline.GRID_LINE.toString(), gridLine, nextGridLine, Event.ChangeLocation.MENU);
                }
            });
        }
        View viewFindViewById4 = view.findViewById(C1007R.id.frame_line);
        final TextView textView4 = (TextView) view.findViewById(C1007R.id.frame_line_value);
        if (viewFindViewById4 == null || textView4 == null) {
            return;
        }
        textView4.setText(CinemaSettingResource.getShortStringResId((FrameLine) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_FRAME_LINE)));
        viewFindViewById4.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.DispCustomDialog.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                FrameLine frameLine = (FrameLine) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_FRAME_LINE);
                FrameLine nextFrameLine = DispCustomDialog.this.getNextFrameLine(frameLine);
                CinemaSettings.getInstance().set(CinemaSettingKeys.KEY_FRAME_LINE, nextFrameLine);
                textView4.setText(CinemaSettingResource.getShortStringResId(nextFrameLine));
                ResearchUtil.getInstance().sendFrameLineChangeEvent(Event.FrameLine.FRAME_LINE.toString(), frameLine, nextFrameLine, Event.ChangeLocation.MENU);
            }
        });
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        View view = getView();
        if (view != null) {
            setNextFocus(view);
        }
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected View getCustomView(LayoutInflater layoutInflater, ViewGroup viewGroup) {
        return layoutInflater.inflate(C1007R.layout.dialog_disp_custom, viewGroup, false);
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public void onDestroyView() {
        super.onDestroyView();
    }

    private void setNextFocus(View view) {
        ViewGroup viewGroup = (ViewGroup) view.findViewById(C1007R.id.item_container);
        if (viewGroup != null) {
            View view2 = null;
            for (int i = 0; i < viewGroup.getChildCount(); i++) {
                View childAt = viewGroup.getChildAt(i);
                if (childAt.getVisibility() != 0) {
                    if (i == viewGroup.getChildCount() - 1 && view2 != null) {
                        view2.setNextFocusDownId(view2.getId());
                    }
                } else {
                    if (view2 == null) {
                        View viewFindViewById = view.findViewById(C1007R.id.top_title);
                        viewFindViewById.setNextFocusDownId(childAt.getId());
                        childAt.setNextFocusUpId(viewFindViewById.getId());
                    } else {
                        view2.setNextFocusDownId(childAt.getId());
                        childAt.setNextFocusUpId(view2.getId());
                    }
                    if (i == viewGroup.getChildCount() - 1) {
                        childAt.setNextFocusDownId(childAt.getId());
                    }
                    view2 = childAt;
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public FrameLine getNextFrameLine(FrameLine frameLine) {
        int i = C12805.$SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine[frameLine.ordinal()];
        if (i == 1) {
            return FrameLine._2_00_1;
        }
        if (i == 2) {
            return FrameLine._16_9;
        }
        if (i == 3) {
            return FrameLine._4_3;
        }
        if (i == 4) {
            return FrameLine.OFF;
        }
        if (i == 5) {
            return FrameLine._2_39_1;
        }
        return FrameLine.OFF;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public GridLine getNextGridLine(GridLine gridLine) {
        int i = C12805.$SwitchMap$com$sonymobile$cinemapro$setting$parameters$GridLine[gridLine.ordinal()];
        if (i == 1) {
            return GridLine.OFF;
        }
        if (i == 2) {
            return GridLine.ON;
        }
        return GridLine.OFF;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Histogram getNextHistogram(Histogram histogram) {
        int i = C12805.f305x967070b8[histogram.ordinal()];
        if (i == 1) {
            return Histogram.OFF;
        }
        if (i == 2) {
            return Histogram.LUMINANCE;
        }
        return Histogram.OFF;
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.view.settingdialog.DispCustomDialog$5 */
    static /* synthetic */ class C12805 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Histogram */
        static final /* synthetic */ int[] f305x967070b8;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$MeteredManual */
        static final /* synthetic */ int[] f306xc7166522;
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine;
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$setting$parameters$GridLine;

        static {
            int[] iArr = new int[MeteredManual.values().length];
            f306xc7166522 = iArr;
            try {
                iArr[MeteredManual.ON.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f306xc7166522[MeteredManual.OFF.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            int[] iArr2 = new int[Histogram.values().length];
            f305x967070b8 = iArr2;
            try {
                iArr2[Histogram.LUMINANCE.ordinal()] = 1;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f305x967070b8[Histogram.OFF.ordinal()] = 2;
            } catch (NoSuchFieldError unused4) {
            }
            int[] iArr3 = new int[GridLine.values().length];
            $SwitchMap$com$sonymobile$cinemapro$setting$parameters$GridLine = iArr3;
            try {
                iArr3[GridLine.ON.ordinal()] = 1;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$GridLine[GridLine.OFF.ordinal()] = 2;
            } catch (NoSuchFieldError unused6) {
            }
            int[] iArr4 = new int[FrameLine.values().length];
            $SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine = iArr4;
            try {
                iArr4[FrameLine._2_39_1.ordinal()] = 1;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine[FrameLine._2_00_1.ordinal()] = 2;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine[FrameLine._16_9.ordinal()] = 3;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine[FrameLine._4_3.ordinal()] = 4;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine[FrameLine.OFF.ordinal()] = 5;
            } catch (NoSuchFieldError unused11) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public MeteredManual getNextMeteredManual(MeteredManual meteredManual) {
        int i = C12805.f306xc7166522[meteredManual.ordinal()];
        if (i == 1) {
            return MeteredManual.OFF;
        }
        if (i == 2) {
            return MeteredManual.ON;
        }
        return MeteredManual.ON;
    }
}
