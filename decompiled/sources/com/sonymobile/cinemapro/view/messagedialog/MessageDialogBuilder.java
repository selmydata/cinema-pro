package com.sonymobile.cinemapro.view.messagedialog;

import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.Resources;
import android.net.Uri;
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
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.ImageView;
import android.widget.TextView;
import com.sonyericsson.mediaproxy.player.common.Constants;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.CinemaProActivity;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.keytranslator.KeyEventTranslator;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;

/* JADX INFO: loaded from: classes.dex */
public class MessageDialogBuilder {
    private static final String NOTICE_FILE_NAME = "NOTICE";

    private boolean isValid(int i) {
        return i != -1;
    }

    public AlertDialog create(Context context, MessageDialogRequest messageDialogRequest, DialogInterface.OnClickListener onClickListener, DialogInterface.OnClickListener onClickListener2, DialogInterface.OnCancelListener onCancelListener, DialogInterface.OnDismissListener onDismissListener, CompoundButton.OnCheckedChangeListener onCheckedChangeListener) {
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        View viewInflate = LayoutInflater.from(context).inflate(C1007R.layout.dialog_message_common, (ViewGroup) null);
        if (isValid(messageDialogRequest.mDialogId.titleResourceID)) {
            builder.setTitle(messageDialogRequest.mDialogId.titleResourceID);
        }
        TextView textView = (TextView) viewInflate.findViewById(C1007R.id.message_text);
        if (isValid(messageDialogRequest.mDialogId.messageResourceID)) {
            textView.setText(messageDialogRequest.mDialogId.messageResourceID);
        } else if (messageDialogRequest.mDialogId == DialogId.SOFTWARE_LICENSE) {
            textView.setAutoLinkMask(1);
            textView.setMovementMethod(LinkMovementMethod.getInstance());
            textView.setText(getLinkText(context, getSoftwareLicensesFromAssets(context, NOTICE_FILE_NAME), messageDialogRequest.mDialogId));
        } else if (messageDialogRequest.mDialogId == DialogId.PERSONAL_DATA) {
            textView.setText(context.getResources().getString(C1007R.string.cinema_rec_device_id_txt) + "\n" + context.getResources().getString(C1007R.string.cinema_rec_anonymous_analytics_txt));
        } else if (messageDialogRequest.mDialogId == DialogId.ACCESSIBILITY) {
            textView.setAutoLinkMask(1);
            textView.setMovementMethod(LinkMovementMethod.getInstance());
            textView.setText(getLinkText(context, context.getResources().getString(C1007R.string.cinema_rec_accessibility_dialog_message_txt, context.getResources().getString(C1007R.string.cinema_rec_accessibility_dialog_message_url)), messageDialogRequest.mDialogId));
            textView.setPadding(0, context.getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_accessibility_dialog_padding_top), 0, 0);
        } else if (messageDialogRequest.mDialogId == DialogId.MEMORY_RECALL_SETTING_SAVED_SUCCESSFUL) {
            textView.setText(context.getResources().getString(C1007R.string.cinema_rec_dialog_mr_saved_txt, messageDialogRequest.mOptions));
        } else if (messageDialogRequest.mDialogId == DialogId.MEMORY_RECALL_SETTING_LOADED_SUCCESSFUL) {
            textView.setText(context.getResources().getString(C1007R.string.cinema_rec_dialog_mr_load_txt, messageDialogRequest.mOptions));
        } else if (messageDialogRequest.mDialogId == DialogId.ERROR_IN_USE_BY_SD_CARD) {
            textView.setText(context.getResources().getString(C1007R.string.cinema_rec_error_dialog_not_available_txt) + "\n" + context.getResources().getString(C1007R.string.cinema_rec_error_dialog_check_sd_card_txt));
        }
        ImageView imageView = (ImageView) viewInflate.findViewById(C1007R.id.image);
        if (messageDialogRequest.mDialogId.drawableResourceID != -1) {
            imageView.setVisibility(0);
            imageView.setImageDrawable(context.getDrawable(messageDialogRequest.mDialogId.drawableResourceID));
        }
        TextView textView2 = (TextView) viewInflate.findViewById(C1007R.id.footer_text);
        if (messageDialogRequest.mDialogId == DialogId.ACCEPT_PRIVACY_POLICY || messageDialogRequest.mDialogId == DialogId.DECLINE_PRIVACY_POLICY) {
            textView2.setMovementMethod(LinkMovementMethod.getInstance());
            textView2.setVisibility(0);
            textView2.setText(getLinkText(context, context.getResources().getString(C1007R.string.cinema_rec_dialog_user_data_collection_txt), messageDialogRequest.mDialogId));
        } else {
            textView2.setVisibility(8);
        }
        CheckBox checkBox = (CheckBox) viewInflate.findViewById(C1007R.id.check_box);
        if (messageDialogRequest.mDialogId.checkBoxKey != null) {
            checkBox.setVisibility(0);
            checkBox.setOnCheckedChangeListener(onCheckedChangeListener);
        } else {
            checkBox.setVisibility(8);
        }
        if (isValid(messageDialogRequest.mDialogId.positiveButtonResourceID)) {
            builder.setPositiveButton(messageDialogRequest.mDialogId.positiveButtonResourceID, onClickListener);
        } else {
            builder.setPositiveButton((CharSequence) null, (DialogInterface.OnClickListener) null);
        }
        if (isValid(messageDialogRequest.mDialogId.negativeButtonResourceID)) {
            builder.setNegativeButton(messageDialogRequest.mDialogId.negativeButtonResourceID, onClickListener2);
        } else {
            builder.setNegativeButton((CharSequence) null, (DialogInterface.OnClickListener) null);
        }
        builder.setView(adjustPadding(context, viewInflate, messageDialogRequest));
        builder.setOnKeyListener(new KeyEventKiller());
        builder.setOnCancelListener(onCancelListener);
        builder.setOnDismissListener(onDismissListener);
        AlertDialog alertDialogCreate = builder.create();
        if (messageDialogRequest.mDialogId.isCancelableOnTouchOutside != Cancelable.USE_DEFAULT) {
            alertDialogCreate.setCanceledOnTouchOutside(messageDialogRequest.mDialogId.isCancelableOnTouchOutside == Cancelable.TRUE);
        }
        return alertDialogCreate;
    }

    private String getSoftwareLicensesFromAssets(Context context, String str) {
        StringBuilder sb = null;
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(context.getResources().getAssets().open(str)));
            while (true) {
                try {
                    String line = bufferedReader.readLine();
                    if (line == null) {
                        break;
                    }
                    if (sb == null) {
                        sb = new StringBuilder();
                    } else {
                        sb.append("<br>");
                    }
                    if (line.startsWith(" ")) {
                        line = line.replaceAll(" ", "&nbsp;");
                    }
                    if (line.trim().contains(Constants.HTTP_SCHEME)) {
                        line = line.replace(Constants.HTTP_SCHEME, "<a href=\"" + line.replaceAll("&nbsp;", " ").trim() + "\">http://").concat("</a>");
                    }
                    sb.append(line);
                } catch (Throwable th) {
                    try {
                        bufferedReader.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            }
            bufferedReader.close();
        } catch (IOException unused) {
            CamLog.m79e("Can not load assets file.");
        }
        return sb != null ? sb.toString() : "";
    }

    private SpannableStringBuilder getLinkText(Context context, String str, DialogId dialogId) {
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
                            spannableStringBuilder.setSpan(new CustomClickUrlSpan(context, url, dialogId), spanStart, spanEnd, 17);
                        }
                    }
                }
                return spannableStringBuilder;
            }
        }
        return new SpannableStringBuilder(str);
    }

    private class CustomClickUrlSpan extends ClickableSpan {
        private Context mContext;
        private DialogId mDialogId;
        private String mUrl;

        public CustomClickUrlSpan(Context context, String str, DialogId dialogId) {
            this.mUrl = str;
            this.mContext = context;
            this.mDialogId = dialogId;
        }

        @Override // android.text.style.ClickableSpan
        public void onClick(View view) {
            String str = this.mUrl;
            if (str == null) {
                return;
            }
            if (str.contains("personal-data")) {
                Context context = this.mContext;
                if (context instanceof CinemaProActivity) {
                    CinemaProActivity cinemaProActivity = (CinemaProActivity) context;
                    cinemaProActivity.requestDismissDialog(this.mDialogId);
                    cinemaProActivity.requestShowDialog(DialogId.PERSONAL_DATA);
                    return;
                }
                return;
            }
            Intent intent = new Intent("android.intent.action.VIEW");
            intent.setData(Uri.parse(this.mUrl));
            try {
                this.mContext.startActivity(intent);
                Context context2 = this.mContext;
                if (context2 instanceof CinemaProActivity) {
                    ((CinemaProActivity) context2).requestDismissDialog(this.mDialogId);
                }
            } catch (ActivityNotFoundException unused) {
            }
        }
    }

    private View adjustPadding(Context context, View view, MessageDialogRequest messageDialogRequest) {
        Resources resources = context.getResources();
        int dimensionPixelSize = resources.getDimensionPixelSize(C1007R.dimen.customized_dialog_padding_vertical);
        int dimensionPixelSize2 = resources.getDimensionPixelSize(C1007R.dimen.customized_dialog_padding_vertical);
        if (messageDialogRequest.mDialogId.checkBoxKey != null) {
            dimensionPixelSize2 = 0;
        }
        if (!isValid(messageDialogRequest.mDialogId.titleResourceID)) {
            dimensionPixelSize = resources.getDimensionPixelSize(C1007R.dimen.customized_dialog_padding_top_no_title);
        } else if (messageDialogRequest.mDialogId == DialogId.SOFTWARE_LICENSE) {
            dimensionPixelSize = resources.getDimensionPixelSize(C1007R.dimen.scrollable_text_dialog_padding_top);
        }
        view.setPadding(view.getPaddingLeft(), dimensionPixelSize, view.getPaddingRight(), dimensionPixelSize2);
        return view;
    }

    protected static class KeyEventKiller implements DialogInterface.OnKeyListener {
        protected KeyEventKiller() {
        }

        @Override // android.content.DialogInterface.OnKeyListener
        public boolean onKey(DialogInterface dialogInterface, int i, KeyEvent keyEvent) {
            switch (C12591.f303x8860e312[KeyEventTranslator.translateKeyCode(i).ordinal()]) {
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
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.view.messagedialog.MessageDialogBuilder$1 */
    static /* synthetic */ class C12591 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$keytranslator$KeyEventTranslator$TranslatedKeyCode */
        static final /* synthetic */ int[] f303x8860e312;

        static {
            int[] iArr = new int[KeyEventTranslator.TranslatedKeyCode.values().length];
            f303x8860e312 = iArr;
            try {
                iArr[KeyEventTranslator.TranslatedKeyCode.MENU.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f303x8860e312[KeyEventTranslator.TranslatedKeyCode.FOCUS.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f303x8860e312[KeyEventTranslator.TranslatedKeyCode.RECORDING.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f303x8860e312[KeyEventTranslator.TranslatedKeyCode.GRAB.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f303x8860e312[KeyEventTranslator.TranslatedKeyCode.OFF.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f303x8860e312[KeyEventTranslator.TranslatedKeyCode.MANUAL_FOCUS_DOWN.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f303x8860e312[KeyEventTranslator.TranslatedKeyCode.MANUAL_FOCUS_UP.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f303x8860e312[KeyEventTranslator.TranslatedKeyCode.ZOOM_DOWN.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                f303x8860e312[KeyEventTranslator.TranslatedKeyCode.ZOOM_UP.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
        }
    }
}
