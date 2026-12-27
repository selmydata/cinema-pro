package com.sonyericsson.album.video.security;

import android.app.AlertDialog;
import android.app.Dialog;
import android.content.DialogInterface;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.ContextThemeWrapper;
import android.view.View;
import android.widget.TextView;
import androidx.fragment.app.DialogFragment;
import com.sonyericsson.album.video.C0686R;

/* JADX INFO: loaded from: classes.dex */
public class PermissionDenyRequiredDialog extends DialogFragment {
    public static final String KEY_BODY2 = "key_body2";
    public static final String KEY_BODY3 = "key_body3";
    public static final String KEY_ITEM_NAME = "key_item_name";
    public static final String KEY_NEGATIVE_BUTTON = "key_negative_button";
    public static final String KEY_POSITIVE_BUTTON = "key_positive_button";
    public static final String KEY_TITLE = "key_title";
    public static final String TAG_PERMISSION_DENY_REQUIRED_DIALOG = "PermissionDenyRequiredDialog";
    private DenyRequiredDialogResultCallback mCallback;

    public interface DenyRequiredDialogResultCallback {
        void onCanceled();

        void onProceeded();
    }

    public static PermissionDenyRequiredDialog newInstance(String str, String str2, String str3, String str4, String str5, String str6, DenyRequiredDialogResultCallback denyRequiredDialogResultCallback) {
        Bundle bundle = new Bundle();
        bundle.putString(KEY_TITLE, str);
        bundle.putString(KEY_ITEM_NAME, str2);
        bundle.putString(KEY_BODY2, str3);
        bundle.putString(KEY_BODY3, str4);
        bundle.putString(KEY_POSITIVE_BUTTON, str5);
        bundle.putString(KEY_NEGATIVE_BUTTON, str6);
        PermissionDenyRequiredDialog permissionDenyRequiredDialog = new PermissionDenyRequiredDialog(denyRequiredDialogResultCallback);
        permissionDenyRequiredDialog.setArguments(bundle);
        return permissionDenyRequiredDialog;
    }

    public PermissionDenyRequiredDialog(DenyRequiredDialogResultCallback denyRequiredDialogResultCallback) {
        this.mCallback = denyRequiredDialogResultCallback;
    }

    @Override // androidx.fragment.app.DialogFragment
    public Dialog onCreateDialog(Bundle bundle) {
        Bundle arguments = getArguments();
        View viewInflate = View.inflate(new ContextThemeWrapper(getActivity().getApplication(), C0686R.style.Theme_Dark_AlertDialog), C0686R.layout.permissions_dialog_body, null);
        ((TextView) viewInflate.findViewById(C0686R.id.item_name)).setText(arguments.getString(KEY_ITEM_NAME) + getResources().getString(C0686R.string.mv_colon_txt));
        ((TextView) viewInflate.findViewById(C0686R.id.body2)).setText(arguments.getString(KEY_BODY2));
        if (!TextUtils.isEmpty(arguments.getString(KEY_BODY3))) {
            TextView textView = (TextView) viewInflate.findViewById(C0686R.id.body3);
            textView.setText(arguments.getString(KEY_BODY3));
            textView.setVisibility(0);
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(getActivity());
        builder.setTitle(arguments.getString(KEY_TITLE));
        builder.setView(viewInflate);
        builder.setPositiveButton(arguments.getString(KEY_POSITIVE_BUTTON), new DialogInterface.OnClickListener() { // from class: com.sonyericsson.album.video.security.PermissionDenyRequiredDialog.1
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                PermissionDenyRequiredDialog.this.mCallback.onProceeded();
            }
        });
        if (!TextUtils.isEmpty(arguments.getString(KEY_NEGATIVE_BUTTON))) {
            builder.setNegativeButton(arguments.getString(KEY_NEGATIVE_BUTTON), new DialogInterface.OnClickListener() { // from class: com.sonyericsson.album.video.security.PermissionDenyRequiredDialog.2
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    PermissionDenyRequiredDialog.this.mCallback.onCanceled();
                }
            });
        }
        setCancelable(false);
        return builder.create();
    }
}
