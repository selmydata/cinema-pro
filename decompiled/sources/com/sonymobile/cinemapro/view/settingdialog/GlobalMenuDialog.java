package com.sonymobile.cinemapro.view.settingdialog;

import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;
import com.sonyericsson.cameracommon.utility.CommonUtility;
import com.sonymobile.calibration.p004ui.SpiritLevelCalibrationActivity;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.CinemaProFirstBootActivity;
import com.sonymobile.cinemapro.SettingInfoActivity;
import com.sonymobile.cinemapro.common.util.ArchiveIntents;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.CaptureFps;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.configuration.parameters.MfHdrMode;
import com.sonymobile.cinemapro.configuration.parameters.Peaking;
import com.sonymobile.cinemapro.configuration.parameters.PeakingColor;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingResource;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.configuration.parameters.VideoHdr;
import com.sonymobile.cinemapro.configuration.parameters.VideoSize;
import com.sonymobile.cinemapro.configuration.parameters.VideoStabilizer;
import com.sonymobile.cinemapro.configuration.parameters.WbMode;
import com.sonymobile.cinemapro.configuration.parameters.WbModeExtensionData;
import com.sonymobile.cinemapro.configuration.parameters.WhiteBalance;
import com.sonymobile.cinemapro.configuration.parameters.ZoomRatio;
import com.sonymobile.cinemapro.recorder.AudioDeviceManager;
import com.sonymobile.cinemapro.research.ResearchUtil;
import com.sonymobile.cinemapro.research.parameters.Event;
import com.sonymobile.cinemapro.setting.CinemaSettingKeys;
import com.sonymobile.cinemapro.setting.CinemaSettings;
import com.sonymobile.cinemapro.setting.UserSettings;
import com.sonymobile.cinemapro.setting.parameters.CameraKey;
import com.sonymobile.cinemapro.setting.parameters.CinemaSettingResource;
import com.sonymobile.cinemapro.setting.parameters.RecordButtonPosition;
import com.sonymobile.cinemapro.setting.parameters.RemainingMemoryFormat;
import com.sonymobile.cinemapro.setting.parameters.VolumeKey;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import com.sonymobile.cinemapro.view.messagedialog.DialogId;
import com.sonymobile.cinemapro.view.tutorial.TutorialType;

/* JADX INFO: loaded from: classes.dex */
public class GlobalMenuDialog extends BaseDialog {
    private static final float FONT_SCALE_HUGE = 1.3f;
    private UserSettings mUserSettings;

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected int getTitleId() {
        return C1007R.string.cinema_rec_2nd_menu_title_txt;
    }

    @Override // androidx.fragment.app.Fragment
    public void onAttach(Context context) {
        super.onAttach(context);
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
        UserSettingValue userSettingValue;
        super.onActivityCreated(bundle);
        if (this.mCameraAccessor != null) {
            this.mUserSettings = this.mCameraAccessor.getUserSettings();
        }
        View view = getView();
        if (view == null) {
            return;
        }
        final Lens lens = (Lens) this.mUserSettings.get(UserSettingKey.LENS);
        float f = getContext().getResources().getConfiguration().fontScale;
        View viewFindViewById = view.findViewById(C1007R.id.open_project);
        if (viewFindViewById != null) {
            viewFindViewById.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    GlobalMenuDialog.this.mCameraAccessor.requestProjectPickerActivity();
                }
            });
        }
        View viewFindViewById2 = view.findViewById(C1007R.id.cinema_archive);
        if (viewFindViewById2 != null) {
            viewFindViewById2.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog.2
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    ArchiveIntents.startTopActivity(GlobalMenuDialog.this.getActivity(), GlobalMenuDialog.this.mCameraAccessor.getCurrentStorageType());
                }
            });
        }
        View viewFindViewById3 = view.findViewById(C1007R.id.stabilizer);
        final TextView textView = (TextView) view.findViewById(C1007R.id.stabilizer_value);
        if (f >= FONT_SCALE_HUGE) {
            viewFindViewById3.setMinimumHeight(getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_item_with_value_font_largest_height));
        }
        boolean zIsStabilizerSupported = isStabilizerSupported();
        if (zIsStabilizerSupported) {
            userSettingValue = this.mUserSettings.get(UserSettingKey.VIDEO_STABILIZER);
        } else {
            userSettingValue = VideoStabilizer.OFF;
        }
        textView.setText(UserSettingResource.getShortStringResId(userSettingValue));
        textView.setEnabled(zIsStabilizerSupported);
        viewFindViewById3.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                if (!GlobalMenuDialog.this.isStabilizerSupported()) {
                    MfHdrMode mfHdrMode = (MfHdrMode) GlobalMenuDialog.this.mUserSettings.get(UserSettingKey.VIDEO_MFHDR);
                    VideoSize videoSize = (VideoSize) GlobalMenuDialog.this.mUserSettings.get(UserSettingKey.VIDEO_SIZE);
                    CaptureFps captureFps = (CaptureFps) GlobalMenuDialog.this.mUserSettings.get(UserSettingKey.CAPTURE_FPS);
                    boolean zBooleanValue = CameraInfoUtil.isHybridZoomSupported(lens.getCapturingMode()).booleanValue();
                    if (mfHdrMode == MfHdrMode.ON && PlatformCapability.isMultiFrameHdrModeSupported(CameraInfoUtil.getCameraId(lens.getCapturingMode()), videoSize, captureFps.getCaptureFpsIntValue(), zBooleanValue)) {
                        GlobalMenuDialog.this.mMessageable.requestShowDialog(DialogId.UNABLE_TO_CHANGE_STABILIZER_WITH_DYNAMIC_RANGE);
                        return;
                    } else {
                        GlobalMenuDialog.this.mMessageable.requestShowDialog(DialogId.UNABLE_TO_CHANGE_STABILIZER);
                        return;
                    }
                }
                if (GlobalMenuDialog.this.mUserSettings.get(UserSettingKey.VIDEO_STABILIZER) == VideoStabilizer.OFF) {
                    textView.setText(UserSettingResource.getShortStringResId(VideoStabilizer.ON));
                    GlobalMenuDialog.this.mUserSettings.set(VideoStabilizer.ON);
                    ResearchUtil.getInstance().setSettingsValue(VideoStabilizer.OFF, VideoStabilizer.ON, Event.ChangeSettingAction.SET, Event.ChangeLocation.MENU);
                } else {
                    textView.setText(UserSettingResource.getShortStringResId(VideoStabilizer.OFF));
                    GlobalMenuDialog.this.mUserSettings.set(VideoStabilizer.OFF);
                    ResearchUtil.getInstance().setSettingsValue(VideoStabilizer.ON, VideoStabilizer.OFF, Event.ChangeSettingAction.SET, Event.ChangeLocation.MENU);
                }
            }
        });
        boolean zIsMultiFrameHdrModeSupported = PlatformCapability.isMultiFrameHdrModeSupported(CameraInfoUtil.getCameraId(lens.getCapturingMode()));
        View viewFindViewById4 = getView().findViewById(C1007R.id.hdr_quality_area);
        View viewFindViewById5 = getView().findViewById(C1007R.id.hdr_quality);
        View viewFindViewById6 = getView().findViewById(C1007R.id.hdr_quality_info_button);
        if (!zIsMultiFrameHdrModeSupported) {
            viewFindViewById4.setVisibility(8);
        } else {
            viewFindViewById4.setVisibility(0);
        }
        if (f >= FONT_SCALE_HUGE) {
            viewFindViewById5.setMinimumHeight(getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_item_with_value_font_largest_height));
        }
        final boolean zIsMultiFrameHdrModeSupported2 = PlatformCapability.isMultiFrameHdrModeSupported(CameraInfoUtil.getCameraId(lens.getCapturingMode()), (VideoSize) this.mUserSettings.get(UserSettingKey.VIDEO_SIZE), ((CaptureFps) this.mUserSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), CameraInfoUtil.isHybridZoomSupported(lens.getCapturingMode()).booleanValue());
        final TextView textView2 = (TextView) getView().findViewById(C1007R.id.hdr_quality_value);
        if (!zIsMultiFrameHdrModeSupported2) {
            textView2.setText(UserSettingResource.getShortStringResId(MfHdrMode.OFF));
        } else {
            textView2.setText(UserSettingResource.getShortStringResId(this.mUserSettings.get(UserSettingKey.VIDEO_MFHDR)));
        }
        textView2.setEnabled(zIsMultiFrameHdrModeSupported2);
        viewFindViewById5.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                if (!zIsMultiFrameHdrModeSupported2) {
                    if (CameraInfoUtil.isHybridZoomSupported(lens.getCapturingMode()).booleanValue()) {
                        GlobalMenuDialog.this.mMessageable.requestShowDialog(DialogId.UNABLE_TO_CHANGE_STABILIZER);
                        return;
                    } else {
                        GlobalMenuDialog.this.mMessageable.requestShowDialog(DialogId.UNABLE_TO_CHANGE_HDR_QUALITY);
                        return;
                    }
                }
                if (GlobalMenuDialog.this.mUserSettings.get(UserSettingKey.VIDEO_MFHDR) == MfHdrMode.OFF) {
                    GlobalMenuDialog.this.mMessageable.requestShowDialog(DialogId.MULTI_FRAME_HDR_DESCRIPTION);
                    textView2.setText(UserSettingResource.getShortStringResId(MfHdrMode.ON));
                    GlobalMenuDialog.this.mUserSettings.set(MfHdrMode.ON);
                    if (!GlobalMenuDialog.this.isStabilizerSupported()) {
                        textView.setText(UserSettingResource.getShortStringResId(VideoStabilizer.OFF));
                        textView.setEnabled(false);
                    }
                    ResearchUtil.getInstance().setSettingsValue(MfHdrMode.OFF, MfHdrMode.ON, Event.ChangeSettingAction.SET, Event.ChangeLocation.MENU);
                    return;
                }
                textView2.setText(UserSettingResource.getShortStringResId(MfHdrMode.OFF));
                GlobalMenuDialog.this.mUserSettings.set(MfHdrMode.OFF);
                if (GlobalMenuDialog.this.isStabilizerSupported()) {
                    textView.setText(UserSettingResource.getShortStringResId(GlobalMenuDialog.this.mUserSettings.get(UserSettingKey.VIDEO_STABILIZER)));
                    textView.setEnabled(true);
                }
                ResearchUtil.getInstance().setSettingsValue(MfHdrMode.ON, MfHdrMode.OFF, Event.ChangeSettingAction.SET, Event.ChangeLocation.MENU);
            }
        });
        viewFindViewById6.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                Intent intent = new Intent(GlobalMenuDialog.this.getActivity(), (Class<?>) SettingInfoActivity.class);
                intent.putExtra(SettingInfoActivity.KEY_TUTORIAL_TYPE, TutorialType.MFHDR_SETTING_WIZARD);
                GlobalMenuDialog.this.getActivity().startActivity(intent);
            }
        });
        View viewFindViewById7 = getView().findViewById(C1007R.id.wb_mode);
        if (PlatformCapability.isWbTemperatureSupported(CameraInfoUtil.getCameraId(lens.getCapturingMode()))) {
            viewFindViewById7.setVisibility(0);
            final TextView textView3 = (TextView) getView().findViewById(C1007R.id.wb_mode_value);
            if (f >= FONT_SCALE_HUGE) {
                viewFindViewById7.setMinimumHeight(getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_item_with_value_font_largest_height));
            }
            if (textView3 != null) {
                textView3.setText(UserSettingResource.getShortStringResId(this.mUserSettings.get(UserSettingKey.WB_MODE)));
                viewFindViewById7.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog.6
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view2) {
                        if (GlobalMenuDialog.this.mUserSettings.get(UserSettingKey.WB_MODE) == WbMode.TEMPERATURE) {
                            textView3.setText(UserSettingResource.getShortStringResId(WbMode.PRESET));
                            GlobalMenuDialog.this.mUserSettings.set(WbMode.PRESET);
                            ResearchUtil.getInstance().setSettingsValue(WbMode.TEMPERATURE, WbMode.PRESET, Event.ChangeSettingAction.SET, Event.ChangeLocation.MENU);
                        } else {
                            textView3.setText(UserSettingResource.getShortStringResId(WbMode.TEMPERATURE));
                            GlobalMenuDialog.this.mUserSettings.set(WbMode.TEMPERATURE);
                            ResearchUtil.getInstance().setSettingsValue(WbMode.PRESET, WbMode.TEMPERATURE, Event.ChangeSettingAction.SET, Event.ChangeLocation.MENU);
                        }
                        WhiteBalance whiteBalance = ((WbModeExtensionData) GlobalMenuDialog.this.mUserSettings.getExtensionValue(UserSettingKey.WB_MODE)).getWhiteBalance((WbMode) GlobalMenuDialog.this.mUserSettings.get(UserSettingKey.WB_MODE));
                        if (whiteBalance != null) {
                            GlobalMenuDialog.this.mUserSettings.set(whiteBalance);
                        }
                    }
                });
            }
        } else {
            viewFindViewById7.setVisibility(8);
        }
        View viewFindViewById8 = getView().findViewById(C1007R.id.exposure_info_view);
        if (f >= FONT_SCALE_HUGE) {
            viewFindViewById8.setMinimumHeight(getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_item_with_value_font_largest_height));
        }
        View viewFindViewById9 = getView().findViewById(C1007R.id.record_button_position);
        final TextView textView4 = (TextView) getView().findViewById(C1007R.id.record_button_position_value);
        if (f >= FONT_SCALE_HUGE) {
            viewFindViewById9.setMinimumHeight(getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_item_with_value_font_largest_height));
        }
        if (viewFindViewById9 != null && textView4 != null) {
            textView4.setText(CinemaSettingResource.getShortStringResId((RecordButtonPosition) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_RECORD_BUTTON_POSITION)));
            viewFindViewById9.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog.7
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    RecordButtonPosition recordButtonPosition = (RecordButtonPosition) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_RECORD_BUTTON_POSITION);
                    RecordButtonPosition nextRecordButtonPosition = GlobalMenuDialog.this.getNextRecordButtonPosition(recordButtonPosition);
                    CinemaSettings.getInstance().set(CinemaSettingKeys.KEY_RECORD_BUTTON_POSITION, nextRecordButtonPosition);
                    textView4.setText(CinemaSettingResource.getShortStringResId(nextRecordButtonPosition));
                    ResearchUtil.getInstance().sendRecordButtonPositionChangeEvent(Event.RecordButtonPosition.RECORD_BUTTON_POSITION.toString(), recordButtonPosition, nextRecordButtonPosition, Event.ChangeLocation.MENU);
                }
            });
        }
        View viewFindViewById10 = getView().findViewById(C1007R.id.disp_custom);
        if (viewFindViewById10 != null) {
            viewFindViewById10.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog.8
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    GlobalMenuDialog.this.showDialog(new DispCustomDialog(), BaseDialog.TAG_SETTING_DIALOG, 101);
                }
            });
        }
        if (PlatformCapability.isPeakingSupported(CameraInfoUtil.getCameraId(lens.getCapturingMode()))) {
            final View viewFindViewById11 = getView().getRootView().findViewById(C1007R.id.grab);
            final ImageView imageView = (ImageView) getView().getRootView().findViewById(C1007R.id.grab_image);
            final TextView textView5 = (TextView) getView().getRootView().findViewById(C1007R.id.grab_text);
            View viewFindViewById12 = getView().findViewById(C1007R.id.peaking);
            final TextView textView6 = (TextView) getView().findViewById(C1007R.id.peaking_value);
            viewFindViewById12.setVisibility(0);
            textView6.setText(UserSettingResource.getShortStringResId(this.mUserSettings.get(UserSettingKey.PEAKING)));
            viewFindViewById12.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog.9
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    Peaking peaking = (Peaking) GlobalMenuDialog.this.mUserSettings.get(UserSettingKey.PEAKING);
                    Peaking nextPeaking = GlobalMenuDialog.this.getNextPeaking(peaking);
                    textView6.setText(UserSettingResource.getShortStringResId(nextPeaking));
                    GlobalMenuDialog.this.mUserSettings.set(nextPeaking);
                    if (Peaking.ON.equals(nextPeaking)) {
                        viewFindViewById11.setActivated(false);
                        imageView.setActivated(false);
                        textView5.setAlpha(0.4f);
                    } else {
                        viewFindViewById11.setActivated(true);
                        imageView.setActivated(true);
                        textView5.setAlpha(1.0f);
                    }
                    ResearchUtil.getInstance().setSettingsValue(peaking, nextPeaking, Event.ChangeSettingAction.SET, Event.ChangeLocation.MENU);
                }
            });
            if (f >= FONT_SCALE_HUGE) {
                viewFindViewById12.setMinimumHeight(getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_item_with_value_font_largest_height));
            }
            View viewFindViewById13 = getView().findViewById(C1007R.id.peaking_color);
            viewFindViewById13.setVisibility(0);
            final TextView textView7 = (TextView) getView().findViewById(C1007R.id.peaking_color_value);
            textView7.setText(UserSettingResource.getShortStringResId(this.mUserSettings.get(UserSettingKey.PEAKING_COLOR)));
            viewFindViewById13.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog.10
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    PeakingColor peakingColor = (PeakingColor) GlobalMenuDialog.this.mUserSettings.get(UserSettingKey.PEAKING_COLOR);
                    PeakingColor nextPeakingColor = GlobalMenuDialog.this.getNextPeakingColor(peakingColor);
                    textView7.setText(UserSettingResource.getShortStringResId(nextPeakingColor));
                    GlobalMenuDialog.this.mUserSettings.set(nextPeakingColor);
                    ResearchUtil.getInstance().setSettingsValue(peakingColor, nextPeakingColor, Event.ChangeSettingAction.SET, Event.ChangeLocation.MENU);
                }
            });
            if (f >= FONT_SCALE_HUGE) {
                viewFindViewById13.setMinimumHeight(getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_item_with_value_font_largest_height));
            }
        }
        View viewFindViewById14 = getView().findViewById(C1007R.id.spirit_level_calibration);
        if (viewFindViewById14 != null) {
            viewFindViewById14.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog.11
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    GlobalMenuDialog.this.getActivity().startActivityForResult(new Intent(GlobalMenuDialog.this.getActivity(), (Class<?>) SpiritLevelCalibrationActivity.class), 23);
                }
            });
        }
        View viewFindViewById15 = view.findViewById(C1007R.id.tutorial);
        if (viewFindViewById15 != null) {
            viewFindViewById15.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog.12
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    GlobalMenuDialog.this.startActivity(new Intent(GlobalMenuDialog.this.getActivity(), (Class<?>) CinemaProFirstBootActivity.class));
                }
            });
        }
        View viewFindViewById16 = getView().findViewById(C1007R.id.audio_setting);
        if (viewFindViewById16 != null) {
            viewFindViewById16.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog.13
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    if (AudioDeviceManager.getInstance().isEnabled()) {
                        FragmentManager fragmentManager = GlobalMenuDialog.this.getFragmentManager();
                        if (fragmentManager != null) {
                            FragmentTransaction fragmentTransactionBeginTransaction = fragmentManager.beginTransaction();
                            fragmentTransactionBeginTransaction.add(C1007R.id.entire_setting_dialog, new AudioLevelSettingDialog(), BaseDialog.TAG_SETTING_DIALOG);
                            fragmentTransactionBeginTransaction.commit();
                            return;
                        }
                        return;
                    }
                    GlobalMenuDialog.this.mMessageable.requestShowDialog(DialogId.UNABLE_TO_SELECT_SETTING_DUE_TO_FPS_SETTING);
                }
            });
        }
        View viewFindViewById17 = view.findViewById(C1007R.id.accessibility);
        if (viewFindViewById17 != null) {
            if (CommonUtility.isCtaPackageInstalled(getContext())) {
                viewFindViewById17.setVisibility(8);
            } else {
                viewFindViewById17.setVisibility(0);
                viewFindViewById17.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog.14
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view2) {
                        if (GlobalMenuDialog.this.mMessageable != null) {
                            GlobalMenuDialog.this.mMessageable.requestShowDialog(DialogId.ACCESSIBILITY);
                        }
                    }
                });
            }
        }
        View viewFindViewById18 = view.findViewById(C1007R.id.cinemaTips);
        if (viewFindViewById18 != null) {
            viewFindViewById18.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog.15
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    try {
                        GlobalMenuDialog.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(GlobalMenuDialog.this.getString(C1007R.string.cinema_rec_2nd_value_tips_cinematography_url))));
                    } catch (ActivityNotFoundException unused) {
                    }
                    ResearchUtil.getInstance().sendChangeTipsEvent();
                }
            });
        }
        View viewFindViewById19 = view.findViewById(C1007R.id.privacy_policy);
        if (viewFindViewById19 != null) {
            viewFindViewById19.setVisibility(CommonUtility.isCtaPackageInstalled(getContext()) ? 0 : 8);
            viewFindViewById19.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog.16
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    if (GlobalMenuDialog.this.mMessageable != null) {
                        if (((Boolean) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_ACCEPT_CTA_PRIVACY_POLICY)).booleanValue()) {
                            GlobalMenuDialog.this.mMessageable.requestShowDialog(DialogId.ACCEPT_PRIVACY_POLICY);
                        } else {
                            GlobalMenuDialog.this.mMessageable.requestShowDialog(DialogId.DECLINE_PRIVACY_POLICY);
                        }
                    }
                }
            });
        }
        View viewFindViewById20 = view.findViewById(C1007R.id.software_license);
        if (viewFindViewById20 != null) {
            viewFindViewById20.setVisibility(CommonUtility.isSystemApp(getContext()) ? 8 : 0);
            viewFindViewById20.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog.17
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    if (GlobalMenuDialog.this.mMessageable != null) {
                        GlobalMenuDialog.this.mMessageable.requestShowDialog(DialogId.SOFTWARE_LICENSE);
                    }
                }
            });
        }
        View viewFindViewById21 = getView().findViewById(C1007R.id.camera_key_assign);
        final TextView textView8 = (TextView) view.findViewById(C1007R.id.camera_key_value);
        if (f >= FONT_SCALE_HUGE) {
            viewFindViewById21.setMinimumHeight(getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_item_with_value_font_largest_height));
        }
        if (viewFindViewById21 != null && textView8 != null) {
            textView8.setText(CinemaSettingResource.getShortStringResId((CameraKey) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_CAMERA_KEY)));
            viewFindViewById21.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog.18
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    CameraKey cameraKey = (CameraKey) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_CAMERA_KEY);
                    CameraKey nextCameraKey = GlobalMenuDialog.this.getNextCameraKey(cameraKey);
                    CinemaSettings.getInstance().set(CinemaSettingKeys.KEY_CAMERA_KEY, nextCameraKey);
                    textView8.setText(CinemaSettingResource.getShortStringResId(nextCameraKey));
                    ResearchUtil.getInstance().sendCameraKeyChangeEvent(Event.CameraKey.CAMERA_KEY.toString(), cameraKey, nextCameraKey, Event.ChangeLocation.MENU);
                }
            });
        }
        View viewFindViewById22 = getView().findViewById(C1007R.id.volume_key_assign);
        final TextView textView9 = (TextView) view.findViewById(C1007R.id.volume_key_value);
        if (f >= FONT_SCALE_HUGE) {
            viewFindViewById22.setMinimumHeight(getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_item_with_value_font_largest_height));
        }
        if (viewFindViewById22 != null && textView9 != null) {
            textView9.setText(CinemaSettingResource.getShortStringResId((VolumeKey) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_VOLUME_KEY)));
            viewFindViewById22.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog.19
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    VolumeKey volumeKey = (VolumeKey) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_VOLUME_KEY);
                    VolumeKey nextVolumeKey = GlobalMenuDialog.this.getNextVolumeKey(volumeKey);
                    CinemaSettings.getInstance().set(CinemaSettingKeys.KEY_VOLUME_KEY, nextVolumeKey);
                    textView9.setText(CinemaSettingResource.getShortStringResId(nextVolumeKey));
                    ResearchUtil.getInstance().sendVolumeKeyChangeEvent(Event.VolumeKey.VOLUME_KEY.toString(), volumeKey, nextVolumeKey, Event.ChangeLocation.MENU);
                }
            });
        }
        View viewFindViewById23 = getView().findViewById(C1007R.id.remaining_memory_format);
        final TextView textView10 = (TextView) getView().findViewById(C1007R.id.remaining_memory_format_value);
        if (f >= FONT_SCALE_HUGE) {
            viewFindViewById23.setMinimumHeight(getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_item_with_value_font_largest_height));
        }
        if (viewFindViewById23 != null && textView10 != null) {
            textView10.setText(CinemaSettingResource.getShortStringResId((RemainingMemoryFormat) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_REMAINING_MEMORY_FORMAT)));
            viewFindViewById23.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog.20
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    RemainingMemoryFormat remainingMemoryFormat = (RemainingMemoryFormat) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_REMAINING_MEMORY_FORMAT);
                    RemainingMemoryFormat nextRemainingMemoryFormat = GlobalMenuDialog.this.getNextRemainingMemoryFormat(remainingMemoryFormat);
                    CinemaSettings.getInstance().set(CinemaSettingKeys.KEY_REMAINING_MEMORY_FORMAT, nextRemainingMemoryFormat);
                    textView10.setText(CinemaSettingResource.getShortStringResId(nextRemainingMemoryFormat));
                    ResearchUtil.getInstance().sendRemainingMemoryFormatChangeEvent(Event.RemainingMemoryFormat.REMAINING_MEMORY_FORMAT.toString(), remainingMemoryFormat, nextRemainingMemoryFormat, Event.ChangeLocation.MENU);
                }
            });
            View viewFindViewById24 = view.findViewById(C1007R.id.save_current_settings);
            if (viewFindViewById24 != null) {
                viewFindViewById24.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog.21
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view2) {
                        GlobalMenuDialog.this.mCameraAccessor.requestLaunchSaveSettingsActivity();
                    }
                });
            }
            View viewFindViewById25 = view.findViewById(C1007R.id.memory_recall_settings);
            if (viewFindViewById25 != null) {
                viewFindViewById25.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog.22
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view2) {
                        GlobalMenuDialog.this.mCameraAccessor.requestLaunchRecallSettingsActivity();
                    }
                });
            }
        }
        if (f >= FONT_SCALE_HUGE) {
            adjustLayout();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isStabilizerSupported() {
        return VideoStabilizer.isStabilizerSupported(((Lens) this.mUserSettings.get(UserSettingKey.LENS)).getCapturingMode(), (VideoSize) this.mUserSettings.get(UserSettingKey.VIDEO_SIZE), (VideoHdr) this.mUserSettings.get(UserSettingKey.VIDEO_HDR), ((CaptureFps) this.mUserSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), (MfHdrMode) this.mUserSettings.get(UserSettingKey.VIDEO_MFHDR));
    }

    private void adjustLayout() {
        final int[] iArr = {C1007R.id.open_project_title, C1007R.id.cinema_archive, C1007R.id.disp_custom, C1007R.id.spirit_level_calibration, C1007R.id.audio_setting, C1007R.id.save_current_settings, C1007R.id.memory_recall_settings, C1007R.id.tutorial, C1007R.id.cinemaTips, C1007R.id.accessibility, C1007R.id.software_license, C1007R.id.privacy_policy};
        getView().getViewTreeObserver().addOnGlobalLayoutListener(new ViewTreeObserver.OnGlobalLayoutListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog.23
            @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
            public void onGlobalLayout() {
                GlobalMenuDialog.this.getView().getViewTreeObserver().removeGlobalOnLayoutListener(this);
                for (int i : iArr) {
                    TextView textView = (TextView) GlobalMenuDialog.this.getView().findViewById(i);
                    if (textView.getPaint().measureText(textView.getText().toString()) > textView.getWidth()) {
                        textView.setMinimumHeight(GlobalMenuDialog.this.getResources().getDimensionPixelSize(C1007R.dimen.f192x1df7fa1c));
                    } else {
                        textView.setMinimumHeight(GlobalMenuDialog.this.getResources().getDimensionPixelSize(C1007R.dimen.f191x538bff42));
                    }
                }
            }
        });
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected View getCustomView(LayoutInflater layoutInflater, ViewGroup viewGroup) {
        return layoutInflater.inflate(C1007R.layout.dialog_global_menu, viewGroup, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public RecordButtonPosition getNextRecordButtonPosition(RecordButtonPosition recordButtonPosition) {
        if (C132524.f310xb81fbeb2[recordButtonPosition.ordinal()] == 1) {
            return RecordButtonPosition.UPPER;
        }
        return RecordButtonPosition.LOWER;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public CameraKey getNextCameraKey(CameraKey cameraKey) {
        int i = C132524.$SwitchMap$com$sonymobile$cinemapro$setting$parameters$CameraKey[cameraKey.ordinal()];
        if (i == 1) {
            return CameraKey.GRAB;
        }
        if (i == 2) {
            return CameraKey.OFF;
        }
        if (i == 3) {
            return CameraKey.RECORDING;
        }
        return CameraKey.RECORDING;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public VolumeKey getNextVolumeKey(VolumeKey volumeKey) {
        int i = C132524.$SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey[volumeKey.ordinal()];
        if (i == 1) {
            return VolumeKey.VOLUME;
        }
        if (i == 2) {
            return VolumeKey.FOCUS;
        }
        if (i == 3) {
            if (ZoomRatio.isOpticalZoomSupported()) {
                return VolumeKey.ZOOM;
            }
            return VolumeKey.OFF;
        }
        if (i == 4) {
            return VolumeKey.OFF;
        }
        if (i == 5) {
            return VolumeKey.RECORDING;
        }
        return VolumeKey.OFF;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public RemainingMemoryFormat getNextRemainingMemoryFormat(RemainingMemoryFormat remainingMemoryFormat) {
        int i = C132524.f311x310278a8[remainingMemoryFormat.ordinal()];
        if (i == 1) {
            return RemainingMemoryFormat.TIME;
        }
        if (i == 2) {
            return RemainingMemoryFormat.CAPACITY;
        }
        return RemainingMemoryFormat.TIME;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Peaking getNextPeaking(Peaking peaking) {
        int i = C132524.f308xdb74baf7[peaking.ordinal()];
        if (i == 1) {
            return Peaking.OFF;
        }
        if (i == 2) {
            return Peaking.ON;
        }
        return Peaking.OFF;
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog$24 */
    static /* synthetic */ class C132524 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Peaking */
        static final /* synthetic */ int[] f308xdb74baf7;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$PeakingColor */
        static final /* synthetic */ int[] f309x3bd0c6ac;
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$setting$parameters$CameraKey;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$setting$parameters$RecordButtonPosition */
        static final /* synthetic */ int[] f310xb81fbeb2;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$setting$parameters$RemainingMemoryFormat */
        static final /* synthetic */ int[] f311x310278a8;
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey;

        static {
            int[] iArr = new int[PeakingColor.values().length];
            f309x3bd0c6ac = iArr;
            try {
                iArr[PeakingColor.WHITE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f309x3bd0c6ac[PeakingColor.RED.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f309x3bd0c6ac[PeakingColor.YELLOW.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f309x3bd0c6ac[PeakingColor.BLUE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            int[] iArr2 = new int[Peaking.values().length];
            f308xdb74baf7 = iArr2;
            try {
                iArr2[Peaking.ON.ordinal()] = 1;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f308xdb74baf7[Peaking.OFF.ordinal()] = 2;
            } catch (NoSuchFieldError unused6) {
            }
            int[] iArr3 = new int[RemainingMemoryFormat.values().length];
            f311x310278a8 = iArr3;
            try {
                iArr3[RemainingMemoryFormat.CAPACITY.ordinal()] = 1;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f311x310278a8[RemainingMemoryFormat.TIME.ordinal()] = 2;
            } catch (NoSuchFieldError unused8) {
            }
            int[] iArr4 = new int[VolumeKey.values().length];
            $SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey = iArr4;
            try {
                iArr4[VolumeKey.RECORDING.ordinal()] = 1;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey[VolumeKey.VOLUME.ordinal()] = 2;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey[VolumeKey.FOCUS.ordinal()] = 3;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey[VolumeKey.ZOOM.ordinal()] = 4;
            } catch (NoSuchFieldError unused12) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey[VolumeKey.OFF.ordinal()] = 5;
            } catch (NoSuchFieldError unused13) {
            }
            int[] iArr5 = new int[CameraKey.values().length];
            $SwitchMap$com$sonymobile$cinemapro$setting$parameters$CameraKey = iArr5;
            try {
                iArr5[CameraKey.RECORDING.ordinal()] = 1;
            } catch (NoSuchFieldError unused14) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$CameraKey[CameraKey.GRAB.ordinal()] = 2;
            } catch (NoSuchFieldError unused15) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$CameraKey[CameraKey.OFF.ordinal()] = 3;
            } catch (NoSuchFieldError unused16) {
            }
            int[] iArr6 = new int[RecordButtonPosition.values().length];
            f310xb81fbeb2 = iArr6;
            try {
                iArr6[RecordButtonPosition.LOWER.ordinal()] = 1;
            } catch (NoSuchFieldError unused17) {
            }
            try {
                f310xb81fbeb2[RecordButtonPosition.UPPER.ordinal()] = 2;
            } catch (NoSuchFieldError unused18) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public PeakingColor getNextPeakingColor(PeakingColor peakingColor) {
        int i = C132524.f309x3bd0c6ac[peakingColor.ordinal()];
        if (i == 1) {
            return PeakingColor.RED;
        }
        if (i == 2) {
            return PeakingColor.YELLOW;
        }
        if (i == 3) {
            return PeakingColor.BLUE;
        }
        if (i == 4) {
            return PeakingColor.WHITE;
        }
        return PeakingColor.WHITE;
    }
}
