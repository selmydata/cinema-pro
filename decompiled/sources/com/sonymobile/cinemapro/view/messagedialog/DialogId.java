package com.sonymobile.cinemapro.view.messagedialog;

import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.setting.CinemaSettingKeys;

/* JADX INFO: loaded from: classes.dex */
public enum DialogId {
    ERROR_RECORDING_EXTERNAL_APP(MessagePriority.NORMAL, C1007R.string.cinema_rec_error_dialog_title_txt, C1007R.string.cinema_rec_error_dialog_external_rec_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.USE_DEFAULT, null),
    MAX_CLIP_NUMBER_REACHED_FOR_RECORDING(MessagePriority.NORMAL, C1007R.string.cinema_rec_error_dialog_title_txt, C1007R.string.cinema_rec_error_dialog_max_file_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    MEMORY_FULL(MessagePriority.NORMAL, C1007R.string.cinema_rec_memory_error_dialog_title_txt, C1007R.string.cinema_rec_memory_error_dialog_full_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.USE_DEFAULT, null),
    MEMORY_UNAVAILABLE_FATAL(MessagePriority.NORMAL, C1007R.string.cinema_rec_memory_error_dialog_title_txt, C1007R.string.cinema_rec_memory_error_dialog_unavailable_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.USE_DEFAULT, null),
    MEMORY_UNAVAILABLE(MessagePriority.NORMAL, C1007R.string.cinema_rec_memory_error_dialog_title_txt, C1007R.string.cinema_rec_memory_error_dialog_unavailable_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.USE_DEFAULT, null),
    THERMAL_CRITICAL_ON_LAUNCH(MessagePriority.IMMEDIATELY, C1007R.string.cinema_rec_error_dialog_title_txt, C1007R.string.cinema_rec_error_dialog_high_temp_launch_txt, -1, -1, -1, Cancelable.FALSE, Cancelable.FALSE, null),
    THERMAL_CRITICAL(MessagePriority.IMMEDIATELY, C1007R.string.cinema_rec_error_dialog_note_title_txt, C1007R.string.cinema_rec_error_dialog_high_temp_shutting_down_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    LOW_BATTERY_CRITICAL_ON_IDLE(MessagePriority.IMMEDIATELY, C1007R.string.cinema_rec_error_dialog_title_txt, C1007R.string.cinema_rec_error_dialog_low_batt_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    LOW_BATTERY_CRITICAL_ON_RECORDING(MessagePriority.IMMEDIATELY, C1007R.string.cinema_rec_error_dialog_title_txt, C1007R.string.cinema_rec_error_dialog_low_batt_in_recording_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    ERROR_USE_OF_CAMERA_RESTRICTED(MessagePriority.IMMEDIATELY, C1007R.string.cinema_rec_error_dialog_title_txt, C1007R.string.cinema_rec_error_dialog_not_authorized_txt, -1, -1, -1, Cancelable.TRUE, Cancelable.USE_DEFAULT, null),
    ERROR_IN_USE_BY_ANOTHER_APPLICATION(MessagePriority.IMMEDIATELY, C1007R.string.cinema_rec_error_dialog_title_txt, C1007R.string.cinema_rec_error_dialog_not_available_txt, -1, -1, -1, Cancelable.TRUE, Cancelable.USE_DEFAULT, null),
    ERROR_UNKNOWN(MessagePriority.IMMEDIATELY, C1007R.string.cinema_rec_error_dialog_title_txt, C1007R.string.cinema_rec_error_dialog_not_available_txt, -1, -1, -1, Cancelable.FALSE, Cancelable.USE_DEFAULT, null),
    MAX_DURATION_REACHED(MessagePriority.NORMAL, C1007R.string.cinema_rec_error_dialog_note_title_txt, C1007R.string.cinema_rec_error_dialog_max_recording_time_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.FALSE, Cancelable.USE_DEFAULT, null),
    MAX_FILESIZE_REACHED(MessagePriority.NORMAL, C1007R.string.cinema_rec_memory_error_dialog_title_txt, C1007R.string.cinema_rec_error_dialog_max_file_size_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    SOFTWARE_LICENSE(MessagePriority.NORMAL, C1007R.string.cinema_rec_dialog_sw_license_txt, -1, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    MAX_CLIP_NUMBER_REACHED_FOR_CAPTURE(MessagePriority.NORMAL, C1007R.string.cinema_rec_error_dialog_title_txt, C1007R.string.cinema_rec_error_dialog_max_file_grab_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    PROJECT_LOAD_FAILED(MessagePriority.NORMAL, C1007R.string.cinema_rec_error_dialog_title_txt, C1007R.string.cinema_rec_error_dialog_loading_project_info_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    UNABLE_TO_SELECT_SETTING_DUE_TO_RESOLUTION_SETTING(MessagePriority.NORMAL, -1, C1007R.string.cinema_rec_description_error_restriction_resolution_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    UNABLE_TO_SELECT_SETTING_DUE_TO_RESOLUTION_SETTING_AFTER_REC(MessagePriority.NORMAL, -1, C1007R.string.cinema_rec_description_error_restriction_resolution_after_txt, -1, C1007R.string.cine_arch_dialog_button_close_txt, C1007R.string.cinema_rec_dialog_button_create_project_txt, Cancelable.TRUE, Cancelable.FALSE, null),
    UNABLE_TO_SELECT_SETTING_DUE_TO_FPS_SETTING(MessagePriority.NORMAL, -1, C1007R.string.cinema_rec_description_error_selected_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    UNABLE_TO_SELECT_SETTING_DUE_TO_PROJECT_FPS_SETTING(MessagePriority.NORMAL, -1, C1007R.string.cinema_rec_description_error_restriction_project_fps_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    UNABLE_TO_SELECT_SETTING_DUE_TO_PROJECT_FPS_SETTING_AFTER_REC(MessagePriority.NORMAL, -1, C1007R.string.cinema_rec_description_error_restriction_project_fps_after_txt, -1, C1007R.string.cine_arch_dialog_button_close_txt, C1007R.string.cinema_rec_dialog_button_create_project_txt, Cancelable.TRUE, Cancelable.FALSE, null),
    UNABLE_TO_SELECT_PROJECT_SETTING_DUE_TO_AFTER_REC(MessagePriority.NORMAL, -1, C1007R.string.cinema_rec_description_error_after_rec_change_txt, -1, C1007R.string.cine_arch_dialog_button_close_txt, C1007R.string.cinema_rec_dialog_button_create_project_txt, Cancelable.TRUE, Cancelable.FALSE, null),
    SLOW_VIDEO_RESTRICTION(MessagePriority.NORMAL, -1, C1007R.string.cinema_rec_description_audio_available_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, CinemaSettingKeys.KEY_DO_NOT_SHOW_AGAIN_SLOW_VIDEO_RESTRICTION),
    UNABLE_TO_SELECT_FPS_DUE_TO_PROJECT_FPS_120(MessagePriority.NORMAL, -1, C1007R.string.cinema_rec_description_error_restriction_120fps_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    ACCEPT_PRIVACY_POLICY(MessagePriority.NORMAL, C1007R.string.cinema_rec_dialog_title_privacy_policy_txt, C1007R.string.cinema_rec_accept_privacy_policy_txt, -1, C1007R.string.cinema_rec_button_accept_txt, C1007R.string.cinema_rec_button_decline_txt, Cancelable.TRUE, Cancelable.FALSE, null),
    DECLINE_PRIVACY_POLICY(MessagePriority.NORMAL, C1007R.string.cinema_rec_dialog_title_privacy_policy_txt, C1007R.string.cinema_rec_decline_privacy_policy_txt, -1, C1007R.string.cinema_rec_button_accept_txt, C1007R.string.cinema_rec_button_decline_txt, Cancelable.TRUE, Cancelable.FALSE, null),
    UNABLE_TO_RECORDING_DUE_TO_HIGH_SPEED(MessagePriority.NORMAL, -1, C1007R.string.cinema_rec_error_sd_card_120_fps_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    UNABLE_TO_SELECT_FPS_DUE_TO_RECORDING_SD_CARD(MessagePriority.NORMAL, -1, C1007R.string.cinema_rec_error_sd_card_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    UNABLE_TO_CHANGE_STABILIZER(MessagePriority.NORMAL, -1, C1007R.string.cinema_rec_description_error_disable_stabilizer_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    MEMORY_FULL_SD(MessagePriority.NORMAL, C1007R.string.cinema_rec_memory_error_dialog_title_txt, C1007R.string.cinema_rec_dialog_memory_full_sd_card_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.USE_DEFAULT, null),
    PERSONAL_DATA(MessagePriority.NORMAL, C1007R.string.cinema_rec_personal_data_txt, -1, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    ACCESSIBILITY(MessagePriority.NORMAL, -1, -1, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    UNMOUNTED_SD(MessagePriority.NORMAL, C1007R.string.cinema_rec_memory_error_dialog_title_txt, C1007R.string.cinema_rec_dialog_error_sd_card_insert_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.USE_DEFAULT, null),
    UNAVAILABLE_CHANGE_SETTINGS_DUE_TO_UNMOUNTED_SD(MessagePriority.NORMAL, -1, C1007R.string.cinema_rec_description_error_cannot_change_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    UNABLE_TO_RECORDING_DUE_TO_4K_60FPS(MessagePriority.NORMAL, -1, C1007R.string.cinema_rec_error_sd_card_4k_60_fps_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    UNABLE_TO_SELECT_SETTING_DUE_TO_EXTERNAL_MIC(MessagePriority.NORMAL, -1, C1007R.string.cinema_rec_description_error_cannot_change_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    UNABLE_TO_SELECT_IRIS_SETTING_IN_CURRENT_LENS(MessagePriority.NORMAL, -1, C1007R.string.cinema_rec_description_error_cannot_change_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    HIGH_TEMP_WARNING(MessagePriority.NORMAL, -1, C1007R.string.cinema_rec_error_dialog_high_temp_warning_txt, C1007R.drawable.cine_dialog_high_temp_icn, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, CinemaSettingKeys.KEY_DO_NOT_SHOW_AGAIN_HIGH_TEMP_WARNING),
    MEMORY_RECALL_SETTING_SAVED_SUCCESSFUL(MessagePriority.NORMAL, -1, -1, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    MEMORY_RECALL_SETTING_LOADED_SUCCESSFUL(MessagePriority.NORMAL, -1, -1, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    MEMORY_RECALL_SETTING_LOAD_FAILED(MessagePriority.NORMAL, -1, C1007R.string.cinema_rec_error_dialog_mr_saved_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    UNABLE_TO_CHANGE_HDR_QUALITY(MessagePriority.NORMAL, -1, C1007R.string.cinema_rec_description_error_selected_hdr_quality_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    MULTI_FRAME_HDR_DESCRIPTION(MessagePriority.NORMAL, -1, C1007R.string.cinema_rec_dialog_detail_hdr_quality_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, CinemaSettingKeys.KEY_DO_NOT_SHOW_AGAIN_HDR_HIGH_QUALITY),
    UNABLE_TO_CHANGE_STABILIZER_WITH_DYNAMIC_RANGE(MessagePriority.NORMAL, -1, C1007R.string.cinema_rec_description_error_disable_stabilizer_with_dynamic_range_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    UNABLE_TO_TAKE_GRAB_DUE_TO_PEAKING(MessagePriority.NORMAL, -1, C1007R.string.cinema_rec_error_dialog_peaking_txt, -1, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, Cancelable.TRUE, Cancelable.FALSE, null),
    ERROR_IN_USE_BY_SD_CARD(MessagePriority.IMMEDIATELY, C1007R.string.cinema_rec_error_dialog_title_txt, -1, -1, -1, -1, Cancelable.TRUE, Cancelable.USE_DEFAULT, null);

    final CinemaSettingKeys.Key<Boolean> checkBoxKey;
    final int drawableResourceID;
    final Cancelable isCancelable;
    final Cancelable isCancelableOnTouchOutside;
    final MessagePriority messagePriority;
    final int messageResourceID;
    final int negativeButtonResourceID;
    final int positiveButtonResourceID;
    final int titleResourceID;

    DialogId(MessagePriority messagePriority, int i, int i2, int i3, int i4, int i5, Cancelable cancelable, Cancelable cancelable2, CinemaSettingKeys.Key key) {
        this.messagePriority = messagePriority;
        this.titleResourceID = i;
        this.messageResourceID = i2;
        this.drawableResourceID = i3;
        this.positiveButtonResourceID = i4;
        this.negativeButtonResourceID = i5;
        this.isCancelable = cancelable;
        this.isCancelableOnTouchOutside = cancelable2;
        this.checkBoxKey = key;
    }

    public CinemaSettingKeys.Key<Boolean> getCheckBoxKey() {
        return this.checkBoxKey;
    }
}
