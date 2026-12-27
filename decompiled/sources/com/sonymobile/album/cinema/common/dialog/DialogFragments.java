package com.sonymobile.album.cinema.common.dialog;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public class DialogFragments {
    private DialogFragments() {
    }

    public static AlertDialogFragment.Builder alert(Context context) {
        return new AlertDialogFragment.Builder(context);
    }

    public static SingleChoiceDialogFragment.Builder singleChoice(Context context) {
        return new SingleChoiceDialogFragment.Builder(context);
    }
}
