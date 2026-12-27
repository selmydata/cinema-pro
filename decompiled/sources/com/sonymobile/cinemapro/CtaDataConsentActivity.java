package com.sonymobile.cinemapro;

import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.PermissionGroupInfo;
import android.net.Uri;
import android.os.Bundle;
import android.text.Html;
import android.text.SpannableStringBuilder;
import android.text.Spanned;
import android.text.TextUtils;
import android.text.method.LinkMovementMethod;
import android.text.style.ClickableSpan;
import android.text.style.URLSpan;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.keytranslator.KeyEventTranslator;
import com.sonymobile.cinemapro.research.idd.IddUtil;
import com.sonymobile.cinemapro.setting.CinemaSettingKeys;
import com.sonymobile.cinemapro.setting.CinemaSettings;

/* JADX INFO: loaded from: classes.dex */
public class CtaDataConsentActivity extends AppCompatActivity {
    private AlertDialog mDialog = null;

    private enum DialogId {
        CTA_PERMISSIONS(C1007R.string.cinema_rec_dialog_title_permissions_txt, C1007R.string.cinema_rec_button_continue_txt, C1007R.string.cinema_rec_button_quit_txt, false),
        CTA_PRIVACY_POLICY(C1007R.string.cinema_rec_dialog_title_privacy_policy_txt, C1007R.string.cinema_rec_button_accept_txt, C1007R.string.cinema_rec_button_decline_txt, false),
        CTA_PERSONAL_DATA(C1007R.string.cinema_rec_personal_data_txt, C1007R.string.cinema_rec_dialog_button_ok_txt, -1, false);

        final boolean isCancelable;
        final int negativeButtonResourceID;
        final int positiveButtonResourceID;
        final int titleResourceID;

        DialogId(int i, int i2, int i3, boolean z) {
            this.titleResourceID = i;
            this.positiveButtonResourceID = i2;
            this.negativeButtonResourceID = i3;
            this.isCancelable = z;
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(C1007R.layout.activity_cta_data_consent);
        showConsentDialog(DialogId.CTA_PERMISSIONS);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        getWindow().getDecorView().setSystemUiVisibility(4100);
        getWindow().clearFlags(2048);
        getWindow().addFlags(1792);
        super.onResume();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        dismissDialog();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showConsentDialog(DialogId dialogId) {
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        ViewGroup viewGroup = (ViewGroup) LayoutInflater.from(this).inflate(C1007R.layout.cta_permission_dialog, (ViewGroup) null);
        TextView textView = (TextView) viewGroup.findViewById(C1007R.id.alert_dialog_header_txt);
        ListView listView = (ListView) viewGroup.findViewById(C1007R.id.permission_list);
        listView.setVisibility(8);
        if (dialogId == DialogId.CTA_PERMISSIONS) {
            textView.setText(C1007R.string.cinema_rec_runtime_permission_dialog_message1_txt);
            listView.setVisibility(0);
            listView.setAdapter((ListAdapter) new PermissionAdapter());
        } else if (dialogId == DialogId.CTA_PRIVACY_POLICY) {
            textView.setText(getLinkText(getString(C1007R.string.cinema_rec_dialog_user_data_collection_txt)));
            textView.setMovementMethod(LinkMovementMethod.getInstance());
        } else if (dialogId == DialogId.CTA_PERSONAL_DATA) {
            textView.setText(getString(C1007R.string.cinema_rec_device_id_txt) + "\n" + getString(C1007R.string.cinema_rec_anonymous_analytics_txt));
        }
        builder.setView(viewGroup);
        if (dialogId.titleResourceID != -1) {
            builder.setTitle(dialogId.titleResourceID);
        }
        if (dialogId.positiveButtonResourceID != -1) {
            builder.setPositiveButton(dialogId.positiveButtonResourceID, new OnClickPositiveListener(dialogId));
        }
        if (dialogId.negativeButtonResourceID != -1) {
            builder.setNegativeButton(dialogId.negativeButtonResourceID, new OnClickNegativeListener(dialogId));
        }
        builder.setCancelable(dialogId.isCancelable);
        dismissDialog();
        AlertDialog alertDialogCreate = builder.create();
        this.mDialog = alertDialogCreate;
        alertDialogCreate.setOnKeyListener(new DialogInterface.OnKeyListener() { // from class: com.sonymobile.cinemapro.CtaDataConsentActivity.1
            @Override // android.content.DialogInterface.OnKeyListener
            public boolean onKey(DialogInterface dialogInterface, int i, KeyEvent keyEvent) {
                switch (C10062.f190x8860e312[KeyEventTranslator.translateKeyCode(i).ordinal()]) {
                    case 1:
                    case 2:
                    case 3:
                    case 4:
                    case 5:
                    case 6:
                    case 7:
                    case 8:
                    case 9:
                        return true;
                    default:
                        return false;
                }
            }
        });
        this.mDialog.getWindow().addFlags(1792);
        this.mDialog.show();
    }

    private void dismissDialog() {
        AlertDialog alertDialog = this.mDialog;
        if (alertDialog == null || !alertDialog.isShowing()) {
            return;
        }
        this.mDialog.dismiss();
        this.mDialog = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setupCompleted(boolean z) {
        IddUtil.setIddEnabled(z);
        CinemaSettings.getInstance().set(CinemaSettingKeys.KEY_ACCEPT_CTA_PRIVACY_POLICY, Boolean.valueOf(z));
        CinemaSettings.getInstance().set(CinemaSettingKeys.KEY_REQUEST_CTA_PERMISSION, true);
        CinemaSettings.getInstance().apply();
        dismissDialog();
        startActivity(new Intent(this, (Class<?>) CinemaProFirstBootActivity.class));
        finish();
    }

    private SpannableStringBuilder getLinkText(String str) {
        if (!TextUtils.isEmpty(str)) {
            Spanned spannedFromHtml = Html.fromHtml(str, 63);
            if (spannedFromHtml instanceof SpannableStringBuilder) {
                SpannableStringBuilder spannableStringBuilder = (SpannableStringBuilder) spannedFromHtml;
                Object[] spans = spannableStringBuilder.getSpans(0, spannableStringBuilder.length(), URLSpan.class);
                if (spans != null && spans.length != 0) {
                    for (Object obj : spans) {
                        int spanStart = spannableStringBuilder.getSpanStart(obj);
                        int spanEnd = spannableStringBuilder.getSpanEnd(obj);
                        if (obj instanceof URLSpan) {
                            String url = ((URLSpan) obj).getURL();
                            spannableStringBuilder.removeSpan(obj);
                            spannableStringBuilder.setSpan(new CustomClickUrlSpan(url), spanStart, spanEnd, 17);
                        }
                    }
                }
                return spannableStringBuilder;
            }
        }
        return new SpannableStringBuilder(str);
    }

    private class CustomClickUrlSpan extends ClickableSpan {
        private String mUrl;

        public CustomClickUrlSpan(String str) {
            this.mUrl = str;
        }

        @Override // android.text.style.ClickableSpan
        public void onClick(View view) {
            String str = this.mUrl;
            if (str == null) {
                return;
            }
            if (str.contains("personal-data")) {
                CtaDataConsentActivity.this.showConsentDialog(DialogId.CTA_PERSONAL_DATA);
                return;
            }
            Intent intent = new Intent("android.intent.action.VIEW");
            intent.setData(Uri.parse(this.mUrl));
            try {
                CtaDataConsentActivity.this.startActivity(intent);
            } catch (ActivityNotFoundException unused) {
            }
        }
    }

    private class OnClickPositiveListener implements DialogInterface.OnClickListener {
        private DialogId mDialogId;

        public OnClickPositiveListener(DialogId dialogId) {
            this.mDialogId = dialogId;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            int i2 = C10062.f189xf879c2b8[this.mDialogId.ordinal()];
            if (i2 == 1 || i2 == 2) {
                CtaDataConsentActivity.this.showConsentDialog(DialogId.CTA_PRIVACY_POLICY);
            } else {
                if (i2 != 3) {
                    return;
                }
                CtaDataConsentActivity.this.setupCompleted(true);
            }
        }
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.CtaDataConsentActivity$2 */
    static /* synthetic */ class C10062 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$CtaDataConsentActivity$DialogId */
        static final /* synthetic */ int[] f189xf879c2b8;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$keytranslator$KeyEventTranslator$TranslatedKeyCode */
        static final /* synthetic */ int[] f190x8860e312;

        static {
            int[] iArr = new int[DialogId.values().length];
            f189xf879c2b8 = iArr;
            try {
                iArr[DialogId.CTA_PERSONAL_DATA.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f189xf879c2b8[DialogId.CTA_PERMISSIONS.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f189xf879c2b8[DialogId.CTA_PRIVACY_POLICY.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            int[] iArr2 = new int[KeyEventTranslator.TranslatedKeyCode.values().length];
            f190x8860e312 = iArr2;
            try {
                iArr2[KeyEventTranslator.TranslatedKeyCode.MENU.ordinal()] = 1;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f190x8860e312[KeyEventTranslator.TranslatedKeyCode.FOCUS.ordinal()] = 2;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f190x8860e312[KeyEventTranslator.TranslatedKeyCode.RECORDING.ordinal()] = 3;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f190x8860e312[KeyEventTranslator.TranslatedKeyCode.GRAB.ordinal()] = 4;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f190x8860e312[KeyEventTranslator.TranslatedKeyCode.OFF.ordinal()] = 5;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                f190x8860e312[KeyEventTranslator.TranslatedKeyCode.MANUAL_FOCUS_DOWN.ordinal()] = 6;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                f190x8860e312[KeyEventTranslator.TranslatedKeyCode.MANUAL_FOCUS_UP.ordinal()] = 7;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                f190x8860e312[KeyEventTranslator.TranslatedKeyCode.ZOOM_DOWN.ordinal()] = 8;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                f190x8860e312[KeyEventTranslator.TranslatedKeyCode.ZOOM_UP.ordinal()] = 9;
            } catch (NoSuchFieldError unused12) {
            }
        }
    }

    private class OnClickNegativeListener implements DialogInterface.OnClickListener {
        private DialogId mDialogId;

        public OnClickNegativeListener(DialogId dialogId) {
            this.mDialogId = dialogId;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            int i2 = C10062.f189xf879c2b8[this.mDialogId.ordinal()];
            if (i2 == 2) {
                CtaDataConsentActivity.this.finish();
            } else {
                if (i2 != 3) {
                    return;
                }
                CtaDataConsentActivity.this.setupCompleted(false);
            }
        }
    }

    private enum PermissionGroup {
        CAMERA("android.permission-group.CAMERA", C1007R.string.cinema_rec_runtime_permission_rationale_camera_txt),
        READ_IMAGES_VIDEOS("android.permission-group.READ_MEDIA_VISUAL", C1007R.string.cinema_rec_runtime_permission_rationale_camera_txt),
        MIC("android.permission-group.MICROPHONE", C1007R.string.cinema_rec_runtime_permission_rationale_microphone_txt),
        READ_AUDIO_SOUND("android.permission-group.READ_MEDIA_AURAL", C1007R.string.cinema_rec_runtime_permission_rationale_microphone_txt),
        STORAGE("android.permission-group.STORAGE", C1007R.string.cinema_rec_runtime_permission_rationale_storage_long_cta_txt);

        int mPermissionDescriptionId;
        String mPermissionName;

        PermissionGroup(String str, int i) {
            this.mPermissionName = str;
            this.mPermissionDescriptionId = i;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public String getPermissionGroupLabel(Context context) {
            String string;
            if (CamLog.VERBOSE) {
                CamLog.m77d("getPermissionGroupLabel() start");
            }
            String string2 = "";
            if (this == READ_IMAGES_VIDEOS) {
                string = context.getString(C1007R.string.cinema_rec_runtime_permission_title_read_images_videos_txt);
            } else if (this == READ_AUDIO_SOUND) {
                string = context.getString(C1007R.string.cinema_rec_runtime_permission_title_read_audio_sound_txt);
            } else {
                try {
                    PermissionGroupInfo permissionGroupInfo = context.getPackageManager().getPermissionGroupInfo(this.mPermissionName, 128);
                    if (permissionGroupInfo != null) {
                        CharSequence charSequenceLoadLabel = permissionGroupInfo.loadLabel(context.getPackageManager());
                        if (!TextUtils.isEmpty(charSequenceLoadLabel)) {
                            string2 = charSequenceLoadLabel.toString();
                            if (CamLog.VERBOSE) {
                                CamLog.m77d("getPermissionGroupLabel label :" + this.mPermissionName);
                            }
                        }
                    }
                } catch (PackageManager.NameNotFoundException e) {
                    CamLog.m79e("getPermissionGroupLabel(): " + e);
                }
                string = string2;
            }
            if (CamLog.VERBOSE) {
                CamLog.m77d("getPermissionGroupLabel() end");
            }
            return string;
        }
    }

    private static class PermissionAdapter extends BaseAdapter {
        @Override // android.widget.Adapter
        public long getItemId(int i) {
            return 0L;
        }

        @Override // android.widget.BaseAdapter, android.widget.ListAdapter
        public boolean isEnabled(int i) {
            return false;
        }

        private PermissionAdapter() {
        }

        @Override // android.widget.Adapter
        public int getCount() {
            return PermissionGroup.values().length;
        }

        @Override // android.widget.Adapter
        public Object getItem(int i) {
            return PermissionGroup.values()[i];
        }

        @Override // android.widget.Adapter
        public View getView(int i, View view, ViewGroup viewGroup) {
            if (view == null) {
                view = LayoutInflater.from(viewGroup.getContext()).inflate(C1007R.layout.list_item_permission, (ViewGroup) null);
            }
            PermissionGroup permissionGroup = (PermissionGroup) getItem(i);
            TextView textView = (TextView) view.findViewById(C1007R.id.name);
            TextView textView2 = (TextView) view.findViewById(C1007R.id.description);
            textView.setText(permissionGroup.getPermissionGroupLabel(viewGroup.getContext()));
            textView2.setText(permissionGroup.mPermissionDescriptionId);
            return view;
        }
    }
}
