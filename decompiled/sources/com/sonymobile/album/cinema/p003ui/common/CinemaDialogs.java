package com.sonymobile.album.cinema.p003ui.common;

import android.content.Context;
import android.net.Uri;
import android.text.SpannableStringBuilder;
import android.text.format.DateFormat;
import android.text.format.Formatter;
import android.text.style.TextAppearanceSpan;
import androidx.fragment.app.DialogFragment;
import com.sonymobile.album.cinema.C0877R;
import com.sonymobile.album.cinema.common.dialog.AlertDialogFragment;
import com.sonymobile.album.cinema.common.dialog.DialogFragments;
import com.sonymobile.cinemapro.common.util.PermissionUtils;
import com.sonymobile.cinemapro.common.util.media.ContentRecordSettingsItem;
import com.sonymobile.cinemapro.common.util.media.ContentRecordSettingsItemUtils;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.media.parameter.AudioLevel;
import com.sonymobile.cinemapro.common.util.media.parameter.Focus;
import com.sonymobile.cinemapro.common.util.media.parameter.Fps;
import com.sonymobile.cinemapro.common.util.media.parameter.Look;
import com.sonymobile.cinemapro.common.util.media.parameter.ProjectFps;
import com.sonymobile.cinemapro.common.util.media.parameter.Resolution;
import com.sonymobile.cinemapro.common.util.media.parameter.Stabilizer;
import com.sonymobile.cinemapro.common.util.storage.StorageType;

/* JADX INFO: loaded from: classes.dex */
public abstract class CinemaDialogs {
    /* JADX WARN: Type inference failed for: r3v12, types: [androidx.fragment.app.DialogFragment, com.sonymobile.album.cinema.common.dialog.BaseDialogFragment] */
    public static DialogFragment newPermissionDialog(Context context, String str, int i) {
        SpannableStringBuilder spannableStringBuilderAppend = new SpannableStringBuilder().append((CharSequence) context.getString(C0877R.string.cine_arch_dialog_permission_message_1_txt)).append((CharSequence) "\n\n").append((CharSequence) " ").append((CharSequence) PermissionUtils.getStoragePermissionName(context, str)).append((CharSequence) "\n").append((CharSequence) " ").append((CharSequence) context.getString(i)).append((CharSequence) "\n\n").append((CharSequence) context.getString(C0877R.string.cine_arch_dialog_permission_message_3_txt));
        spannableStringBuilderAppend.setSpan(new TextAppearanceSpan(context, C0877R.style.TextAppearance_AppCompat), 0, spannableStringBuilderAppend.length(), 33);
        return ((AlertDialogFragment.Builder) ((AlertDialogFragment.Builder) ((AlertDialogFragment.Builder) ((AlertDialogFragment.Builder) ((AlertDialogFragment.Builder) DialogFragments.alert(context).setTitle(C0877R.string.cine_arch_dialog_permission_title_txt)).setMessage(spannableStringBuilderAppend)).setAffirmativeAction(C0877R.string.cine_arch_dialog_button_app_info_txt)).setDismissiveAction(C0877R.string.cine_arch_dialog_button_cancel_txt)).setDismissible(false)).build();
    }

    /* JADX WARN: Type inference failed for: r0v8, types: [androidx.fragment.app.DialogFragment, com.sonymobile.album.cinema.common.dialog.BaseDialogFragment] */
    public static DialogFragment newDetailDialog(Context context, long j, int i, Uri uri, int i2, int i3, ContentRecordSettingsItem contentRecordSettingsItem) {
        SpannableStringBuilder spannableStringBuilderAppend = new SpannableStringBuilder().append((CharSequence) ContentRecordSettingsItemUtils.generateDetailDialogText(context.getString(C0877R.string.cine_common_dialog_detail_date_txt), DateFormat.getLongDateFormat(context).format(Long.valueOf(j)) + " " + DateFormat.getTimeFormat(context).format(Long.valueOf(j)))).append((CharSequence) "\n\n").append((CharSequence) ContentRecordSettingsItemUtils.generateDetailDialogText(context.getString(C0877R.string.cine_common_dialog_detail_size_txt), Formatter.formatFileSize(context, i))).append((CharSequence) "\n\n").append((CharSequence) ContentRecordSettingsItemUtils.generateDetailDialogText(context.getString(C0877R.string.cine_common_dialog_detail_saved_to_txt), ContentRecordSettingsItemUtils.generateSavedToDetailDialogValue(context, MediaUtils.getCinemaMediaItems(context, uri).getVolumeName()))).append((CharSequence) "\n\n").append((CharSequence) ContentRecordSettingsItemUtils.generateDetailDialogText(context.getString(C0877R.string.cine_common_dialog_detail_file_path_txt), ContentRecordSettingsItemUtils.generateFilePathDetailDialogValue(context, uri))).append((CharSequence) "\n\n").append((CharSequence) ContentRecordSettingsItemUtils.generateDetailDialogText(context.getString(C0877R.string.cine_common_dialog_detail_width_txt), String.valueOf(i2))).append((CharSequence) "\n\n").append((CharSequence) ContentRecordSettingsItemUtils.generateDetailDialogText(context.getString(C0877R.string.cine_common_dialog_detail_height_txt), String.valueOf(i3)));
        if (contentRecordSettingsItem != null) {
            String resolution = contentRecordSettingsItem.getResolution();
            String projectFps = contentRecordSettingsItem.getProjectFps();
            String fps = contentRecordSettingsItem.getFps();
            String look = contentRecordSettingsItem.getLook();
            String lens = contentRecordSettingsItem.getLens();
            String stabilizer = contentRecordSettingsItem.getStabilizer();
            String whiteBalance = contentRecordSettingsItem.getWhiteBalance();
            String temperature = contentRecordSettingsItem.getTemperature();
            float ab = contentRecordSettingsItem.getAb();
            float gm = contentRecordSettingsItem.getGm();
            int iso = contentRecordSettingsItem.getIso();
            float shutterAngle = contentRecordSettingsItem.getShutterAngle();
            String focus = contentRecordSettingsItem.getFocus();
            String audioLevel = contentRecordSettingsItem.getAudioLevel();
            if (resolution != null) {
                spannableStringBuilderAppend.append((CharSequence) "\n\n").append((CharSequence) ContentRecordSettingsItemUtils.generateDetailDialogText(context.getString(C0877R.string.cine_common_dialog_detail_resolution_txt), context.getString(Resolution.getStringResId(resolution))));
            }
            if (projectFps != null) {
                spannableStringBuilderAppend.append((CharSequence) "\n\n").append((CharSequence) ContentRecordSettingsItemUtils.generateDetailDialogText(context.getString(C0877R.string.cine_common_dialog_detail_project_fps_txt), context.getString(ProjectFps.getStringResId(projectFps))));
            }
            if (fps != null) {
                spannableStringBuilderAppend.append((CharSequence) "\n\n").append((CharSequence) ContentRecordSettingsItemUtils.generateDetailDialogText(context.getString(C0877R.string.cine_common_dialog_detail_fps_txt), ContentRecordSettingsItemUtils.generateFpsDetailDialogValue(context, fps, projectFps)));
            }
            if (look != null) {
                spannableStringBuilderAppend.append((CharSequence) "\n\n").append((CharSequence) ContentRecordSettingsItemUtils.generateDetailDialogText(context.getString(C0877R.string.cine_common_dialog_detail_look_txt), context.getString(Look.getStringResId(look))));
            }
            if (lens != null) {
                spannableStringBuilderAppend.append((CharSequence) "\n\n").append((CharSequence) ContentRecordSettingsItemUtils.generateDetailDialogText(context.getString(C0877R.string.cine_common_dialog_detail_lens_txt), lens));
            }
            if (stabilizer != null) {
                spannableStringBuilderAppend.append((CharSequence) "\n\n").append((CharSequence) ContentRecordSettingsItemUtils.generateDetailDialogText(context.getString(C0877R.string.cine_common_dialog_detail_stabilizer_txt), context.getString(Stabilizer.getStringResId(stabilizer))));
            }
            if (whiteBalance != null) {
                spannableStringBuilderAppend.append((CharSequence) "\n\n").append((CharSequence) ContentRecordSettingsItemUtils.generateDetailDialogText(context.getString(C0877R.string.cine_common_dialog_detail_white_balance_txt), ContentRecordSettingsItemUtils.generateWhiteBalanceDetailDialogValue(context, whiteBalance, temperature, ab, gm)));
            }
            if (iso != 0) {
                spannableStringBuilderAppend.append((CharSequence) "\n\n").append((CharSequence) ContentRecordSettingsItemUtils.generateDetailDialogText(context.getString(C0877R.string.cine_common_dialog_detail_iso_txt), String.valueOf(iso)));
            }
            if (shutterAngle != 0.0f) {
                spannableStringBuilderAppend.append((CharSequence) "\n\n").append((CharSequence) ContentRecordSettingsItemUtils.generateDetailDialogText(context.getString(C0877R.string.cine_common_dialog_detail_shutter_angle_txt), ContentRecordSettingsItemUtils.generateShutterAngleDetailDialogValue(shutterAngle, Fps.isDropFrame(fps), Fps.getIntValue(fps))));
            }
            if (focus != 0) {
                spannableStringBuilderAppend.append((CharSequence) "\n\n").append((CharSequence) ContentRecordSettingsItemUtils.generateDetailDialogText(context.getString(C0877R.string.cine_common_dialog_detail_focus_txt), context.getString(Focus.getStringResId(focus))));
            }
            if (audioLevel != null) {
                spannableStringBuilderAppend.append((CharSequence) "\n\n").append((CharSequence) ContentRecordSettingsItemUtils.generateDetailDialogText(context.getString(C0877R.string.cine_common_dialog_detail_audio_level_txt), context.getString(AudioLevel.getStringResId(audioLevel))));
            }
        }
        spannableStringBuilderAppend.setSpan(new TextAppearanceSpan(context, C0877R.style.TextAppearance_AppCompat), 0, spannableStringBuilderAppend.length(), 33);
        return ((AlertDialogFragment.Builder) ((AlertDialogFragment.Builder) ((AlertDialogFragment.Builder) DialogFragments.alert(context).setTitle(C0877R.string.cinema_arch_dialog_message_detail_title_txt)).setMessage(spannableStringBuilderAppend)).setAffirmativeAction(C0877R.string.cinema_arch_dialog_button_close_txt)).build();
    }

    /* JADX WARN: Type inference failed for: r3v8, types: [androidx.fragment.app.DialogFragment, com.sonymobile.album.cinema.common.dialog.BaseDialogFragment] */
    public static DialogFragment newDeleteDialog(Context context, int i) {
        return ((AlertDialogFragment.Builder) ((AlertDialogFragment.Builder) ((AlertDialogFragment.Builder) DialogFragments.alert(context).setMessage(context.getResources().getQuantityString(C0877R.plurals.cine_arch_dialog_delete_txt, i, Integer.valueOf(i)))).setAffirmativeAction(C0877R.string.cine_arch_dialog_button_delete_txt)).setDismissiveAction(C0877R.string.cine_arch_dialog_button_cancel_txt)).build();
    }

    /* JADX WARN: Type inference failed for: r2v10, types: [androidx.fragment.app.DialogFragment, com.sonymobile.album.cinema.common.dialog.BaseDialogFragment] */
    public static DialogFragment newDeleteProjectDialog(Context context) {
        return ((AlertDialogFragment.Builder) ((AlertDialogFragment.Builder) ((AlertDialogFragment.Builder) ((AlertDialogFragment.Builder) DialogFragments.alert(context).setTitle(C0877R.string.cine_arch_dialog_delete_project_title_txt)).setMessage(C0877R.string.cine_arch_dialog_delete_project_txt, new String[0])).setAffirmativeAction(C0877R.string.cine_arch_dialog_button_delete_txt)).setDismissiveAction(C0877R.string.cine_arch_dialog_button_cancel_txt)).build();
    }

    public static DialogFragment newRenameProjectDialog(Context context, String str, StorageType storageType) {
        return ProjectNameInputDialog.create(context).setTitle(C0877R.string.cine_arch_dialog_rename_project_title_txt).setMessage(C0877R.string.cine_arch_dialog_project_name_subtitle_txt).setDefaultProjectName(str).setStorageType(storageType).setAffirmativeAction(C0877R.string.cine_arch_dialog_button_ok_txt).setDismissiveAction(C0877R.string.cine_arch_dialog_button_cancel_txt).build();
    }

    /* JADX WARN: Type inference failed for: r2v6, types: [androidx.fragment.app.DialogFragment, com.sonymobile.album.cinema.common.dialog.BaseDialogFragment] */
    public static DialogFragment newCombineDifferentFpsDescriptionDialog(Context context) {
        return ((AlertDialogFragment.Builder) ((AlertDialogFragment.Builder) DialogFragments.alert(context).setMessage(C0877R.string.cinema_arch_rec_description_different_fps_txt, new String[0])).setAffirmativeAction(C0877R.string.cine_arch_dialog_button_ok_txt)).build();
    }

    /* JADX WARN: Type inference failed for: r2v6, types: [androidx.fragment.app.DialogFragment, com.sonymobile.album.cinema.common.dialog.BaseDialogFragment] */
    public static DialogFragment newCombineErrorDialog(Context context) {
        return ((AlertDialogFragment.Builder) ((AlertDialogFragment.Builder) DialogFragments.alert(context).setMessage(C0877R.string.cine_arch_error_dialog_creation_common_error_txt, new String[0])).setAffirmativeAction(C0877R.string.cine_arch_dialog_button_ok_txt)).build();
    }

    /* JADX WARN: Type inference failed for: r2v6, types: [androidx.fragment.app.DialogFragment, com.sonymobile.album.cinema.common.dialog.BaseDialogFragment] */
    public static DialogFragment newCombineStorageFullErrorDialog(Context context) {
        return ((AlertDialogFragment.Builder) ((AlertDialogFragment.Builder) DialogFragments.alert(context).setMessage(C0877R.string.cine_arch_error_dialog_memory_error_txt, new String[0])).setAffirmativeAction(C0877R.string.cine_arch_dialog_button_ok_txt)).build();
    }

    public static ProjectNameInputDialog newProjectCreateDialog(Context context, String str, StorageType storageType) {
        return ProjectNameInputDialog.create(context).setTitle(C0877R.string.cine_arch_dialog_new_project_title_txt).setMessage(C0877R.string.cine_arch_dialog_project_name_subtitle_txt).setDefaultProjectName(str).setStorageType(storageType).setAffirmativeAction(C0877R.string.cine_arch_dialog_button_ok_txt).setDismissiveAction(C0877R.string.cine_arch_dialog_button_cancel_txt).build();
    }

    /* JADX WARN: Type inference failed for: r2v10, types: [androidx.fragment.app.DialogFragment, com.sonymobile.album.cinema.common.dialog.BaseDialogFragment] */
    public static DialogFragment newShortcutSuggestionDialog(Context context) {
        return ((AlertDialogFragment.Builder) ((AlertDialogFragment.Builder) ((AlertDialogFragment.Builder) ((AlertDialogFragment.Builder) DialogFragments.alert(context).setMessage(C0877R.string.cine_arch_dialog_create_shortcut_title_txt, new String[0])).setOptionalAction(C0877R.string.cine_arch_dialog_do_not_show_again_txt)).setAffirmativeAction(C0877R.string.cine_arch_dialog_button_yes_txt)).setAlternativeAction(C0877R.string.cine_arch_dialog_button_no_txt)).build();
    }

    /* JADX WARN: Type inference failed for: r2v6, types: [androidx.fragment.app.DialogFragment, com.sonymobile.album.cinema.common.dialog.BaseDialogFragment] */
    public static DialogFragment newMemoryErrorDialog(Context context) {
        return ((AlertDialogFragment.Builder) ((AlertDialogFragment.Builder) DialogFragments.alert(context).setMessage(C0877R.string.cine_arch_error_dialog_title_memory_error_txt, new String[0])).setAffirmativeAction(C0877R.string.cine_arch_dialog_button_ok_txt)).build();
    }
}
