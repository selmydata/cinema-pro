package com.sonymobile.cinemapro.p005mr;

import com.sonymobile.cinemapro.p005mr.setting.SlotItem;

/* JADX INFO: loaded from: classes.dex */
public interface MrUserOperationListener {
    void onLoadSettings();

    void onOverWriteSettings();

    void onSlotItemSelected(SlotItem slotItem);
}
