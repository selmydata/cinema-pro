package com.sonyericsson.album.video.common;

import android.app.Fragment;
import android.app.FragmentManager;
import android.app.FragmentTransaction;

/* JADX INFO: loaded from: classes.dex */
public final class FragmentController {
    private FragmentController() {
    }

    public static boolean loadFragment(FragmentManager fragmentManager, int i, Fragment fragment, String str, boolean z) {
        if (fragmentManager.findFragmentByTag(str) != null) {
            return false;
        }
        FragmentTransaction fragmentTransactionBeginTransaction = fragmentManager.beginTransaction();
        fragmentTransactionBeginTransaction.replace(i, fragment, str);
        if (z) {
            fragmentTransactionBeginTransaction.addToBackStack(str);
        }
        fragmentTransactionBeginTransaction.commit();
        return true;
    }
}
