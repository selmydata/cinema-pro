package com.sonymobile.album.cinema.common.dialog;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import androidx.fragment.app.DialogFragment;
import androidx.fragment.app.Fragment;
import com.sonymobile.album.cinema.common.p002os.Bundles;

/* JADX INFO: loaded from: classes.dex */
public abstract class BaseDialogFragment extends DialogFragment {
    protected static final String EXTRA;
    private static final String EXTRA_IS_FOR_RESULT;
    private static final String EXTRA_IS_TRANSIENT;
    private static final String KEY_DATA = "data";
    private static final String KEY_RESULT_CODE = "result_code";
    private static final OnDialogResultListener sNullListener;
    private Intent mData;
    private OnDialogResultListener mListener = sNullListener;
    private int mResultCode;

    static {
        String str = BaseDialogFragment.class.getPackage().getName() + ".extra.";
        EXTRA = str;
        EXTRA_IS_FOR_RESULT = str + "IS_FOR_RESULT";
        EXTRA_IS_TRANSIENT = str + "IS_TRANSIENT";
        sNullListener = new OnDialogResultListener() { // from class: com.sonymobile.album.cinema.common.dialog.BaseDialogFragment.1
            @Override // com.sonymobile.album.cinema.common.dialog.OnDialogResultListener
            public void onDialogResult(String str2, int i, Intent intent) {
            }
        };
    }

    @Override // androidx.fragment.app.Fragment
    public void setArguments(Bundle bundle) {
        if (getArguments() == null) {
            super.setArguments(bundle);
        } else {
            getArguments().putAll(bundle);
        }
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.mResultCode = Bundles.getInt(bundle, "result_code", 0);
        this.mData = (Intent) Bundles.getParcelable(bundle, KEY_DATA, Intent.class, new Intent());
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putInt("result_code", this.mResultCode);
        bundle.putParcelable(KEY_DATA, this.mData);
    }

    protected void setResult(int i, Intent intent) {
        this.mResultCode = i;
        if (intent == null) {
            intent = new Intent();
        }
        this.mData = intent;
    }

    protected void finish() {
        dismiss();
        this.mListener.onDialogResult(getTag(), this.mResultCode, this.mData);
    }

    void markForResult() {
        Bundle bundle = new Bundle();
        bundle.putBoolean(EXTRA_IS_FOR_RESULT, true);
        setArguments(bundle);
    }

    boolean isForResult() {
        return Bundles.getBoolean(getArguments(), EXTRA_IS_FOR_RESULT);
    }

    void markTransient() {
        Bundle bundle = new Bundle();
        bundle.putBoolean(EXTRA_IS_TRANSIENT, true);
        setArguments(bundle);
    }

    boolean isTransient() {
        return Bundles.getBoolean(getArguments(), EXTRA_IS_TRANSIENT);
    }

    void setListener(OnDialogResultListener onDialogResultListener) {
        if (onDialogResultListener == null) {
            onDialogResultListener = sNullListener;
        }
        this.mListener = onDialogResultListener;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    public static abstract class BuilderBase<B extends BuilderBase, D extends BaseDialogFragment> {
        protected Bundle mArgs = new Bundle();
        private final Class<? extends D> mClass;
        protected Context mContext;

        protected BuilderBase(Context context, Class<? extends D> cls) {
            this.mContext = context;
            this.mClass = cls;
        }

        public final D build() {
            return (D) Fragment.instantiate(this.mContext, this.mClass.getName(), this.mArgs);
        }
    }
}
