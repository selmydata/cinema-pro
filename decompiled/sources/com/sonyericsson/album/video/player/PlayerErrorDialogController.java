package com.sonyericsson.album.video.player;

import android.app.DialogFragment;
import android.app.FragmentManager;
import android.app.FragmentTransaction;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
class PlayerErrorDialogController {
    private DialogFragment mErrorDialogFragment;
    private String mErrorDialogFragmentTag;

    PlayerErrorDialogController() {
    }

    void showErrorDialog(FragmentManager fragmentManager, boolean z) {
        if (z || this.mErrorDialogFragment == null || TextUtils.isEmpty(this.mErrorDialogFragmentTag) || fragmentManager == null) {
            return;
        }
        this.mErrorDialogFragment.show(fragmentManager, this.mErrorDialogFragmentTag);
        this.mErrorDialogFragment = null;
        this.mErrorDialogFragmentTag = null;
    }

    void showErrorDialogIfPossible(FragmentManager fragmentManager, DialogFragment dialogFragment, String str, boolean z) {
        if (dialogFragment == null || str == null) {
            return;
        }
        if (!z && fragmentManager != null) {
            FragmentTransaction fragmentTransactionBeginTransaction = fragmentManager.beginTransaction();
            fragmentTransactionBeginTransaction.add(dialogFragment, str);
            fragmentTransactionBeginTransaction.commitAllowingStateLoss();
            this.mErrorDialogFragment = null;
            this.mErrorDialogFragmentTag = null;
            return;
        }
        this.mErrorDialogFragment = dialogFragment;
        this.mErrorDialogFragmentTag = str;
    }
}
