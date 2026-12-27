package com.sonymobile.album.cinema.common.dialog;

import android.R;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CheckBox;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import com.sonymobile.album.cinema.C0877R;
import com.sonymobile.album.cinema.common.p002os.Bundles;

/* JADX INFO: loaded from: classes.dex */
public class AlertDialogFragment extends BaseDialogFragment implements DialogInterface.OnClickListener {
    protected int mAffirmativeAction;
    protected int mAlternativeAction;
    protected boolean mDismissible;
    protected int mDismissiveAction;
    private CharSequence mMessage;
    private int mOptionalAction;
    private CheckBox mOptionalActionCheckbox;
    protected String mTitle;
    public static final String EXTRA_OPTIONAL_ACTION = EXTRA + "OPTIONAL_ACTION";
    private static final String EXTRA_TITLE_STR = EXTRA + "TITLE_STR";
    private static final String EXTRA_TITLE_RES = EXTRA + "TITLE_RES";
    private static final String EXTRA_MESSAGE_STR = EXTRA + "MESSAGE_STR";
    private static final String EXTRA_MESSAGE_CHR = EXTRA + "MESSAGE_CHR";
    private static final String EXTRA_MESSAGE_RES = EXTRA + "MESSAGE_RES";
    private static final String EXTRA_MESSAGE_FORMAT_ARGS = EXTRA + "MESSAGE_FORMAT_ARGS";
    private static final String EXTRA_AFFIRMATIVE_ACTION = EXTRA + "AFFIRMATIVE_ACTION";
    private static final String EXTRA_ALTERNATIVE_ACTION = EXTRA + "ALTERNATIVE_ACTION";
    private static final String EXTRA_DISMISSIVE_ACTION = EXTRA + "DISMISSIVE_ACTION";
    private static final String EXTRA_DISMISSIBLE = EXTRA + "DISMISSIBLE";

    @Override // com.sonymobile.album.cinema.common.dialog.BaseDialogFragment, androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        FragmentActivity activity = getActivity();
        Bundle arguments = getArguments();
        this.mTitle = getTitle(activity, arguments, this.mTitle);
        this.mMessage = getMessage(activity, arguments, "");
        this.mAffirmativeAction = Bundles.getInt(arguments, EXTRA_AFFIRMATIVE_ACTION, R.string.ok);
        this.mAlternativeAction = Bundles.getInt(arguments, EXTRA_ALTERNATIVE_ACTION);
        this.mDismissiveAction = Bundles.getInt(arguments, EXTRA_DISMISSIVE_ACTION);
        this.mDismissible = Bundles.getBoolean(arguments, EXTRA_DISMISSIBLE, true);
        this.mOptionalAction = Bundles.getInt(arguments, EXTRA_OPTIONAL_ACTION);
        setStyle(TextUtils.isEmpty(this.mTitle) ? 1 : 0, 0);
        setCancelable(this.mDismissible);
    }

    @Override // androidx.fragment.app.DialogFragment
    public Dialog onCreateDialog(Bundle bundle) {
        AlertDialog.Builder builder = new AlertDialog.Builder(getActivity());
        if (!TextUtils.isEmpty(this.mTitle)) {
            builder.setTitle(this.mTitle);
        }
        int i = this.mAffirmativeAction;
        if (i != 0) {
            builder.setPositiveButton(i, this);
        }
        int i2 = this.mDismissiveAction;
        if (i2 != 0) {
            builder.setNegativeButton(i2, this);
        }
        int i3 = this.mAlternativeAction;
        if (i3 != 0) {
            builder.setNegativeButton(i3, this);
        }
        if (this.mOptionalAction == 0) {
            builder.setMessage(this.mMessage);
        } else {
            View viewInflate = LayoutInflater.from(builder.getContext()).inflate(C0877R.layout.common_dialog_alert, (ViewGroup) null);
            ((TextView) viewInflate.findViewById(R.id.message)).setText(this.mMessage);
            CheckBox checkBox = (CheckBox) viewInflate.findViewById(R.id.checkbox);
            this.mOptionalActionCheckbox = checkBox;
            checkBox.setText(this.mOptionalAction);
            builder.setView(viewInflate);
        }
        return builder.create();
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialogInterface, int i) {
        if (i != -2) {
            if (i == -1) {
                setResult(-1, getResult());
            } else {
                setResult(0, getResult());
            }
        } else if (this.mAlternativeAction != 0) {
            setResult(-2, getResult());
        } else {
            setResult(0, getResult());
        }
        finish();
    }

    @Override // androidx.fragment.app.DialogFragment, android.content.DialogInterface.OnCancelListener
    public void onCancel(DialogInterface dialogInterface) {
        super.onCancel(dialogInterface);
        setResult(0, getResult());
        finish();
    }

    private static String getTitle(Context context, Bundle bundle, String str) {
        int i;
        if (bundle == null) {
            return str;
        }
        String str2 = EXTRA_TITLE_STR;
        if (bundle.containsKey(str2)) {
            return bundle.getString(str2);
        }
        String str3 = EXTRA_TITLE_RES;
        return (!bundle.containsKey(str3) || (i = bundle.getInt(str3)) == 0) ? str : context.getString(i);
    }

    private static CharSequence getMessage(Context context, Bundle bundle, String str) {
        int i;
        if (bundle == null) {
            return str;
        }
        String str2 = EXTRA_MESSAGE_STR;
        if (bundle.containsKey(str2)) {
            return bundle.getString(str2);
        }
        String str3 = EXTRA_MESSAGE_CHR;
        if (bundle.containsKey(str3)) {
            return bundle.getCharSequence(str3);
        }
        String str4 = EXTRA_MESSAGE_RES;
        if (!bundle.containsKey(str4) || (i = bundle.getInt(str4)) == 0) {
            return str;
        }
        String[] stringArray = bundle.getStringArray(EXTRA_MESSAGE_FORMAT_ARGS);
        if (stringArray == null) {
            return context.getString(i);
        }
        return context.getString(i, stringArray);
    }

    private Intent getResult() {
        Intent intent = new Intent();
        if (this.mOptionalAction != 0) {
            intent.putExtra(EXTRA_OPTIONAL_ACTION, this.mOptionalActionCheckbox.isChecked());
        }
        return intent;
    }

    public static class Builder extends BuilderBase<Builder, AlertDialogFragment> {
        @Override // com.sonymobile.album.cinema.common.dialog.AlertDialogFragment.BuilderBase
        public /* bridge */ /* synthetic */ BuilderBase setAffirmativeAction(int i) {
            return super.setAffirmativeAction(i);
        }

        @Override // com.sonymobile.album.cinema.common.dialog.AlertDialogFragment.BuilderBase
        public /* bridge */ /* synthetic */ BuilderBase setAlternativeAction(int i) {
            return super.setAlternativeAction(i);
        }

        @Override // com.sonymobile.album.cinema.common.dialog.AlertDialogFragment.BuilderBase
        public /* bridge */ /* synthetic */ BuilderBase setDismissible(boolean z) {
            return super.setDismissible(z);
        }

        @Override // com.sonymobile.album.cinema.common.dialog.AlertDialogFragment.BuilderBase
        public /* bridge */ /* synthetic */ BuilderBase setDismissiveAction(int i) {
            return super.setDismissiveAction(i);
        }

        @Override // com.sonymobile.album.cinema.common.dialog.AlertDialogFragment.BuilderBase
        public /* bridge */ /* synthetic */ BuilderBase setMessage(int i, String[] strArr) {
            return super.setMessage(i, strArr);
        }

        @Override // com.sonymobile.album.cinema.common.dialog.AlertDialogFragment.BuilderBase
        public /* bridge */ /* synthetic */ BuilderBase setMessage(CharSequence charSequence) {
            return super.setMessage(charSequence);
        }

        @Override // com.sonymobile.album.cinema.common.dialog.AlertDialogFragment.BuilderBase
        public /* bridge */ /* synthetic */ BuilderBase setMessage(String str) {
            return super.setMessage(str);
        }

        @Override // com.sonymobile.album.cinema.common.dialog.AlertDialogFragment.BuilderBase
        public /* bridge */ /* synthetic */ BuilderBase setOptionalAction(int i) {
            return super.setOptionalAction(i);
        }

        @Override // com.sonymobile.album.cinema.common.dialog.AlertDialogFragment.BuilderBase
        public /* bridge */ /* synthetic */ BuilderBase setTitle(int i) {
            return super.setTitle(i);
        }

        @Override // com.sonymobile.album.cinema.common.dialog.AlertDialogFragment.BuilderBase
        public /* bridge */ /* synthetic */ BuilderBase setTitle(String str) {
            return super.setTitle(str);
        }

        public Builder(Context context) {
            super(context, AlertDialogFragment.class);
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    public static abstract class BuilderBase<B extends BuilderBase, D extends AlertDialogFragment> extends BaseDialogFragment.BuilderBase<B, D> {
        protected BuilderBase(Context context, Class<? extends D> cls) {
            super(context, cls);
        }

        public B setTitle(int i) {
            this.mArgs.putInt(AlertDialogFragment.EXTRA_TITLE_RES, i);
            this.mArgs.remove(AlertDialogFragment.EXTRA_TITLE_STR);
            return this;
        }

        public B setTitle(String str) {
            this.mArgs.putString(AlertDialogFragment.EXTRA_TITLE_STR, str);
            this.mArgs.remove(AlertDialogFragment.EXTRA_TITLE_RES);
            return this;
        }

        public B setMessage(int i, String... strArr) {
            this.mArgs.putInt(AlertDialogFragment.EXTRA_MESSAGE_RES, i);
            this.mArgs.putStringArray(AlertDialogFragment.EXTRA_MESSAGE_FORMAT_ARGS, strArr);
            this.mArgs.remove(AlertDialogFragment.EXTRA_MESSAGE_STR);
            this.mArgs.remove(AlertDialogFragment.EXTRA_MESSAGE_CHR);
            return this;
        }

        public B setMessage(String str) {
            this.mArgs.putString(AlertDialogFragment.EXTRA_MESSAGE_STR, str);
            this.mArgs.remove(AlertDialogFragment.EXTRA_MESSAGE_CHR);
            this.mArgs.remove(AlertDialogFragment.EXTRA_MESSAGE_RES);
            this.mArgs.remove(AlertDialogFragment.EXTRA_MESSAGE_FORMAT_ARGS);
            return this;
        }

        public B setMessage(CharSequence charSequence) {
            this.mArgs.putCharSequence(AlertDialogFragment.EXTRA_MESSAGE_CHR, charSequence);
            this.mArgs.remove(AlertDialogFragment.EXTRA_MESSAGE_STR);
            this.mArgs.remove(AlertDialogFragment.EXTRA_MESSAGE_RES);
            this.mArgs.remove(AlertDialogFragment.EXTRA_MESSAGE_FORMAT_ARGS);
            return this;
        }

        public B setAffirmativeAction(int i) {
            this.mArgs.putInt(AlertDialogFragment.EXTRA_AFFIRMATIVE_ACTION, i);
            return this;
        }

        public B setDismissiveAction(int i) {
            this.mArgs.putInt(AlertDialogFragment.EXTRA_DISMISSIVE_ACTION, i);
            this.mArgs.remove(AlertDialogFragment.EXTRA_ALTERNATIVE_ACTION);
            return this;
        }

        public B setAlternativeAction(int i) {
            this.mArgs.putInt(AlertDialogFragment.EXTRA_ALTERNATIVE_ACTION, i);
            this.mArgs.remove(AlertDialogFragment.EXTRA_DISMISSIVE_ACTION);
            return this;
        }

        public B setDismissible(boolean z) {
            this.mArgs.putBoolean(AlertDialogFragment.EXTRA_DISMISSIBLE, z);
            return this;
        }

        public B setOptionalAction(int i) {
            this.mArgs.putInt(AlertDialogFragment.EXTRA_OPTIONAL_ACTION, i);
            return this;
        }
    }
}
