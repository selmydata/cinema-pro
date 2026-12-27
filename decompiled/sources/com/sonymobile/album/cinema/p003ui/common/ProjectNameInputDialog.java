package com.sonymobile.album.cinema.p003ui.common;

import android.R;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.os.Bundle;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.util.DisplayMetrics;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import com.sonymobile.album.cinema.C0877R;
import com.sonymobile.album.cinema.common.dialog.BaseDialogFragment;
import com.sonymobile.album.cinema.common.p002os.Bundles;
import com.sonymobile.cinemapro.common.util.FileUtils;
import com.sonymobile.cinemapro.common.util.project.ProjectPathUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import kotlin.text.Typography;

/* JADX INFO: loaded from: classes.dex */
public class ProjectNameInputDialog extends BaseDialogFragment implements DialogInterface.OnClickListener {
    private static final char INVALID_FIRST_CHAR = '.';
    private static final String KEY_IS_CLEARED_BY_USER = "IS_CLEARED_BY_USER";
    protected int mAffirmativeAction;
    protected int mDismissiveAction;
    private EditText mEditText;
    private CharSequence mMessage;
    private StorageType mStorageType;
    protected String mTitle;
    public static final String EXTRA_RESULT = EXTRA + "RESULT";
    private static final String EXTRA_TITLE_RES = EXTRA + "TITLE_RES";
    private static final String EXTRA_DEFAULT_PROJECT_NAME = EXTRA + "DEFAULT_PROJECT_NAME";
    private static final String EXTRA_MESSAGE_RES = EXTRA + "MESSAGE_RES";
    private static final String EXTRA_AFFIRMATIVE_ACTION = EXTRA + "AFFIRMATIVE_ACTION";
    private static final String EXTRA_DISMISSIVE_ACTION = EXTRA + "DISMISSIVE_ACTION";
    public static final String EXTRA_STORAGE_TYPE = EXTRA + ".STORAGE_TYPE";
    private final char[] INVALID_CHAR_LIST = {'\\', '/', ':', ',', ';', '*', '?', Typography.quote, Typography.less, Typography.greater, '|', '\n', '\r'};
    private String mResult = "";
    private String mDefaultProjectName = "";
    private boolean mIsClearedByUser = false;

    public static Builder create(Context context) {
        return new Builder(context);
    }

    @Override // com.sonymobile.album.cinema.common.dialog.BaseDialogFragment, androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        FragmentActivity activity = getActivity();
        Bundle arguments = getArguments();
        this.mTitle = getTitle(activity, arguments, this.mTitle);
        this.mMessage = getMessage(activity, arguments, "");
        this.mAffirmativeAction = Bundles.getInt(arguments, EXTRA_AFFIRMATIVE_ACTION, R.string.ok);
        this.mDismissiveAction = Bundles.getInt(arguments, EXTRA_DISMISSIVE_ACTION, R.string.cancel);
        boolean z = Bundles.getBoolean(bundle, KEY_IS_CLEARED_BY_USER, false);
        this.mIsClearedByUser = z;
        this.mDefaultProjectName = z ? "" : Bundles.getString(arguments, EXTRA_DEFAULT_PROJECT_NAME, "");
        this.mStorageType = (StorageType) Bundles.getSerializable(arguments, EXTRA_STORAGE_TYPE, StorageType.class, StorageType.INTERNAL);
        setStyle(TextUtils.isEmpty(this.mTitle) ? 1 : 0, 0);
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onStart() {
        String strIsInvalidInput;
        super.onStart();
        if (!TextUtils.isEmpty(this.mEditText.getText()) && (strIsInvalidInput = isInvalidInput(this.mEditText.getText().toString())) != null) {
            notifyError(strIsInvalidInput);
            updateEnableButton(false, ((AlertDialog) getDialog()).getButton(-1));
        }
        hideSystemUi();
        this.mEditText.requestFocus();
    }

    @Override // com.sonymobile.album.cinema.common.dialog.BaseDialogFragment, androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putBoolean(KEY_IS_CLEARED_BY_USER, this.mIsClearedByUser);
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
        View viewInflate = LayoutInflater.from(builder.getContext()).inflate(C0877R.layout.dialog_project_name_input, (ViewGroup) null);
        TextView textView = (TextView) viewInflate.findViewById(C0877R.id.txt_message);
        textView.setText(this.mMessage);
        if (getActivity() != null) {
            if (getActivity().getResources().getConfiguration().orientation == 2) {
                textView.setVisibility(8);
            } else {
                textView.setVisibility(0);
            }
        }
        this.mEditText = (EditText) viewInflate.findViewById(C0877R.id.edit);
        if (getActivity() != null) {
            if (getActivity().getResources().getConfiguration().densityDpi > DisplayMetrics.DENSITY_DEVICE_STABLE) {
                this.mEditText.setImeOptions(0);
            } else {
                this.mEditText.setImeOptions(33554432);
            }
        }
        final TextWatcher textWatcher = new TextWatcher() { // from class: com.sonymobile.album.cinema.ui.common.ProjectNameInputDialog.1
            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
            }

            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i3, int i4, int i5) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i3, int i4, int i5) {
                String string = charSequence.toString();
                if (string.length() <= 0) {
                    ProjectNameInputDialog.this.mIsClearedByUser = true;
                    ProjectNameInputDialog.this.notifyError(null);
                    ProjectNameInputDialog projectNameInputDialog = ProjectNameInputDialog.this;
                    projectNameInputDialog.updateEnableButton(false, ((AlertDialog) projectNameInputDialog.getDialog()).getButton(-1));
                    return;
                }
                ProjectNameInputDialog.this.mIsClearedByUser = false;
                String strIsInvalidInput = ProjectNameInputDialog.this.isInvalidInput(string);
                ProjectNameInputDialog.this.notifyError(strIsInvalidInput);
                ProjectNameInputDialog.this.updateEnableButton(TextUtils.isEmpty(strIsInvalidInput), ((AlertDialog) ProjectNameInputDialog.this.getDialog()).getButton(-1));
                if (strIsInvalidInput != null) {
                    return;
                }
                ProjectNameInputDialog.this.mResult = string;
            }
        };
        builder.setView(viewInflate);
        AlertDialog alertDialogCreate = builder.create();
        alertDialogCreate.setCanceledOnTouchOutside(false);
        alertDialogCreate.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.sonymobile.album.cinema.ui.common.ProjectNameInputDialog.2
            @Override // android.content.DialogInterface.OnShowListener
            public void onShow(DialogInterface dialogInterface) {
                if (TextUtils.isEmpty(ProjectNameInputDialog.this.mEditText.getText())) {
                    ProjectNameInputDialog.this.mEditText.setText(ProjectNameInputDialog.this.mDefaultProjectName);
                    ProjectNameInputDialog.this.mEditText.selectAll();
                    ProjectNameInputDialog projectNameInputDialog = ProjectNameInputDialog.this;
                    if (projectNameInputDialog.isInvalidInput(projectNameInputDialog.mDefaultProjectName) != null || TextUtils.isEmpty(ProjectNameInputDialog.this.mDefaultProjectName)) {
                        ProjectNameInputDialog projectNameInputDialog2 = ProjectNameInputDialog.this;
                        projectNameInputDialog2.updateEnableButton(false, ((AlertDialog) projectNameInputDialog2.getDialog()).getButton(-1));
                    } else {
                        ProjectNameInputDialog projectNameInputDialog3 = ProjectNameInputDialog.this;
                        projectNameInputDialog3.mResult = projectNameInputDialog3.mEditText.getText().toString();
                    }
                } else {
                    String string = ProjectNameInputDialog.this.mEditText.getText().toString();
                    if (ProjectNameInputDialog.this.isInvalidInput(string) == null) {
                        ProjectNameInputDialog.this.mResult = string;
                    }
                }
                ProjectNameInputDialog.this.mEditText.addTextChangedListener(textWatcher);
            }
        });
        return alertDialogCreate;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialogInterface, int i) {
        if (i != -2 && i == -1) {
            setResult(-1, getResult());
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
        String str2 = EXTRA_TITLE_RES;
        return (!bundle.containsKey(str2) || (i = bundle.getInt(str2)) == 0) ? str : context.getString(i);
    }

    private static CharSequence getMessage(Context context, Bundle bundle, String str) {
        int i;
        if (bundle == null) {
            return str;
        }
        String str2 = EXTRA_MESSAGE_RES;
        return (!bundle.containsKey(str2) || (i = bundle.getInt(str2)) == 0) ? str : context.getString(i);
    }

    private Intent getResult() {
        Intent intent = new Intent();
        intent.putExtra(EXTRA_RESULT, this.mResult);
        return intent;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String isInvalidInput(String str) {
        if (str.indexOf(46) == 0) {
            return getString(C0877R.string.cine_arch_error_message_invalid_initial_character_txt);
        }
        if (isInvalidChar(str)) {
            return getString(C0877R.string.cine_arch_error_message_invalid_character_txt);
        }
        if (FileUtils.exists(getContext(), this.mStorageType, ProjectPathUtils.getProjectRelativePath(str))) {
            return getString(C0877R.string.cine_arch_error_message_duplicate_name_txt);
        }
        return null;
    }

    private boolean isInvalidChar(String str) {
        for (char c : this.INVALID_CHAR_LIST) {
            if (str.indexOf(c) >= 0) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void notifyError(String str) {
        this.mEditText.setError(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateEnableButton(boolean z, Button button) {
        button.setEnabled(z);
    }

    private void hideSystemUi() {
        WindowInsetsController windowInsetsController;
        if (getContext() == null || getDialog() == null || !((WindowManager) getContext().getSystemService("window")).getCurrentWindowMetrics().getWindowInsets().isVisible(WindowInsets.Type.statusBars()) || (windowInsetsController = getDialog().getWindow().getDecorView().getWindowInsetsController()) == null) {
            return;
        }
        windowInsetsController.hide(WindowInsets.Type.statusBars());
        windowInsetsController.setSystemBarsBehavior(2);
    }

    public static class Builder extends BaseDialogFragment.BuilderBase<Builder, ProjectNameInputDialog> {
        public Builder(Context context) {
            super(context, ProjectNameInputDialog.class);
        }

        public Builder setTitle(int i) {
            this.mArgs.putInt(ProjectNameInputDialog.EXTRA_TITLE_RES, i);
            return this;
        }

        public Builder setMessage(int i) {
            this.mArgs.putInt(ProjectNameInputDialog.EXTRA_MESSAGE_RES, i);
            return this;
        }

        public Builder setDefaultProjectName(String str) {
            this.mArgs.putString(ProjectNameInputDialog.EXTRA_DEFAULT_PROJECT_NAME, str);
            return this;
        }

        public Builder setAffirmativeAction(int i) {
            this.mArgs.putInt(ProjectNameInputDialog.EXTRA_AFFIRMATIVE_ACTION, i);
            return this;
        }

        public Builder setDismissiveAction(int i) {
            this.mArgs.putInt(ProjectNameInputDialog.EXTRA_DISMISSIVE_ACTION, i);
            return this;
        }

        public Builder setStorageType(StorageType storageType) {
            this.mArgs.putSerializable(ProjectNameInputDialog.EXTRA_STORAGE_TYPE, storageType);
            return this;
        }
    }
}
