package com.sonymobile.cinemapro.common.util.storage;

import com.sonymobile.cinemapro.common.C1008R;
import kotlin.Metadata;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;

/* JADX INFO: compiled from: DialogType.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0015\n\u0002\b\u000f\b\u0086\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B'\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003¢\u0006\u0002\u0010\bR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\fR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\fj\u0002\b\u000fj\u0002\b\u0010j\u0002\b\u0011j\u0002\b\u0012j\u0002\b\u0013¨\u0006\u0014"}, m89d2 = {"Lcom/sonymobile/cinemapro/common/util/storage/DialogType;", "", "titleId", "", "messageIds", "", "positiveButtonId", "negativeButtonId", "(Ljava/lang/String;II[III)V", "getMessageIds", "()[I", "getNegativeButtonId", "()I", "getPositiveButtonId", "getTitleId", "ALLOW_ACCESS_INTERNAL", "NOT_AVAILABLE_STORAGE_INTERNAL", "ALLOW_ACCESS_SD_CARD", "NOT_AVAILABLE_STORAGE_SD_CARD", "RECOMMEND_SD_CARD", "common_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public enum DialogType {
    ALLOW_ACCESS_INTERNAL(C1008R.string.cine_common_dialog_title_allow_access_txt, new int[]{C1008R.string.cine_common_description_allow_access_txt}, C1008R.string.cine_common_dialog_button_move_txt, C1008R.string.cine_common_dialog_button_cancel_txt),
    NOT_AVAILABLE_STORAGE_INTERNAL(C1008R.string.cine_common_dialog_title_not_available_storage_txt, new int[]{C1008R.string.cine_common_dialog_title_description_not_available_storage_txt}, C1008R.string.cine_common_dialog_button_move_txt, C1008R.string.cine_common_dialog_button_cancel_txt),
    ALLOW_ACCESS_SD_CARD(C1008R.string.cine_common_dialog_title_allow_access_txt, new int[]{C1008R.string.cine_common_description_allow_access_sd_txt}, C1008R.string.cine_common_dialog_button_move_txt, C1008R.string.cine_common_dialog_button_cancel_txt),
    NOT_AVAILABLE_STORAGE_SD_CARD(C1008R.string.cine_common_dialog_title_not_available_sd_txt, new int[]{C1008R.string.cine_common_dialog_title_description_not_available_sd_txt}, C1008R.string.cine_common_dialog_button_move_txt, C1008R.string.cine_common_dialog_button_cancel_txt),
    RECOMMEND_SD_CARD(C1008R.string.cine_common_title_recommend_sd_card_txt, new int[]{C1008R.string.cine_common_body_recommend_sd_card_txt, C1008R.string.cine_common_body_recommend_sd_card_note_txt}, C1008R.string.cine_common_dialog_button_ok_txt, -1);

    private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());
    private final int[] messageIds;
    private final int negativeButtonId;
    private final int positiveButtonId;
    private final int titleId;

    public static EnumEntries<DialogType> getEntries() {
        return $ENTRIES;
    }

    DialogType(int i, int[] iArr, int i2, int i3) {
        this.titleId = i;
        this.messageIds = iArr;
        this.positiveButtonId = i2;
        this.negativeButtonId = i3;
    }

    public final int[] getMessageIds() {
        return this.messageIds;
    }

    public final int getTitleId() {
        return this.titleId;
    }

    public final int getNegativeButtonId() {
        return this.negativeButtonId;
    }

    public final int getPositiveButtonId() {
        return this.positiveButtonId;
    }
}
